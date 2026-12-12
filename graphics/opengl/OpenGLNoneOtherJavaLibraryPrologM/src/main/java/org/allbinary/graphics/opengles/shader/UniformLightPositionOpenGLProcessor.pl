% Generated Code Do Not Modify

jclass('JcUniformLightPositionOpenGLProcessor', 'JcOpenGLObject3dProcessor', [], [], [], 'org.allbinary.graphics.opengles.shader', class).

jmethod('JcUniformLightPositionOpenGLProcessor', s, jclinit, [],
    [nop,
        do(scall('JcOpenGLObject3dProcessor', jclinit, []))]).

    
jmethod('JcUniformLightPositionOpenGLProcessor', s, jnew, [l_shaderComposite, l_handleIndex],
    [ret(alloc('JcUniformLightPositionOpenGLProcessor', jinit_JcUniformLightPositionOpenGLProcessor, [l_shaderComposite, l_handleIndex], false))]).

jmethod('JcUniformLightPositionOpenGLProcessor', i, jinit_JcUniformLightPositionOpenGLProcessor, [l_shaderComposite, l_handleIndex],
    [nop,
        do(nv(this, 'JcOpenGLObject3dProcessor', jinit_JcOpenGLObject3dProcessor, []))]).

    
jmethod('JcUniformLightPositionOpenGLProcessor', i, jm_process, [l_gl, l_unused],
    [nop]).

