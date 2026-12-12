% Generated Code Do Not Modify

jclass('JcOpenGLBitmapFactory', 'JcPlatformBitmapBaseFactory', [], [f_ARGB_8888 = null], ['instance' = null], 'org.allbinary.graphics', class).

jmethod('JcOpenGLBitmapFactory', s, jclinit, [],
    [nop,
        do(scall('JcPlatformBitmapBaseFactory', jclinit, [])),
        set(sf('JcOpenGLBitmapFactory', 'instance'), new('JcOpenGLBitmapFactory', []))]).

jmethod('JcOpenGLBitmapFactory', s, jnew, [],
    [ret(alloc('JcOpenGLBitmapFactory', jinit_JcOpenGLBitmapFactory, [], false))]).

jmethod('JcOpenGLBitmapFactory', i, jinit_JcOpenGLBitmapFactory, [],
    [do(nv(this, 'JcPlatformBitmapBaseFactory', jinit_JcPlatformBitmapBaseFactory, [])),
        set(fld(this, f_ARGB_8888), new('JcOpenGLBitmapConfig', [fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)]))]).

    
jmethod('JcOpenGLBitmapFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcOpenGLBitmapFactory', 'instance'))]).

    
jmethod('JcOpenGLBitmapFactory', i, jm_createBitmap, [l_width, l_height, l_config],
    [nop,
        ret(new('JcOpenGLBitmap', [fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)]))]).

    
jmethod('JcOpenGLBitmapFactory', i, jm_decodeStream, [l_inputStream],
    [nop,
        ret(new('JcOpenGLBitmap', [fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)]))]).

    
jmethod('JcOpenGLBitmapFactory', i, jm_createBitmap, [l_image],
    [nop,
        if(any([and(ne(l_image, null), not(inst(l_image, 'JcImage')))]), [ret(sup(this, 'JcPlatformBitmapBaseFactory', jm_createBitmap, [l_image]))], []),
        ret(new('JcOpenGLBitmap', [fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)]))]).

