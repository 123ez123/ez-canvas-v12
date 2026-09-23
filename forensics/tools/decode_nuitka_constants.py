from __future__ import annotations
import json, math, struct
from pathlib import Path
from typing import Any

ROOT=Path(__file__).resolve().parents[2]
B=ROOT/'forensics/backend'
raw=(B/'constant_bin.raw').read_bytes()
catalog=json.load(open(B/'backend_constant_catalog.json',encoding='utf-8'))

END=object(); ERR=object()

class Decoder:
    def __init__(self, data: bytes, py=(3,11)):
        self.data=data; self.py=py; self.last=None; self.errors=[]
    def vlq(self,pos,max_bits=64):
        r=0; shift=0
        while pos<len(self.data):
            byte=self.data[pos]; pos+=1
            r |= (byte & 0x7f) << shift
            if byte<0x80: return r,pos
            shift+=7
            if shift>=max_bits+7: break
        return r,pos
    def one(self,pos):
        if pos>=len(self.data): return ERR,pos
        marker=self.data[pos]; pos+=1
        ch=chr(marker) if 32<=marker<127 else None
        if ch=='p': return self.last,pos
        if ch=='.': return END,pos
        try:
            val,pos2=self.inner(ch,marker,pos)
        except Exception as e:
            self.errors.append({'pos':pos-1,'tag':ch or marker,'error':repr(e)})
            return ERR,pos
        if val is ERR: self.last=None
        else: self.last=val
        return val,pos2
    def inner(self,ch,marker,pos):
        d=self.data
        if ch in ('a','u'):
            end=d.find(b'\0',pos)
            if end<0 or end>pos+65536: return '',pos
            return d[pos:end].decode('utf8','replace'),end+1
        if ch=='w':
            return d[pos:pos+1].decode('utf8','replace'),min(pos+1,len(d))
        if ch=='v':
            n,pos=self.vlq(pos); return d[pos:pos+n].decode('utf8','replace'),pos+n
        if ch=='s': return '',pos
        if ch=='c':
            end=d.find(b'\0',pos)
            if end<0 or end>pos+65536: return b'',pos
            return d[pos:end],end+1
        if ch=='b':
            n,pos=self.vlq(pos); return d[pos:pos+n],pos+n
        if ch=='B':
            n,pos=self.vlq(pos); return bytearray(d[pos:pos+n]),pos+n
        if ch=='d': return bytes([d[pos]]) if pos<len(d) else b'', min(pos+1,len(d))
        if ch=='n': return None,pos
        if ch=='t': return True,pos
        if ch=='F': return False,pos
        if ch in ('l','i'):
            x,pos=self.vlq(pos); return x,pos
        if ch in ('q','I'):
            x,pos=self.vlq(pos); return -x,pos
        if ch in ('g','G'):
            cnt,pos=self.vlq(pos); r=0
            for _ in range(cnt):
                r <<=31; x,pos=self.vlq(pos); r+=x
            return (-r if ch=='G' else r),pos
        if ch=='f':
            if pos+8<=len(d): return struct.unpack('<d',d[pos:pos+8])[0],pos+8
            return 0.0,pos
        if ch=='Z':
            if pos>=len(d): return 0.0,pos
            v=d[pos]; pos+=1
            vals=[0.0,-0.0,float('nan'),-float('nan'),float('inf'),float('-inf')]
            return vals[v] if v<len(vals) else 0.0,pos
        if ch=='j':
            if pos+16<=len(d):
                a,b=struct.unpack('<dd',d[pos:pos+16]); return complex(a,b),pos+16
            return 0j,pos
        if ch=='J':
            a,pos=self.one(pos); b,pos=self.one(pos)
            try: return complex(a or 0,b or 0),pos
            except: return 0j,pos
        if ch in ('T','L','S','P','R'):
            cnt,pos=self.vlq(pos)
            if cnt>50000: return (() if ch=='T' else []),pos
            items=[]
            for _ in range(cnt):
                x,np=self.one(pos)
                if np<=pos: break
                pos=np; items.append(x)
            if ch=='T': return tuple(items),pos
            if ch=='L': return items,pos
            if ch=='S':
                try: return set(items),pos
                except: return {'_type':'set','items':items},pos
            try: return frozenset(items),pos
            except: return {'_type':'frozenset','items':items},pos
        if ch=='D':
            cnt,pos=self.vlq(pos); keys=[]; vals=[]
            for _ in range(cnt): x,pos=self.one(pos); keys.append(x)
            for _ in range(cnt): x,pos=self.one(pos); vals.append(x)
            try: return dict(zip(keys,vals)),pos
            except: return {'_type':'dict','items':list(zip(keys,vals))},pos
        if ch=='X':
            n,pos=self.vlq(pos); return {'_type':'raw_blob','size':n,'hex':d[pos:pos+min(n,64)].hex(),'truncated_preview':n>64},pos+n
        if ch=='M':
            if pos>=len(d): return ERR,pos
            table={0:'<type NoneType>',1:'<type ellipsis>',2:'<type NotImplementedType>',3:'<type function>',4:'<type generator>',5:'<type builtin_function_or_method>',6:'<type code>',7:'<type module>',8:'<type file>',9:'<type classobj>',10:'<type UnionType>',11:'<type instancemethod>'}
            return table.get(d[pos],f'<builtin_M_{d[pos]}>'),pos+1
        if ch=='Q':
            if pos>=len(d): return ERR,pos
            table={0:'Ellipsis',1:'NotImplemented',2:'<sys.version_info>'}
            return table.get(d[pos],f'<builtin_Q_{d[pos]}>'),pos+1
        if ch in ('O','E'):
            end=d.find(b'\0',pos)
            if end<0: return ERR,pos
            return d[pos:end].decode('utf8','replace'),end+1
        if ch in (':',';'):
            xs=[]
            for _ in range(3): x,pos=self.one(pos); xs.append(x)
            return {'_type':'slice' if ch==':' else 'range','items':xs},pos
        if ch=='A':
            a,pos=self.one(pos); b,pos=self.one(pos); return {'_type':'GenericAlias','origin':a,'args':b},pos
        if ch=='H':
            a,pos=self.one(pos); return {'_type':'UnionType','args':a},pos
        if ch=='C': return self.codeobj(pos)
        return ERR,pos
    def codeobj(self,pos):
        try:
            flags,pos=self.vlq(pos); flag_base=1
            name,pos=self.one(pos); name=name if isinstance(name,str) else str(name or '<unknown>')
            line,pos=self.vlq(pos); line+=1
            args,pos=self.one(pos); args=args if isinstance(args,tuple) else ()
            argcount,pos=self.vlq(pos)
            qual=name
            pyhex=(self.py[0]<<8)|(self.py[1]<<4)
            if pyhex>=0x3B0:
                if flags & flag_base:
                    q,pos=self.one(pos); qual=q if isinstance(q,str) else name
                flag_base <<=1
            free=()
            if flags & flag_base:
                free,pos=self.one(pos); free=free if isinstance(free,tuple) else ()
            flag_base <<=1
            kwonly=0
            if pyhex>=0x300:
                if flags & flag_base:
                    kwonly,pos=self.vlq(pos); kwonly+=1
                flag_base <<=1
            posonly=0
            if pyhex>=0x380:
                if flags & flag_base:
                    posonly,pos=self.vlq(pos); posonly+=1
                flag_base <<=1
            co_flags=0
            gen_bits=(flags >> (flag_base.bit_length()-1)) & 3
            if pyhex>=0x360 and gen_bits==3: co_flags|=0x200
            elif pyhex>=0x350 and gen_bits==2: co_flags|=0x100
            elif gen_bits==1: co_flags|=0x20
            flag_base <<=2
            for bit,val in ((0x01,'optimized'),(0x02,'newlocals'),(0x04,'varargs'),(0x08,'varkw')):
                if flags & flag_base: co_flags |= bit
                flag_base <<=1
            return {'_type':'CodeObject','name':name,'qualname':qual,'line':line,'args':list(args),'argcount':argcount,'kwonly':kwonly,'posonly':posonly,'freevars':list(free),'flags':co_flags,'raw_flags':flags},pos
        except Exception as e:
            self.errors.append({'pos':pos,'tag':'C','error':repr(e)})
            return {'_type':'CodeObject','name':'<parse_error>'},pos
    def parse(self,count):
        vals=[]; pos=2; self.last=None
        for i in range(count):
            if pos>=len(self.data): break
            v,np=self.one(pos)
            if np<=pos or v is ERR: 
                self.errors.append({'constant_index':i,'pos':pos,'error':'parse_error_or_no_progress','next_pos':np,'byte': self.data[pos] if pos<len(self.data) else None})
                break
            pos=np
            if v is END: break
            vals.append(v)
        return vals,pos

