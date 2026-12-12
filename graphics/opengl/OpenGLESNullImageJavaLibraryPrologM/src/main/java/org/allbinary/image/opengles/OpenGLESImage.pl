% Generated Code Do Not Modify

jclass('JcOpenGLESImage', 'JcImage', ['JcOpenGLSurfaceChangedInterface'], [f_commonStrings = null, f_textureFactory = null, f_openGLBitmap = null, f_openGLESImageProperties = null, f_imageProcessor = null, f_openGLESImageTranslate = null], ['NULL_OPENGL_IMAGE' = null, 'texture2dList' = null, 'TYPE' = 0], 'org.allbinary.image.opengles', class).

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
        do(nv(this, 'JcImage', jinit_JcImage, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_openGLESImageProperties), new('JcOpenGLESImageProperties', [])),
        set(fld(this, f_imageProcessor), scall('JcOpenGLESImageProcessor', jm_getInstance, [])),
        set(fld(this, f_openGLESImageTranslate), scall('JcOpenGLESImageTranslate', jm_getInstance, [])),
        set(fld(this, f_openGLBitmap), send(l_bitmapFactory, jm_createBitmap, [l_image])),
        set(fld(this, f_textureFactory), l_textureFactory)]).

    
jmethod('JcOpenGLESImage', i, jm_set, [l_gl],
    [nop,
        throw(new('JcException', [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED)]))]).

    
jmethod('JcOpenGLESImage', i, jm_initTexture, [l_gl],
    [nop,
        ret(false)]).

    
jmethod('JcOpenGLESImage', i, jm_drawRegion, [l_gl, l_viewHeight, l_x_src, l_y_src, l_width, l_height, l_x, l_y, l_z],
    [nop]).

    
jmethod('JcOpenGLESImage', i, jm_draw, [l_gl, l_x, l_y, l_z],
    [nop]).

    
jmethod('JcOpenGLESImage', i, jm_getType, [],
    [nop,
        ret(sf('JcOpenGLESImage', 'TYPE'))]).

