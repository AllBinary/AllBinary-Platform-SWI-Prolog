% Generated Code Do Not Modify

jclass('JcOpenGLImageUtilBase', 'JObject', [], [], [], 'org.allbinary.image.opengles', class).

jmethod('JcOpenGLImageUtilBase', s, jclinit, [],
    [nop]).

jmethod('JcOpenGLImageUtilBase', s, jnew, [],
    [ret(alloc('JcOpenGLImageUtilBase', jinit_JcOpenGLImageUtilBase, [], false))]).

jmethod('JcOpenGLImageUtilBase', i, jinit_JcOpenGLImageUtilBase, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcOpenGLImageUtilBase', i, jm_paint, [l_alphaBitmap, l_originalBitmap, l_index],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcOpenGLImageUtilBase', i, jm_paint, [l_colorBitmap, l_originalBitmap, l_alpha, l_basicColor],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcOpenGLImageUtilBase', i, jm_createImage, [l_name],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcOpenGLImageUtilBase', i, jm_createImageFromInputStream, [l_inputStream],
    [nop,
        throw(new('JcRuntimeException', []))]).

