% Generated Code Do Not Modify

jclass('JcColorAttributePointerVBOOpenGLProcessor', 'JcObjectThreedOpenGLProcessor', [], [], ['instance' = null], 'org.allbinary.graphics.opengles.vbo', class).

jmethod('JcColorAttributePointerVBOOpenGLProcessor', s, jclinit, [],
    [nop,
        do(scall('JcObjectThreedOpenGLProcessor', jclinit, [])),
        set(sf('JcColorAttributePointerVBOOpenGLProcessor', 'instance'), new('JcColorAttributePointerVBOOpenGLProcessor', []))]).

    
jmethod('JcColorAttributePointerVBOOpenGLProcessor', s, jm_getInstance, [],
    [nop,
        ret(sf('JcColorAttributePointerVBOOpenGLProcessor', 'instance'))]).

    
jmethod('JcColorAttributePointerVBOOpenGLProcessor', s, jnew, [],
    [ret(alloc('JcColorAttributePointerVBOOpenGLProcessor', jinit_JcColorAttributePointerVBOOpenGLProcessor, [], false))]).

jmethod('JcColorAttributePointerVBOOpenGLProcessor', i, jinit_JcColorAttributePointerVBOOpenGLProcessor, [],
    [nop,
        do(nv(this, 'JcObjectThreedOpenGLProcessor', jinit_JcObjectThreedOpenGLProcessor, []))]).

    
jmethod('JcColorAttributePointerVBOOpenGLProcessor', i, jm_process, [l_gl, l_anyType],
    [nop,
        throw(new('JcRuntimeException', []))]).

