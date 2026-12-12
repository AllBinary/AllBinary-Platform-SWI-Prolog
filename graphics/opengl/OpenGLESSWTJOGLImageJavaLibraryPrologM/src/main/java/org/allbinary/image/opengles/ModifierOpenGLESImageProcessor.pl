% Generated Code Do Not Modify

jclass('JcModifierOpenGLESImageProcessor', 'JcOpenGLESImageProcessor', [], [], ['instanceC' = null], 'org.allbinary.image.opengles', class).

jmethod('JcModifierOpenGLESImageProcessor', s, jclinit, [],
    [nop,
        do(scall('JcOpenGLESImageProcessor', jclinit, [])),
        set(sf('JcModifierOpenGLESImageProcessor', 'instanceC'), new('JcModifierOpenGLESImageProcessor', []))]).

jmethod('JcModifierOpenGLESImageProcessor', s, jnew, [],
    [ret(alloc('JcModifierOpenGLESImageProcessor', jinit_JcModifierOpenGLESImageProcessor, [], false))]).

jmethod('JcModifierOpenGLESImageProcessor', i, jinit_JcModifierOpenGLESImageProcessor, [],
    [do(nv(this, 'JcOpenGLESImageProcessor', jinit_JcOpenGLESImageProcessor, []))]).

    
jmethod('JcModifierOpenGLESImageProcessor', s, jm_getInstance, [],
    [nop,
        ret(sf('JcModifierOpenGLESImageProcessor', 'instanceC'))]).

    
jmethod('JcModifierOpenGLESImageProcessor', i, jm_colorMask, [l_gl, l_red, l_green, l_blue, l_alpha],
    [nop,
        do(send(l_gl, jm_glColor4f, [l_red, l_green, l_blue, l_alpha]))]).

