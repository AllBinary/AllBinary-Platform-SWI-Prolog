% Generated Code Do Not Modify

jclass('JcOpenGLESGraphics', 'JcGraphics', ['JcOpenGLSurfaceChangedInterface', 'JcGraphicsInterface'], [f_commonStrings = null, f_gl = null], [], 'org.allbinary.device', class).

jmethod('JcOpenGLESGraphics', s, jclinit, [],
    [nop,
        do(scall('JcGraphics', jclinit, []))]).

    
jmethod('JcOpenGLESGraphics', s, jnew, [],
    [ret(alloc('JcOpenGLESGraphics', jinit_JcOpenGLESGraphics, [], false))]).

jmethod('JcOpenGLESGraphics', i, jinit_JcOpenGLESGraphics, [],
    [nop,
        do(nv(this, 'JcGraphics', jinit_JcGraphics, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_gl), sf('JcNullGL10', 'NULL_GL10'))]).

    
jmethod('JcOpenGLESGraphics', i, jm_updateGL, [l_gl],
    [nop]).

    
jmethod('JcOpenGLESGraphics', i, jm_set, [l_gl],
    [nop]).

    
jmethod('JcOpenGLESGraphics', i, jm_init, [],
    [nop]).

    
jmethod('JcOpenGLESGraphics', i, jm_update, [],
    [nop]).

    
jmethod('JcOpenGLESGraphics', i, jm_setOrthoginalMode, [],
    [nop]).

    
jmethod('JcOpenGLESGraphics', i, jm_setCameraMode, [],
    [nop]).

    
jmethod('JcOpenGLESGraphics', i, jm_getGl10, [],
    [nop,
        ret(fld(this, f_gl))]).

    
jmethod('JcOpenGLESGraphics', i, jm_setFontDebug, [l_font, l_fontDebug],
    [nop,
        throw(new('JcRuntimeException', []))]).

