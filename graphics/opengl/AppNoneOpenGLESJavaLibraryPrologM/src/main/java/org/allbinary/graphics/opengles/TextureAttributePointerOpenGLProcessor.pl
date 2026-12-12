% Generated Code Do Not Modify

jclass('JcTextureAttributePointerOpenGLProcessor', 'JcObjectThreedOpenGLProcessor', [], [], ['instance' = null], 'org.allbinary.graphics.opengles', class).

jmethod('JcTextureAttributePointerOpenGLProcessor', s, jclinit, [],
    [nop,
        do(scall('JcObjectThreedOpenGLProcessor', jclinit, [])),
        set(sf('JcTextureAttributePointerOpenGLProcessor', 'instance'), new('JcTextureAttributePointerOpenGLProcessor', []))]).

    
jmethod('JcTextureAttributePointerOpenGLProcessor', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTextureAttributePointerOpenGLProcessor', 'instance'))]).

    
jmethod('JcTextureAttributePointerOpenGLProcessor', s, jnew, [],
    [ret(alloc('JcTextureAttributePointerOpenGLProcessor', jinit_JcTextureAttributePointerOpenGLProcessor, [], false))]).

jmethod('JcTextureAttributePointerOpenGLProcessor', i, jinit_JcTextureAttributePointerOpenGLProcessor, [],
    [nop,
        do(nv(this, 'JcObjectThreedOpenGLProcessor', jinit_JcObjectThreedOpenGLProcessor, []))]).

    
jmethod('JcTextureAttributePointerOpenGLProcessor', i, jm_process, [l_gl, l_anyType],
    [nop,
        throw(new('JcRuntimeException', []))]).

