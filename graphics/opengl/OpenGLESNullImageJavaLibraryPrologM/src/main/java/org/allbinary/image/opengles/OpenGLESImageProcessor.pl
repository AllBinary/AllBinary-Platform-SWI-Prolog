% Generated Code Do Not Modify

jclass('JcOpenGLESImageProcessor', 'JObject', [], [], ['instance' = null], 'org.allbinary.image.opengles', class).

jmethod('JcOpenGLESImageProcessor', s, jclinit, [],
    [nop,
        set(sf('JcOpenGLESImageProcessor', 'instance'), new('JcOpenGLESImageProcessor', []))]).

jmethod('JcOpenGLESImageProcessor', s, jnew, [],
    [ret(alloc('JcOpenGLESImageProcessor', jinit_JcOpenGLESImageProcessor, [], false))]).

jmethod('JcOpenGLESImageProcessor', i, jinit_JcOpenGLESImageProcessor, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcOpenGLESImageProcessor', s, jm_getInstance, [],
    [nop,
        ret(sf('JcOpenGLESImageProcessor', 'instance'))]).

    
jmethod('JcOpenGLESImageProcessor', i, jm_translate, [l_gl, l_translateX, l_translateY],
    [nop]).

    
jmethod('JcOpenGLESImageProcessor', i, jm_rotate, [l_gl, l_angle],
    [nop]).

    
jmethod('JcOpenGLESImageProcessor', i, jm_scale, [l_gl, l_scaleX, l_scaleY],
    [nop]).

    
jmethod('JcOpenGLESImageProcessor', i, jm_colorMask, [l_gl, l_red, l_green, l_blue, l_alpha],
    [nop]).

