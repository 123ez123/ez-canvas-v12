# Nuitka ARM64 native-symbol recovery V4

## Major V4 finding

The shipped `aicanvas-backend` Mach-O is not fully stripped. Its local symbol table preserves Nuitka-generated function names.

Recovered symbol families:
- `_impl_backend$...` — compiled Python function implementations
- `_MAKE_FUNCTION_backend$...` — Nuitka function-object constructors
- `_module_code_backend$...` — module initializers
- `_module_var_accessor_backend$...` — module-global accessors
- `.cold.N` — compiler-split exception/slow paths

This is materially stronger evidence than string scanning.

## Counts

- `_impl_backend$...` symbols total: **2,132**
- primary implementation functions: **1,453**
- `.cold.N` implementation blocks: **679**
- `_MAKE_FUNCTION_backend$...`: **1,248**
- `_module_code_backend$...`: **432**
- `_module_var_accessor_backend$...`: **697**
- decoded project backend modules with constants: **94**
- modules containing implementation functions: **89**

The five constant-only package/re-export modules are:
- `backend.services`
- `backend.services.canvas_collaboration`
- `backend.services.canvas_collaboration.compatibility`
- `backend.services.cli_providers`
- `backend.workers`

## Native argument-slot recovery

By reading the ARM64 prologue loads from Nuitka's Python argument array (`x2`) before that register is repurposed, V4 recovers argument-slot counts for:

- **1,392 / 1,453** implementation functions

This is not a guess based on names; it is derived from the machine-code calling convention used by the compiled functions.

Examples:
- `bailian_generation_headers`: 1 argument
- `AppActivityRouteService.__init__`: 3 arguments (`self` included)
- `AppActivityRouteService._json_err`: 2 arguments
- `AppActivityRouteService.handle_post`: 3 arguments
- `copy_request_body_to_file`: 5 arguments
- `ConfigRouteService.handle_post`: 4 arguments

## Signature recovery

Combining machine-code argument-slot counts with unique V3 `co_varnames` candidates produces:

- **298 high-confidence named parameter splits**
- **1,094 additional functions with parameter count but synthetic names only**
- **61 functions currently limited to symbol-level recovery**

Defaults, annotations, keyword-only markers and exact source formatting are not claimed.

See:
- `forensics/backend/native_symbols/backend_native_function_map_v4.json`
- `forensics/backend/native_symbols/native_arg_slots_v4.json`
- `forensics/backend/native_symbols/backend_signature_recovery_v4.json`
- `forensics/backend/recovered_signatures/`
