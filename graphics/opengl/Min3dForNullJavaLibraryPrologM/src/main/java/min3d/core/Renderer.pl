% Generated Code Do Not Modify

jclass('JcRenderer', 'JObject', [], [], [], 'min3d.core', interface).

jmethod('JcRenderer', s, jclinit, [],
    [nop]).

    
jmethod('JcRenderer', i, jm_onSurfaceCreated, [l_gl, l_config],
    [abstract('JcRenderer.onSurfaceCreated')]).

    
jmethod('JcRenderer', i, jm_onSurfaceChanged, [l_gl, l_width, l_height],
    [abstract('JcRenderer.onSurfaceChanged')]).

    
jmethod('JcRenderer', i, jm_onDrawFrame, [l_gl],
    [abstract('JcRenderer.onDrawFrame')]).

