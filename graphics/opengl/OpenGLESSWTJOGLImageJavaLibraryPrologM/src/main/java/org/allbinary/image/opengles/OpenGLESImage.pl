% Generated Code Do Not Modify

jclass('JcOpenGLESImage', 'JcImage', ['JcOpenGLSurfaceChangedInterface'], [f_logUtil = null, f_commonStrings = null, f_textureFactory = null, f_openGLBitmap = null, f_imageProcessor = null, f_openGLESImageTranslate = null, f_openGLESImageProperties = null], ['NULL_OPENGL_IMAGE' = null, 'texture2dList' = null, 'TYPE' = 0], 'org.allbinary.image.opengles', class).

jmethod('JcOpenGLESImage', s, jclinit, [],
    [nop,
        do(scall('JcImage', jclinit, [])),
        set(sf('JcOpenGLESImage', 'NULL_OPENGL_IMAGE'), new('JcOpenGLESImage', [sf('JcNullImage', 'NULL_IMAGE'), sf('JcPlatformBitmapBaseFactory', 'NULL_PLATFORM_BITMAP_BASE_FACTORY'), sf('JcPlatformTextureBaseFactory', 'NULL_PLATFORM_TEXTURE_BASE_FACTORY')])),
        set(sf('JcOpenGLESImage', 'texture2dList'), new('JcBasicArrayListD', [])),
        set(sf('JcOpenGLESImage', 'TYPE'), 4)]).

    
jmethod('JcOpenGLESImage', s, jnew, [l_image, l_bitmapFactory, l_textureFactory],
    [ret(alloc('JcOpenGLESImage', jinit_JcOpenGLESImage, [l_image, l_bitmapFactory, l_textureFactory], false))]).

jmethod('JcOpenGLESImage', i, jinit_JcOpenGLESImage, [l_image, l_bitmapFactory, l_textureFactory],
    [nop,
        do(nv(this, 'JcImage', jinit_JcImage, [send(l_image, jm_getName, []), sf('JcPostLoadImageProcessor', 'NULL_POST_LOAD_IMAGE_PROCESSOR')])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_imageProcessor), scall('JcOpenGLESImageProcessor', jm_getInstance, [])),
        set(fld(this, f_openGLESImageTranslate), scall('JcOpenGLESImageTranslate', jm_getInstance, [])),
        set(fld(this, f_openGLESImageProperties), new('JcOpenGLESImageProperties', [])),
        set(fld(this, f_openGLBitmap), send(l_bitmapFactory, jm_createBitmap, [l_image])),
        set(fld(this, f_textureFactory), l_textureFactory),
        do(send(scall('JcOpenGLImageCacheFactory', jm_getInstance, []), jm_init, [this])),
        set(fld(this, f_platformImage), scall('JcOpenGLESPostLoadPlatformImage', jm_getInstance, []))]).

    
jmethod('JcOpenGLESImage', i, jm_getHeight, [],
    [nop,
        ret(conv(i, bin(d, mul, send(fld(this, f_openGLBitmap), jm_getHeight, []), fld(fld(this, f_openGLESImageProperties), f_scaleY2))))]).

    
jmethod('JcOpenGLESImage', i, jm_getWidth, [],
    [nop,
        ret(conv(i, bin(d, mul, send(fld(this, f_openGLBitmap), jm_getWidth, []), fld(fld(this, f_openGLESImageProperties), f_scaleX2))))]).

    
jmethod('JcOpenGLESImage', i, jm_set, [l_gl],
    [nop,
        throw(new('JcException', [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED)]))]).

    
jmethod('JcOpenGLESImage', i, jm_initTexture, [l_gl],
    [nop,
        if(not(send(sf('JcOpenGLESImage', 'texture2dList'), jm_contains, [this])), [
            do(send(sf('JcOpenGLESImage', 'texture2dList'), jm_add, [this])),
            local(l_textures, newarr([1], 0)),
            do(send(l_gl, jm_glEnable, [sf('JcGL10', 'GL_TEXTURE_2D')])),
            if(ne(fld(fld(this, f_openGLESImageProperties), f_textureID), neg(i, 1)), [
                set(idx(l_textures, 0), fld(fld(this, f_openGLESImageProperties), f_textureID)),
                do(send(l_gl, jm_glDeleteTextures, [1, l_textures, 0]))], []),
            do(send(l_gl, jm_glGenTextures, [1, l_textures, 0])),
            set(fld(fld(this, f_openGLESImageProperties), f_textureID), idx(l_textures, 0)),
            do(send(l_gl, jm_glBindTexture, [sf('JcGL10', 'GL_TEXTURE_2D'), fld(fld(this, f_openGLESImageProperties), f_textureID)])),
            do(send(l_gl, jm_glTexParameterf, [sf('JcGL10', 'GL_TEXTURE_2D'), sf('JcGL10', 'GL_TEXTURE_MIN_FILTER'), sf('JcGL10', 'GL_NEAREST')])),
            do(send(l_gl, jm_glTexParameterf, [sf('JcGL10', 'GL_TEXTURE_2D'), sf('JcGL10', 'GL_TEXTURE_WRAP_S'), sf('JcGL10', 'GL_CLAMP_TO_EDGE')])),
            do(send(l_gl, jm_glTexParameterf, [sf('JcGL10', 'GL_TEXTURE_2D'), sf('JcGL10', 'GL_TEXTURE_WRAP_T'), sf('JcGL10', 'GL_CLAMP_TO_EDGE')])),
            ret(true)], []),
        ret(false)]).

    
jmethod('JcOpenGLESImage', i, jm_drawRegion, [l_gl, l_viewHeight, l_x_src, l_y_src, l_width, l_height, l_x, l_y, l_z],
    [nop]).

    
jmethod('JcOpenGLESImage', i, jm_draw, [l_gl, l_x, l_y, l_z],
    [nop]).

    
jmethod('JcOpenGLESImage', i, jm_getType, [],
    [nop,
        ret(sf('JcOpenGLESImage', 'TYPE'))]).

    
jmethod('JcOpenGLESImage', i, jm_toString, [],
    [nop,
        local(l_graphicsStrings, scall('JcGraphicsStrings', jm_getInstance, [])),
        ret(send(send(send(send(send(new('JcStringMaker', []), jm_append, [send(this, jm_getName, [])]), jm_append, [sup(this, 'JcImage', jm_toString, [])]), jm_append, [fld(l_graphicsStrings, f_OPACITY)]), jm_appendfloat, [fld(fld(this, f_openGLESImageProperties), f_alphaf)]), jm_toString, []))]).

