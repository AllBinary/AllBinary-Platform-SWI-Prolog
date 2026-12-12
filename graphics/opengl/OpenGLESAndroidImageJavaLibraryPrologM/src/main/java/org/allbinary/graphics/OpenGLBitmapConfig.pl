% Generated Code Do Not Modify

jclass('JcOpenGLBitmapConfig', 'JObject', [], [f_bitmapConfig = null], [], 'org.allbinary.graphics', class).

jmethod('JcOpenGLBitmapConfig', s, jclinit, [],
    [nop]).

    
jmethod('JcOpenGLBitmapConfig', s, jnew, [l_bitmapConfig],
    [ret(alloc('JcOpenGLBitmapConfig', jinit_JcOpenGLBitmapConfig, [l_bitmapConfig], false))]).

jmethod('JcOpenGLBitmapConfig', i, jinit_JcOpenGLBitmapConfig, [l_bitmapConfig],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_bitmapConfig), l_bitmapConfig)]).

