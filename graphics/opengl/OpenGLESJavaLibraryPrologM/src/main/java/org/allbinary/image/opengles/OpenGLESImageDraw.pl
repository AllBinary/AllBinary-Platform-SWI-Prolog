% Generated Code Do Not Modify

jclass('JcOpenGLESImageDraw', 'JObject', [], [], ['instance' = null], 'org.allbinary.image.opengles', class).

jmethod('JcOpenGLESImageDraw', s, jclinit, [],
    [nop,
        set(sf('JcOpenGLESImageDraw', 'instance'), new('JcOpenGLESImageDraw', []))]).

jmethod('JcOpenGLESImageDraw', s, jnew, [],
    [ret(alloc('JcOpenGLESImageDraw', jinit_JcOpenGLESImageDraw, [], false))]).

jmethod('JcOpenGLESImageDraw', i, jinit_JcOpenGLESImageDraw, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcOpenGLESImageDraw', s, jm_getInstance, [],
    [nop,
        ret(sf('JcOpenGLESImageDraw', 'instance'))]).

    
jmethod('JcOpenGLESImageDraw', i, jm_drawRegion, [l_gl, l_viewHeight, l_x_src, l_y_src, l_width, l_height, l_x, l_y, l_z],
    [nop]).

    
jmethod('JcOpenGLESImageDraw', i, jm_draw, [l_gl, l_x, l_y, l_z],
    [nop]).

