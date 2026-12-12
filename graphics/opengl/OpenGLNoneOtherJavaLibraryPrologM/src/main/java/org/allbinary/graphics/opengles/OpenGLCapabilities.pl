% Generated Code Do Not Modify

jclass('JcOpenGLCapabilities', 'JObject', [], [f_CUSTOM_GL_SURFACE_VIEW = false, f_VERSION_1_0 = null, f_VERSION_1_1 = null, f_VERSION_2_0 = null, f_VERSION_3_0 = null, f_VERSION_3_1 = null, f_VERSION_3_2 = null, f_VERSION_HIGHER_THAN_EXISTS = null, f_glVersion = null, f_shaderVersion = 0, f_glInstanceVersion = null, f_maxTextureSize = 0], ['instance' = null], 'org.allbinary.graphics.opengles', class).

jmethod('JcOpenGLCapabilities', s, jclinit, [],
    [nop,
        set(sf('JcOpenGLCapabilities', 'instance'), new('JcOpenGLCapabilities', []))]).

    
jmethod('JcOpenGLCapabilities', s, jm_getInstance, [],
    [nop,
        ret(sf('JcOpenGLCapabilities', 'instance'))]).

    
jmethod('JcOpenGLCapabilities', s, jnew, [],
    [ret(alloc('JcOpenGLCapabilities', jinit_JcOpenGLCapabilities, [], false))]).

jmethod('JcOpenGLCapabilities', i, jinit_JcOpenGLCapabilities, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_CUSTOM_GL_SURFACE_VIEW), true),
        set(fld(this, f_VERSION_1_0), "1.0"),
        set(fld(this, f_VERSION_1_1), "1.1"),
        set(fld(this, f_VERSION_2_0), "2.0"),
        set(fld(this, f_VERSION_3_0), "3.0"),
        set(fld(this, f_VERSION_3_1), "3.1"),
        set(fld(this, f_VERSION_3_2), "3.2"),
        set(fld(this, f_VERSION_HIGHER_THAN_EXISTS), "999.999"),
        set(fld(this, f_glVersion), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_shaderVersion), 0),
        set(fld(this, f_glInstanceVersion), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_maxTextureSize), 64)]).

    
jmethod('JcOpenGLCapabilities', i, jm_isInitialized, [],
    [nop,
        ret(true)]).

    
jmethod('JcOpenGLCapabilities', i, jm_initCapabilities, [l_gl],
    [nop]).

    
jmethod('JcOpenGLCapabilities', i, jm_isGlExtensionDrawTexture, [],
    [nop,
        ret(false)]).

    
jmethod('JcOpenGLCapabilities', i, jm_getGlVersion, [],
    [nop,
        ret(fld(this, f_glVersion))]).

    
jmethod('JcOpenGLCapabilities', i, jm_isVertexBufferObjectSupport, [],
    [nop,
        ret(false)]).

    
jmethod('JcOpenGLCapabilities', i, jm_isTextureSizeValid, [l_widthAndHeight],
    [nop,
        ret(true)]).

