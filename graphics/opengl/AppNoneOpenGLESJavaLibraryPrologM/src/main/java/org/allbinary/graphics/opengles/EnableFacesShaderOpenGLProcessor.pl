% Generated Code Do Not Modify

jclass('JcEnableFacesShaderOpenGLProcessor', 'JcObjectThreedOpenGLProcessor', [], [], ['instance' = null], 'org.allbinary.graphics.opengles', class).

jmethod('JcEnableFacesShaderOpenGLProcessor', s, jclinit, [],
    [nop,
        do(scall('JcObjectThreedOpenGLProcessor', jclinit, [])),
        set(sf('JcEnableFacesShaderOpenGLProcessor', 'instance'), new('JcEnableFacesShaderOpenGLProcessor', []))]).

    
jmethod('JcEnableFacesShaderOpenGLProcessor', s, jm_getInstance, [],
    [nop,
        ret(sf('JcEnableFacesShaderOpenGLProcessor', 'instance'))]).

    
jmethod('JcEnableFacesShaderOpenGLProcessor', s, jnew, [],
    [ret(alloc('JcEnableFacesShaderOpenGLProcessor', jinit_JcEnableFacesShaderOpenGLProcessor, [], false))]).

jmethod('JcEnableFacesShaderOpenGLProcessor', i, jinit_JcEnableFacesShaderOpenGLProcessor, [],
    [nop,
        do(nv(this, 'JcObjectThreedOpenGLProcessor', jinit_JcObjectThreedOpenGLProcessor, []))]).

    
jmethod('JcEnableFacesShaderOpenGLProcessor', i, jm_process, [l_gl, l_anyType],
    [nop]).

