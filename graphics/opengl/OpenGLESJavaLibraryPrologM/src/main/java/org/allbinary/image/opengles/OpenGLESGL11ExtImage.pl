% Generated Code Do Not Modify

jclass('JcOpenGLESGL11ExtImage', 'JcOpenGLESImage', [], [f_logUtil_OpenGLESGL11ExtImage = null, f_a = 0, f_rectangle = null], [], 'org.allbinary.image.opengles', class).

jmethod('JcOpenGLESGL11ExtImage', s, jclinit, [],
    [nop,
        do(scall('JcOpenGLESImage', jclinit, []))]).

    
jmethod('JcOpenGLESGL11ExtImage', s, jnew, [l_image, l_bitmapFactory, l_textureFactory],
    [ret(alloc('JcOpenGLESGL11ExtImage', jinit_JcOpenGLESGL11ExtImage, [l_image, l_bitmapFactory, l_textureFactory], false))]).

jmethod('JcOpenGLESGL11ExtImage', i, jinit_JcOpenGLESGL11ExtImage, [l_image, l_bitmapFactory, l_textureFactory],
    [nop,
        do(nv(this, 'JcOpenGLESImage', jinit_JcOpenGLESImage, [l_image, l_bitmapFactory, l_textureFactory])),
        set(fld(this, f_logUtil_OpenGLESGL11ExtImage), scall('JcLogUtil', jm_getInstance, [])),
        do(send(this, jm_onDisplayChangeEvent, [fld(scall('JcDisplayInfoSingleton', jm_getInstance, []), f_displayChangeEvent)])),
        set(fld(this, f_rectangle), arr([0, send(this, jm_getHeight, []), send(this, jm_getWidth, []), neg(i, send(this, jm_getHeight, []))]))]).

    
jmethod('JcOpenGLESGL11ExtImage', i, jm_onDisplayChangeEvent, [l_displayChangeEvent],
    [nop,
        try([
            do(send(fld(this, f_logUtil_OpenGLESGL11ExtImage), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "onResize"])),
            set(fld(this, f_a), bin(i, sub, send(scall('JcDisplayInfoSingleton', jm_getInstance, []), jm_getLastHeight, []), send(this, jm_getHeight, [])))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil_OpenGLESGL11ExtImage), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "onResize", l_e]))])], none)]).

    
jmethod('JcOpenGLESGL11ExtImage', i, jm_set, [l_gl],
    [nop,
        do(send(this, jm_onDisplayChangeEvent, [fld(scall('JcDisplayInfoSingleton', jm_getInstance, []), f_displayChangeEvent)])),
        local(l_gl11, l_gl),
        if(sup(this, 'JcOpenGLESImage', jm_initTexture, [l_gl11]), [
            do(send(fld(this, f_textureFactory), jm_load, [l_gl11, sf('JcGL10', 'GL_TEXTURE_2D'), 0, this, 0, true])),
            do(send(l_gl11, jm_glTexParameteriv, [sf('JcGL10', 'GL_TEXTURE_2D'), sf('JcGL11Ext', 'GL_TEXTURE_CROP_RECT_OES'), fld(this, f_rectangle), 0])),
            do(send(l_gl11, jm_glDisable, [sf('JcGL10', 'GL_TEXTURE_2D')])),
            do(send(scall('JcOpenGLLogUtil', jm_getInstance, []), jm_logError, [l_gl11, this]))], [])]).

    
jmethod('JcOpenGLESGL11ExtImage', i, jm_draw, [l_gl, l_x, l_y, l_z],
    [nop,
        do(send(l_gl, jm_glEnable, [sf('JcGL10', 'GL_TEXTURE_2D')])),
        do(send(l_gl, jm_glBindTexture, [sf('JcGL10', 'GL_TEXTURE_2D'), fld(fld(this, f_openGLESImageProperties), f_textureID)])),
        local(l_gl11Ext, l_gl),
        do(send(l_gl11Ext, jm_glDrawTexfOES, [conv(d, l_x), conv(d, bin(i, sub, fld(this, f_a), l_y)), conv(d, l_z), conv(d, send(this, jm_getWidth, [])), conv(d, send(this, jm_getHeight, []))])),
        do(send(l_gl, jm_glDisable, [sf('JcGL10', 'GL_TEXTURE_2D')]))]).

