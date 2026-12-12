% Generated Code Do Not Modify

jclass('JcUniformTextureOpenGLProcessor', 'JcOpenGLObject3dProcessor', [], [], [], 'org.allbinary.graphics.opengles.shader', class).

jmethod('JcUniformTextureOpenGLProcessor', s, jclinit, [],
    [nop,
        do(scall('JcOpenGLObject3dProcessor', jclinit, []))]).

    
jmethod('JcUniformTextureOpenGLProcessor', s, jnew, [l_shaderComposite, l_handleIndex],
    [ret(alloc('JcUniformTextureOpenGLProcessor', jinit_JcUniformTextureOpenGLProcessor, [l_shaderComposite, l_handleIndex], false))]).

jmethod('JcUniformTextureOpenGLProcessor', i, jinit_JcUniformTextureOpenGLProcessor, [l_shaderComposite, l_handleIndex],
    [nop,
        do(nv(this, 'JcOpenGLObject3dProcessor', jinit_JcOpenGLObject3dProcessor, []))]).

    
jmethod('JcUniformTextureOpenGLProcessor', i, jm_process, [l_gl, l_unused, l_index],
    [nop]).

