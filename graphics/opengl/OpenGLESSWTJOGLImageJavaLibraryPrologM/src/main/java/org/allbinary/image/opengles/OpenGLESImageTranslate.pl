% Generated Code Do Not Modify

jclass('JcOpenGLESImageTranslate', 'JObject', [], [], ['instance' = null], 'org.allbinary.image.opengles', class).

jmethod('JcOpenGLESImageTranslate', s, jclinit, [],
    [nop,
        set(sf('JcOpenGLESImageTranslate', 'instance'), new('JcOpenGLESImageTranslate', []))]).

jmethod('JcOpenGLESImageTranslate', s, jnew, [],
    [ret(alloc('JcOpenGLESImageTranslate', jinit_JcOpenGLESImageTranslate, [], false))]).

jmethod('JcOpenGLESImageTranslate', i, jinit_JcOpenGLESImageTranslate, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcOpenGLESImageTranslate', s, jm_getInstance, [],
    [nop,
        ret(sf('JcOpenGLESImageTranslate', 'instance'))]).

    
jmethod('JcOpenGLESImageTranslate', i, jm_translate, [l_gl, l_openGLESImage, l_x, l_y],
    [nop,
        do(send(fld(l_openGLESImage, f_imageProcessor), jm_translate, [l_gl, l_x, l_y]))]).

    
jmethod('JcOpenGLESImageTranslate', i, jm_translate2, [l_gl, l_openGLESImage],
    [nop]).

