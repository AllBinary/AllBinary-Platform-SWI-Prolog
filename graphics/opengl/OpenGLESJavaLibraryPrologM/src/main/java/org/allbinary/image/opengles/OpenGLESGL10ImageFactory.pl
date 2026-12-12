% Generated Code Do Not Modify

jclass('JcOpenGLESGL10ImageFactory', 'JcOpenGLImageFactory', [], [], [], 'org.allbinary.image.opengles', class).

jmethod('JcOpenGLESGL10ImageFactory', s, jclinit, [],
    [nop,
        do(scall('JcOpenGLImageFactory', jclinit, []))]).

jmethod('JcOpenGLESGL10ImageFactory', s, jnew, [],
    [ret(alloc('JcOpenGLESGL10ImageFactory', jinit_JcOpenGLESGL10ImageFactory, [], false))]).

jmethod('JcOpenGLESGL10ImageFactory', i, jinit_JcOpenGLESGL10ImageFactory, [],
    [do(nv(this, 'JcOpenGLImageFactory', jinit_JcOpenGLImageFactory, []))]).

    
jmethod('JcOpenGLESGL10ImageFactory', i, jm_getInstance, [l_image, l_bitmapFactory, l_textureFactory],
    [nop,
        if(any([and(ne(l_image, null), not(inst(l_image, 'JcImage'))), and(ne(l_bitmapFactory, null), not(inst(l_bitmapFactory, 'JcPlatformBitmapBaseFactory'))), and(ne(l_textureFactory, null), not(inst(l_textureFactory, 'JcPlatformTextureBaseFactory')))]), [ret(sup(this, 'JcOpenGLImageFactory', jm_getInstance, [l_image, l_bitmapFactory, l_textureFactory]))], []),
        ret(new('JcOpenGLESGL10Image', [l_image, l_bitmapFactory, l_textureFactory]))]).

