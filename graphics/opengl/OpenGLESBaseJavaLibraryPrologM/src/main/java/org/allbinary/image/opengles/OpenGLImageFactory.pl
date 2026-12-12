% Generated Code Do Not Modify

jclass('JcOpenGLImageFactory', 'JObject', [], [], ['NULL_OPENGL_IMAGE_FACTORY' = null], 'org.allbinary.image.opengles', class).

jmethod('JcOpenGLImageFactory', s, jclinit, [],
    [nop,
        set(sf('JcOpenGLImageFactory', 'NULL_OPENGL_IMAGE_FACTORY'), new('JcOpenGLImageFactory', []))]).

jmethod('JcOpenGLImageFactory', s, jnew, [],
    [ret(alloc('JcOpenGLImageFactory', jinit_JcOpenGLImageFactory, [], false))]).

jmethod('JcOpenGLImageFactory', i, jinit_JcOpenGLImageFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcOpenGLImageFactory', i, jm_getInstance, [l_image, l_bitmapFactory, l_textureFactory],
    [nop,
        throw(new('JcRuntimeException', []))]).

