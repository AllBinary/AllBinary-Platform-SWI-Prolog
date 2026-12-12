% Generated Code Do Not Modify

jclass('JcOpenGLBitmap', 'JcPlatformBitmapBase', [], [f_image = null], [], 'org.allbinary.graphics', class).

jmethod('JcOpenGLBitmap', s, jclinit, [],
    [nop,
        do(scall('JcPlatformBitmapBase', jclinit, []))]).

    
jmethod('JcOpenGLBitmap', s, jnew, [l_bitmap],
    [ret(alloc('JcOpenGLBitmap', jinit_JcOpenGLBitmap, [l_bitmap], false))]).

jmethod('JcOpenGLBitmap', i, jinit_JcOpenGLBitmap, [l_bitmap],
    [nop,
        do(nv(this, 'JcPlatformBitmapBase', jinit_JcPlatformBitmapBase, [])),
        set(fld(this, f_image), l_bitmap)]).

    
jmethod('JcOpenGLBitmap', i, jm_getImage, [],
    [nop,
        ret(fld(this, f_image))]).

    
jmethod('JcOpenGLBitmap', i, jm_getDepth, [],
    [nop,
        if(send(fld(this, f_image), jm_isMutable, []), [
            local(l_mutableImage, fld(this, f_image)),
            ret(send(l_mutableImage, jm_getDepth, []))], [
            local(l_immutableImage, fld(this, f_image)),
            ret(send(l_immutableImage, jm_getDepth, []))])]).

    
jmethod('JcOpenGLBitmap', i, jm_getPixels, [l_pixels, l_offset, l_stride, l_x, l_y, l_width, l_height],
    [nop,
        if(send(fld(this, f_image), jm_isMutable, []), [
            local(l_mutableImage, fld(this, f_image)),
            do(send(l_mutableImage, jm_getRGB, [l_pixels, l_offset, l_stride, l_x, l_y, l_width, l_height]))], [
            local(l_immutableImage, fld(this, f_image)),
            do(send(l_immutableImage, jm_getRGB, [l_pixels, l_offset, l_stride, l_x, l_y, l_width, l_height]))])]).

    
jmethod('JcOpenGLBitmap', i, jm_setPixels, [l_pixels, l_offset, l_stride, l_x, l_y, l_width, l_height],
    [nop,
        do(send(fld(this, f_image), jm_setRGB2, [l_pixels, l_offset, l_height, l_x, l_y, l_width, l_height]))]).

    
jmethod('JcOpenGLBitmap', i, jm_getWidth, [],
    [nop,
        ret(send(fld(this, f_image), jm_getWidth, []))]).

    
jmethod('JcOpenGLBitmap', i, jm_getHeight, [],
    [nop,
        ret(send(fld(this, f_image), jm_getHeight, []))]).

    
jmethod('JcOpenGLBitmap', i, jm_recycle, [],
    [nop,
        do(send(scall('JcDisposalUtil', jm_getInstance, []), jm_disposeImage, [fld(this, f_image)]))]).

