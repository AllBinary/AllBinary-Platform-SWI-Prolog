% Generated Code Do Not Modify

jclass('JcVertexAttributePointerVBOOpenGLProcessor', 'JcObjectThreedOpenGLProcessor', [], [], ['instance' = null], 'org.allbinary.graphics.opengles.vbo', class).

jmethod('JcVertexAttributePointerVBOOpenGLProcessor', s, jclinit, [],
    [nop,
        do(scall('JcObjectThreedOpenGLProcessor', jclinit, [])),
        set(sf('JcVertexAttributePointerVBOOpenGLProcessor', 'instance'), new('JcVertexAttributePointerVBOOpenGLProcessor', []))]).

    
jmethod('JcVertexAttributePointerVBOOpenGLProcessor', s, jm_getInstance, [],
    [nop,
        ret(sf('JcVertexAttributePointerVBOOpenGLProcessor', 'instance'))]).

    
jmethod('JcVertexAttributePointerVBOOpenGLProcessor', s, jnew, [],
    [ret(alloc('JcVertexAttributePointerVBOOpenGLProcessor', jinit_JcVertexAttributePointerVBOOpenGLProcessor, [], false))]).

jmethod('JcVertexAttributePointerVBOOpenGLProcessor', i, jinit_JcVertexAttributePointerVBOOpenGLProcessor, [],
    [nop,
        do(nv(this, 'JcObjectThreedOpenGLProcessor', jinit_JcObjectThreedOpenGLProcessor, []))]).

    
jmethod('JcVertexAttributePointerVBOOpenGLProcessor', i, jm_process, [l_gl, l_anyType],
    [nop,
        throw(new('JcRuntimeException', []))]).

