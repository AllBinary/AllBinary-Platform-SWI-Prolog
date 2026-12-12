% Generated Code Do Not Modify

jclass('JcWithNormalAttributePointerOpenGLProcessor', 'JcObjectThreedOpenGLProcessor', [], [], ['instance' = null], 'org.allbinary.graphics.opengles', class).

jmethod('JcWithNormalAttributePointerOpenGLProcessor', s, jclinit, [],
    [nop,
        do(scall('JcObjectThreedOpenGLProcessor', jclinit, [])),
        set(sf('JcWithNormalAttributePointerOpenGLProcessor', 'instance'), new('JcWithNormalAttributePointerOpenGLProcessor', []))]).

    
jmethod('JcWithNormalAttributePointerOpenGLProcessor', s, jm_getInstance, [],
    [nop,
        ret(sf('JcWithNormalAttributePointerOpenGLProcessor', 'instance'))]).

    
jmethod('JcWithNormalAttributePointerOpenGLProcessor', s, jnew, [],
    [ret(alloc('JcWithNormalAttributePointerOpenGLProcessor', jinit_JcWithNormalAttributePointerOpenGLProcessor, [], false))]).

jmethod('JcWithNormalAttributePointerOpenGLProcessor', i, jinit_JcWithNormalAttributePointerOpenGLProcessor, [],
    [nop,
        do(nv(this, 'JcObjectThreedOpenGLProcessor', jinit_JcObjectThreedOpenGLProcessor, []))]).

    
jmethod('JcWithNormalAttributePointerOpenGLProcessor', i, jm_process, [l_gl, l_aObject3d],
    [nop,
        throw(new('JcRuntimeException', []))]).

