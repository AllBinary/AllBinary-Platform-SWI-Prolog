% Generated Code Do Not Modify

jclass('JcOpenGLESGL11ExtImageFactory', 'JcOpenGLImageFactory', [], [], [], 'org.allbinary.image.opengles', class).

jmethod('JcOpenGLESGL11ExtImageFactory', s, jclinit, [],
    [nop,
        do(scall('JcOpenGLImageFactory', jclinit, []))]).

jmethod('JcOpenGLESGL11ExtImageFactory', s, jnew, [],
    [ret(alloc('JcOpenGLESGL11ExtImageFactory', jinit_JcOpenGLESGL11ExtImageFactory, [], false))]).

jmethod('JcOpenGLESGL11ExtImageFactory', i, jinit_JcOpenGLESGL11ExtImageFactory, [],
    [do(nv(this, 'JcOpenGLImageFactory', jinit_JcOpenGLImageFactory, []))]).

    
jmethod('JcOpenGLESGL11ExtImageFactory', i, jm_getInstance, [l_image, l_bitmapFactory, l_textureFactory],
    [nop,
        if(any([and(ne(l_image, null), not(inst(l_image, 'JcImage'))), and(ne(l_bitmapFactory, null), not(inst(l_bitmapFactory, 'JcPlatformBitmapBaseFactory'))), and(ne(l_textureFactory, null), not(inst(l_textureFactory, 'JcPlatformTextureBaseFactory')))]), [ret(sup(this, 'JcOpenGLImageFactory', jm_getInstance, [l_image, l_bitmapFactory, l_textureFactory]))], []),
        ret(new('JcOpenGLESGL11ExtImage', [l_image, l_bitmapFactory, l_textureFactory]))]).

