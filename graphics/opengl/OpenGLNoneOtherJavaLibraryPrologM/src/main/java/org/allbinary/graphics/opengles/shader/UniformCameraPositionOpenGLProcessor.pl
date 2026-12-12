% Generated Code Do Not Modify

jclass('JcUniformCameraPositionOpenGLProcessor', 'JcOpenGLObject3dProcessor', [], [], [], 'org.allbinary.graphics.opengles.shader', class).

jmethod('JcUniformCameraPositionOpenGLProcessor', s, jclinit, [],
    [nop,
        do(scall('JcOpenGLObject3dProcessor', jclinit, []))]).

    
jmethod('JcUniformCameraPositionOpenGLProcessor', s, jnew, [l_shaderComposite, l_handleIndex],
    [ret(alloc('JcUniformCameraPositionOpenGLProcessor', jinit_JcUniformCameraPositionOpenGLProcessor, [l_shaderComposite, l_handleIndex], false))]).

jmethod('JcUniformCameraPositionOpenGLProcessor', i, jinit_JcUniformCameraPositionOpenGLProcessor, [l_shaderComposite, l_handleIndex],
    [nop,
        do(nv(this, 'JcOpenGLObject3dProcessor', jinit_JcOpenGLObject3dProcessor, []))]).

    
jmethod('JcUniformCameraPositionOpenGLProcessor', i, jm_process, [l_gl, l_anyType],
    [nop]).

