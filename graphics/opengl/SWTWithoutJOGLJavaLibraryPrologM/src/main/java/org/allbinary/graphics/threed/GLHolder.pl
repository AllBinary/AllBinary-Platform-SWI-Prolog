% Generated Code Do Not Modify

jclass('JcGLHolder', 'JObject', [], [f_isCreated = false], [], 'org.allbinary.graphics.threed', class).

jmethod('JcGLHolder', s, jclinit, [],
    [nop]).

    
jmethod('JcGLHolder', s, jnew, [],
    [ret(alloc('JcGLHolder', jinit_JcGLHolder, [], false))]).

jmethod('JcGLHolder', i, jinit_JcGLHolder, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_isCreated), true)]).

    
jmethod('JcGLHolder', i, jm_runOnSurfaceCreated, [l_renderer],
    [nop]).

    
jmethod('JcGLHolder', i, jm_runOnSurfaceChanged, [l_renderer, l_width, l_height],
    [nop]).

    
jmethod('JcGLHolder', i, jm_run, [l_renderer],
    [nop]).

