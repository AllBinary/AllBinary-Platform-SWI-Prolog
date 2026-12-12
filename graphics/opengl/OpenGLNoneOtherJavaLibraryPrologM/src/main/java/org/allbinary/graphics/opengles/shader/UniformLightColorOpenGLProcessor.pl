% Generated Code Do Not Modify

jclass('JcUniformLightColorOpenGLProcessor', 'JcOpenGLObject3dProcessor', [], [], [], 'org.allbinary.graphics.opengles.shader', class).

jmethod('JcUniformLightColorOpenGLProcessor', s, jclinit, [],
    [nop,
        do(scall('JcOpenGLObject3dProcessor', jclinit, []))]).

    
jmethod('JcUniformLightColorOpenGLProcessor', s, jnew, [l_shaderComposite, l_handleIndex],
    [ret(alloc('JcUniformLightColorOpenGLProcessor', jinit_JcUniformLightColorOpenGLProcessor, [l_shaderComposite, l_handleIndex], false))]).

jmethod('JcUniformLightColorOpenGLProcessor', i, jinit_JcUniformLightColorOpenGLProcessor, [l_shaderComposite, l_handleIndex],
    [nop,
        do(nv(this, 'JcOpenGLObject3dProcessor', jinit_JcOpenGLObject3dProcessor, []))]).

    
jmethod('JcUniformLightColorOpenGLProcessor', i, jm_process, [l_gl, l_unused],
    [nop]).

