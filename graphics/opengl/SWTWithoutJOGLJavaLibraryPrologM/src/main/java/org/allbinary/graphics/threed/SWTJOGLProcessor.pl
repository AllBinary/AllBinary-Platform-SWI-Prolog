% Generated Code Do Not Modify

jclass('JcSWTJOGLProcessor', 'JObject', ['JcRunnable'], [f_glHolder = null], ['instance' = null], 'org.allbinary.graphics.threed', class).

jmethod('JcSWTJOGLProcessor', s, jclinit, [],
    [nop,
        set(sf('JcSWTJOGLProcessor', 'instance'), new('JcSWTJOGLProcessor', []))]).

jmethod('JcSWTJOGLProcessor', s, jnew, [],
    [ret(alloc('JcSWTJOGLProcessor', jinit_JcSWTJOGLProcessor, [], false))]).

jmethod('JcSWTJOGLProcessor', i, jinit_JcSWTJOGLProcessor, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_glHolder), anon(1, 'JcAnon_org_allbinary_graphics_threed_SWTJOGLProcessor_1', 'JcGLHolder', [], [m(jm_run, [l_renderer], [nop])], []))]).

    
jmethod('JcSWTJOGLProcessor', s, jm_getInstance, [],
    [nop,
        ret(sf('JcSWTJOGLProcessor', 'instance'))]).

    
jmethod('JcSWTJOGLProcessor', i, jm_init, [l_display, l_comp],
    [nop]).

    
jmethod('JcSWTJOGLProcessor', i, jm_isHolderCreated, [],
    [nop,
        ret(fld(fld(this, f_glHolder), f_isCreated))]).

    
jmethod('JcSWTJOGLProcessor', i, jm_setRenderer, [l_renderer],
    [nop]).

    
jmethod('JcSWTJOGLProcessor', i, jm_isJOGL, [],
    [nop,
        ret(false)]).

    
jmethod('JcSWTJOGLProcessor', i, jm_createSurface, [],
    [nop]).

    
jmethod('JcSWTJOGLProcessor', i, jm_onSurfaceCreated, [],
    [nop]).

    
jmethod('JcSWTJOGLProcessor', i, jm_onSurfaceChangedForEvent, [l_event],
    [nop]).

    
jmethod('JcSWTJOGLProcessor', i, jm_onSurfaceChanged, [],
    [nop]).

    
jmethod('JcSWTJOGLProcessor', i, jm_onSurfaceChangedWH, [l_width, l_height],
    [nop]).

    
jmethod('JcSWTJOGLProcessor', i, jm_addListener, [],
    [nop]).

    
jmethod('JcSWTJOGLProcessor', i, jm_addListeners, [l_midlet],
    [nop]).

    
jmethod('JcSWTJOGLProcessor', i, jm_run, [],
    [nop]).

    
jmethod('JcSWTJOGLProcessor', i, jm_clear, [],
    [nop]).

    
jmethod('JcSWTJOGLProcessor', i, jm_setCustom, [l_width, l_height, l_ratio],
    [nop]).

    
jmethod('JcSWTJOGLProcessor', i, jm_setRatioProcessor, [l_ratioProcessor],
    [nop]).

    
jmethod('JcSWTJOGLProcessor', i, jm_charWidth, [l_font, l_ch],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcSWTJOGLProcessor', i, jm_charsWidth, [l_font, l_ch, l_offset, l_length],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcSWTJOGLProcessor', i, jm_stringWidth, [l_font, l_str],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcSWTJOGLProcessor', i, jm_substringWidth, [l_font, l_str, l_offset, l_len],
    [nop,
        throw(new('JcRuntimeException', []))]).

jclass('JcAnon_org_allbinary_graphics_threed_SWTJOGLProcessor_1', 'JcGLHolder', [], [jcap = []], [], 'org.allbinary.graphics.threed', anonymous).

