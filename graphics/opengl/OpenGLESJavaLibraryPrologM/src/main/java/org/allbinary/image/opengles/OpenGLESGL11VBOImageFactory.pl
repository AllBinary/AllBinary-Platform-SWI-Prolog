% Generated Code Do Not Modify

jclass('JcOpenGLESGL11VBOImageFactory', 'JcOpenGLImageFactory', [], [], [], 'org.allbinary.image.opengles', class).

jmethod('JcOpenGLESGL11VBOImageFactory', s, jclinit, [],
    [nop,
        do(scall('JcOpenGLImageFactory', jclinit, []))]).

jmethod('JcOpenGLESGL11VBOImageFactory', s, jnew, [],
    [ret(alloc('JcOpenGLESGL11VBOImageFactory', jinit_JcOpenGLESGL11VBOImageFactory, [], false))]).

jmethod('JcOpenGLESGL11VBOImageFactory', i, jinit_JcOpenGLESGL11VBOImageFactory, [],
    [do(nv(this, 'JcOpenGLImageFactory', jinit_JcOpenGLImageFactory, []))]).

    
jmethod('JcOpenGLESGL11VBOImageFactory', i, jm_getInstance, [l_image, l_bitmapFactory, l_textureFactory],
    [nop,
        if(any([and(ne(l_image, null), not(inst(l_image, 'JcImage'))), and(ne(l_bitmapFactory, null), not(inst(l_bitmapFactory, 'JcPlatformBitmapBaseFactory'))), and(ne(l_textureFactory, null), not(inst(l_textureFactory, 'JcPlatformTextureBaseFactory')))]), [ret(sup(this, 'JcOpenGLImageFactory', jm_getInstance, [l_image, l_bitmapFactory, l_textureFactory]))], []),
        ret(new('JcOpenGLESGL10Image', [l_image, l_bitmapFactory, l_textureFactory]))]).

