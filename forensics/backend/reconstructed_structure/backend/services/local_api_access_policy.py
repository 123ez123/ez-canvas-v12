"""
Forensic structural reconstruction from SHUO Canvas native Nuitka backend.
This is NOT the original source and is NOT intended to be executed.
Names/routes below are evidence recovered from the shipped binary.
"""

# Recovered original source path(s):
# - backend/services/local_api_access_policy.py

RECOVERED_ROUTES = ['/api/config', '/api/projects', '/api/upload', '/api/v2/assets', '/api/v2/canvas-mcp', '/api/v2/chat', '/api/v2/comfyui', '/api/v2/config', '/api/v2/custom-providers', '/api/v2/desktop', '/api/v2/dreamina', '/api/v2/grid_tiles', '/api/v2/images/derivatives', '/api/v2/matting', '/api/v2/model-catalog', '/api/v2/output-files', '/api/v2/projects', '/api/v2/proxy', '/api/v2/runninghubwf', '/api/v2/save_output', '/api/v2/save_output_from_url', '/api/v2/story-workspace', '/api/v2/subscription/activate', '/api/v2/subscription/authorization/clear', '/api/v2/update/apply', '/api/v2/user', '/api/v2/video', '/api/v2/workflows']

def is_sensitive_api_path(*args, **kwargs):

    # Recovered co_varnames candidate (parameters + locals): ['path', 'clean_path']
    """Recovered function name; body unavailable from current static reconstruction."""
    raise NotImplementedError("Native implementation not yet reconstructed")
