% Generated Code Do Not Modify

jclass('JcColorAttributePointerOpenGLProcessor', 'JcObjectThreedOpenGLProcessor', [], [], ['instance' = null], 'org.allbinary.graphics.opengles', class).

jmethod('JcColorAttributePointerOpenGLProcessor', s, jclinit, [],
    [nop,
        do(scall('JcObjectThreedOpenGLProcessor', jclinit, [])),
        set(sf('JcColorAttributePointerOpenGLProcessor', 'instance'), new('JcColorAttributePointerOpenGLProcessor', []))]).

    
jmethod('JcColorAttributePointerOpenGLProcessor', s, jm_getInstance, [],
    [nop,
        ret(sf('JcColorAttributePointerOpenGLProcessor', 'instance'))]).

    
jmethod('JcColorAttributePointerOpenGLProcessor', s, jnew, [],
    [ret(alloc('JcColorAttributePointerOpenGLProcessor', jinit_JcColorAttributePointerOpenGLProcessor, [], false))]).

jmethod('JcColorAttributePointerOpenGLProcessor', i, jinit_JcColorAttributePointerOpenGLProcessor, [],
    [nop,
        do(nv(this, 'JcObjectThreedOpenGLProcessor', jinit_JcObjectThreedOpenGLProcessor, []))]).

    
jmethod('JcColorAttributePointerOpenGLProcessor', i, jm_process, [l_gl, l_anyType],
    [nop,
        throw(new('JcRuntimeException', []))]).

