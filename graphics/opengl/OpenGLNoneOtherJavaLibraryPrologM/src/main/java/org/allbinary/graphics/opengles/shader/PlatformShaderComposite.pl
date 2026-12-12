% Generated Code Do Not Modify

jclass('JcPlatformShaderComposite', 'JcShaderComposite', [], [], [], 'org.allbinary.graphics.opengles.shader', class).

jmethod('JcPlatformShaderComposite', s, jclinit, [],
    [nop,
        do(scall('JcShaderComposite', jclinit, []))]).

    
jmethod('JcPlatformShaderComposite', s, jnew, [l_requiresOpenGLVersion, l_shaderArray, l_compositeShaderUpdater, l_shaderInitializer, l_modelViewProjection, l_colorOpenGLProcessor, l_vertexOpenGLProcessor],
    [ret(alloc('JcPlatformShaderComposite', jinit_JcPlatformShaderComposite, [l_requiresOpenGLVersion, l_shaderArray, l_compositeShaderUpdater, l_shaderInitializer, l_modelViewProjection, l_colorOpenGLProcessor, l_vertexOpenGLProcessor], false))]).

jmethod('JcPlatformShaderComposite', i, jinit_JcPlatformShaderComposite, [l_requiresOpenGLVersion, l_shaderArray, l_compositeShaderUpdater, l_shaderInitializer, l_modelViewProjection, l_colorOpenGLProcessor, l_vertexOpenGLProcessor],
    [nop,
        do(nv(this, 'JcShaderComposite', jinit_JcShaderComposite, [l_requiresOpenGLVersion, l_shaderArray, l_compositeShaderUpdater, l_shaderInitializer, l_modelViewProjection, l_colorOpenGLProcessor, l_vertexOpenGLProcessor, scall('JcNullOpenGLProcessorFactory', jm_getInstance, [])]))]).

