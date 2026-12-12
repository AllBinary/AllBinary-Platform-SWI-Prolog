% Generated Code Do Not Modify

jclass('JcOpenGLImageCache', 'JcImageCache', [], [f_imageCache = null, f_preResourceImageUtil = null, f_gl = null, f_lock_OpenGLImageCache = null, f_list = null, f_renderer = null], [], 'org.allbinary.image.opengles', class).

jmethod('JcOpenGLImageCache', s, jclinit, [],
    [nop,
        do(scall('JcImageCache', jclinit, []))]).

    
jmethod('JcOpenGLImageCache', s, jnew, [],
    [ret(alloc('JcOpenGLImageCache', jinit_JcOpenGLImageCache, [], false))]).

jmethod('JcOpenGLImageCache', i, jinit_JcOpenGLImageCache, [],
    [nop,
        do(nv(this, 'JcImageCache', jinit_JcImageCache, [])),
        set(fld(this, f_imageCache), scall('JcImageCacheFactory', jm_getInstance, [])),
        set(fld(this, f_preResourceImageUtil), scall('JcPreResourceImageUtil', jm_getInstance, [])),
        set(fld(this, f_gl), sf('JcNullGL10', 'NULL_GL10')),
        set(fld(this, f_lock_OpenGLImageCache), new('JcSynchObject', [])),
        set(fld(this, f_list), new('JcBasicArrayListD', [])),
        set(fld(this, f_renderer), new('JcAllBinaryRendererBase3', []))]).

    
jmethod('JcOpenGLImageCache', i, jm_addListener, [l_renderer],
    [nop,
        set(fld(this, f_renderer), l_renderer)]).

    
jmethod('JcOpenGLImageCache', i, jm_update, [l_gl],
    [nop,
        set(fld(this, f_gl), l_gl),
        block([do(fld(this, f_lock_OpenGLImageCache)), 
            for([local(l_index, bin(i, sub, send(fld(this, f_list), jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
                local(l_openGLESImage, idx(fld(fld(this, f_list), f_objectArray), l_index)),
                if(ne(l_openGLESImage, sf('JcOpenGLESImage', 'NULL_OPENGL_IMAGE')), [
                    do(send(l_openGLESImage, jm_set, [l_gl]))], [])])])]).

    
jmethod('JcOpenGLImageCache', i, jm_createImage, [l_caller, l_width, l_height],
    [nop,
        local(l_textureSize, l_width),
        if(cmp(gt, l_height, l_width), [
            set(l_textureSize, l_height)], []),
        while(ne(bin(i, rem, l_textureSize, 4), 0), [
            do(pre(l_textureSize, i, 1))]),
        set(l_width, l_textureSize),
        set(l_height, l_textureSize),
        local(l_image2, send(fld(this, f_imageCache), jm_get, [l_caller, l_width, l_height])),
        local(l_image, send(fld(this, f_preResourceImageUtil), jm_encapsulate, [l_image2])),
        block([do(fld(this, f_lock_OpenGLImageCache)), 
            if(ne(l_image, sf('JcNullImage', 'NULL_IMAGE')), [
                do(send(fld(this, f_list), jm_add, [l_image]))], [])]),
        ret(l_image)]).

    
jmethod('JcOpenGLImageCache', i, jm_createImageFromInputStream, [l_key, l_inputStream],
    [nop,
        if(any([and(ne(l_inputStream, null), not(inst(l_inputStream, 'JcInputStream')))]), [ret(sup(this, 'JcImageCache', jm_createImageFromInputStream, [l_key, l_inputStream]))], []),
        local(l_cachedImage, send(fld(this, f_imageCache), jm_getWithKey, [l_key])),
        local(l_image, send(fld(this, f_preResourceImageUtil), jm_encapsulate, [l_cachedImage])),
        block([do(fld(this, f_lock_OpenGLImageCache)), 
            if(ne(l_image, sf('JcNullImage', 'NULL_IMAGE')), [
                do(send(fld(this, f_list), jm_add, [l_image]))], [])]),
        ret(l_image)]).

    
jmethod('JcOpenGLImageCache', i, jm_getGlP, [],
    [nop,
        ret(fld(this, f_gl))]).

    
jmethod('JcOpenGLImageCache', i, jm_init, [l_image],
    [nop,
        try([
            block([do(fld(this, f_lock_OpenGLImageCache)), 
                if(send(fld(this, f_list), jm_contains, [l_image]), [
                    throw(new('JcRuntimeException', []))], []),
                do(send(fld(this, f_list), jm_add, [l_image]))]),
            do(send(fld(this, f_renderer), jm_add, [l_image]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_INIT), l_e]))])], none)]).

