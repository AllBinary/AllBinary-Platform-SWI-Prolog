% Generated Code Do Not Modify

jclass('JcOpenGLUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary.graphics.opengles', class).

jmethod('JcOpenGLUtil', s, jclinit, [],
    [nop,
        set(sf('JcOpenGLUtil', 'instance'), new('JcOpenGLUtil', []))]).

jmethod('JcOpenGLUtil', s, jnew, [],
    [ret(alloc('JcOpenGLUtil', jinit_JcOpenGLUtil, [], false))]).

jmethod('JcOpenGLUtil', i, jinit_JcOpenGLUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcOpenGLUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcOpenGLUtil', 'instance'))]).

    
jmethod('JcOpenGLUtil', i, jm_addImage, [l_image],
    [nop,
        ret(l_image)]).

    
jmethod('JcOpenGLUtil', i, jm_clear, [],
    [nop]).

    
jmethod('JcOpenGLUtil', i, jm_addRunnable, [l_runnable],
    [nop]).

