% Generated Code Do Not Modify

jclass('JcTextureAttributePointerVBOOpenGLProcessor', 'JcObjectThreedOpenGLProcessor', [], [], ['instance' = null], 'org.allbinary.graphics.opengles.vbo', class).

jmethod('JcTextureAttributePointerVBOOpenGLProcessor', s, jclinit, [],
    [nop,
        do(scall('JcObjectThreedOpenGLProcessor', jclinit, [])),
        set(sf('JcTextureAttributePointerVBOOpenGLProcessor', 'instance'), new('JcTextureAttributePointerVBOOpenGLProcessor', []))]).

    
jmethod('JcTextureAttributePointerVBOOpenGLProcessor', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTextureAttributePointerVBOOpenGLProcessor', 'instance'))]).

    
jmethod('JcTextureAttributePointerVBOOpenGLProcessor', s, jnew, [],
    [ret(alloc('JcTextureAttributePointerVBOOpenGLProcessor', jinit_JcTextureAttributePointerVBOOpenGLProcessor, [], false))]).

jmethod('JcTextureAttributePointerVBOOpenGLProcessor', i, jinit_JcTextureAttributePointerVBOOpenGLProcessor, [],
    [nop,
        do(nv(this, 'JcObjectThreedOpenGLProcessor', jinit_JcObjectThreedOpenGLProcessor, []))]).

    
jmethod('JcTextureAttributePointerVBOOpenGLProcessor', i, jm_process, [l_gl, l_anyType],
    [nop,
        throw(new('JcRuntimeException', []))]).