def safe(v):
    if v is END: return '<END>'
    if v is ERR: return '<PARSE_ERROR>'
    if isinstance(v,bytes):
        try:
            s=v.decode('utf8')
            if sum(c.isprintable() for c in s)/max(1,len(s))>.85: return {'_type':'bytes','text':s,'hex':v[:64].hex(),'size':len(v)}
        except: pass
        return {'_type':'bytes','hex':v[:64].hex(),'size':len(v)}
    if isinstance(v,bytearray): return {'_type':'bytearray','hex':bytes(v[:64]).hex(),'size':len(v)}
    if isinstance(v,complex): return {'_type':'complex','real':v.real,'imag':v.imag}
    if isinstance(v,float) and (math.isnan(v) or math.isinf(v)): return str(v)
    if isinstance(v,tuple): return {'_type':'tuple','items':[safe(x) for x in v]}
    if isinstance(v,list): return [safe(x) for x in v]
    if isinstance(v,(set,frozenset)): return {'_type':type(v).__name__,'items':[safe(x) for x in v]}
    if isinstance(v,dict):
        if all(isinstance(k,str) for k in v): return {k:safe(x) for k,x in v.items()}
        return {'_type':'dict','items':[[safe(k),safe(x)] for k,x in v.items()]}
    return v

def walk(v, codeobjs, tuples):
    if isinstance(v,dict):
        if v.get('_type')=='CodeObject': codeobjs.append(v)
        for x in v.values(): walk(x,codeobjs,tuples)
    elif isinstance(v,tuple):
        if v and all(isinstance(x,str) for x in v): tuples.append(list(v))
        for x in v: walk(x,codeobjs,tuples)
    elif isinstance(v,(list,set,frozenset)):
        for x in v: walk(x,codeobjs,tuples)

