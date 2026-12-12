% Generated Code Do Not Modify

jclass('JcOpenGLVersionValidator', 'JObject', [], [f_EGL_CONTEXT_CLIENT_VERSION_VALUE = 0], ['instance' = null], 'org.allbinary.graphics.opengles', class).

jmethod('JcOpenGLVersionValidator', s, jclinit, [],
    [nop,
        set(sf('JcOpenGLVersionValidator', 'instance'), new('JcOpenGLVersionValidator', []))]).

jmethod('JcOpenGLVersionValidator', s, jnew, [],
    [ret(alloc('JcOpenGLVersionValidator', jinit_JcOpenGLVersionValidator, [], false))]).

jmethod('JcOpenGLVersionValidator', i, jinit_JcOpenGLVersionValidator, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_EGL_CONTEXT_CLIENT_VERSION_VALUE), neg(i, 1))]).

    
jmethod('JcOpenGLVersionValidator', s, jm_getInstance, [],
    [nop,
        ret(sf('JcOpenGLVersionValidator', 'instance'))]).

    
jmethod('JcOpenGLVersionValidator', i, jm_isGL31OrHigher, [],
    [nop,
        ret(false)]).

    
jmethod('JcOpenGLVersionValidator', i, jm_isAvailable, [l_glVersionRequired],
    [nop,
        ret(false)]).

    
jmethod('JcOpenGLVersionValidator', i, jm_setShaderComposite, [l_shaderComposite, l_anyType],
    [nop]).

