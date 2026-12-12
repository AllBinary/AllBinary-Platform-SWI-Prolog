% Generated Code Do Not Modify

jclass('JcVertexAttributePointerOpenGLProcessor', 'JcObjectThreedOpenGLProcessor', [], [], ['instance' = null], 'org.allbinary.graphics.opengles', class).

jmethod('JcVertexAttributePointerOpenGLProcessor', s, jclinit, [],
    [nop,
        do(scall('JcObjectThreedOpenGLProcessor', jclinit, [])),
        set(sf('JcVertexAttributePointerOpenGLProcessor', 'instance'), new('JcVertexAttributePointerOpenGLProcessor', []))]).

    
jmethod('JcVertexAttributePointerOpenGLProcessor', s, jm_getInstance, [],
    [nop,
        ret(sf('JcVertexAttributePointerOpenGLProcessor', 'instance'))]).

    
jmethod('JcVertexAttributePointerOpenGLProcessor', s, jnew, [],
    [ret(alloc('JcVertexAttributePointerOpenGLProcessor', jinit_JcVertexAttributePointerOpenGLProcessor, [], false))]).

jmethod('JcVertexAttributePointerOpenGLProcessor', i, jinit_JcVertexAttributePointerOpenGLProcessor, [],
    [nop,
        do(nv(this, 'JcObjectThreedOpenGLProcessor', jinit_JcObjectThreedOpenGLProcessor, []))]).

    
jmethod('JcVertexAttributePointerOpenGLProcessor', i, jm_process, [l_gl, l_anyType],
    [nop,
        throw(new('JcRuntimeException', []))]).