out=[]; total_code=0; ok=0; partial=0
outdir=B/'decoded_constants'; outdir.mkdir(exist_ok=True)
for e in catalog:
    mod=e['module']; off=e['offset']
    p=off+1+len(mod.encode())+1
    size=struct.unpack_from('<I',raw,p)[0]; p+=4
    chunk=raw[p:p+size]
    if len(chunk)<2: continue
    count=struct.unpack_from('<H',chunk,0)[0]
    dec=Decoder(chunk,(3,11)); vals,endpos=dec.parse(count)
    code=[]; tuples=[]
    for v in vals: walk(v,code,tuples)
    total_code+=len(code)
    status='ok' if len(vals)==count and not dec.errors else ('partial' if vals else 'failed')
    if status=='ok': ok+=1
    elif status=='partial': partial+=1
    rec={'module':mod,'declared_count':count,'decoded_count':len(vals),'decoded_bytes':endpos,'chunk_size':size,'status':status,'errors':dec.errors[:20],'code_objects':code,'string_tuples':tuples,'constants':[safe(v) for v in vals]}
    out.append({k:v for k,v in rec.items() if k!='constants'})
    safe_name=mod.replace('.','__')+'.json'
    json.dump(rec,open(outdir/safe_name,'w',encoding='utf-8'),ensure_ascii=False,indent=2)

summary={'modules_total':len(catalog),'modules_ok':ok,'modules_partial':partial,'modules_failed':len(catalog)-ok-partial,'total_code_objects':total_code,'modules':out}
json.dump(summary,open(B/'decoded_constants_summary.json','w',encoding='utf-8'),ensure_ascii=False,indent=2)
print(json.dumps({k:v for k,v in summary.items() if k!='modules'},indent=2))
for m in out[:8]: print(m['module'],m['declared_count'],m['decoded_count'],m['status'],'code',len(m['code_objects']),'tuples',len(m['string_tuples']), 'errors',len(m['errors']))
