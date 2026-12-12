% Generated Code Do Not Modify

jclass('JcShaderComposite', 'JObject', [], [f_disableProgramShaderOpenGLProcessor = null, f_requiresOpenGLVersion = null, f_shaderArray = null, f_shaderInitializer = null, f_compositeShaderUpdater = null, f_modelViewProjection = null, f_colorOpenGLProcessor = null, f_vertexOpenGLProcessor = null, f_useProgramShaderOpenGLProcessor = null, f_shaderMatrixOpenGLProcessor = null, f_colorEnableVertexAttribArrayOpenGLProcessor = null, f_normalEnableVertexAttribArrayOpenGLProcessor = null, f_vertexEnableVertexAttribArrayOpenGLProcessor = null, f_textureEnableVertexAttribArrayOpenGLProcessor = null, f_colorDisableVertexAttribArrayOpenGLProcessor = null, f_normalDisableVertexAttribArrayOpenGLProcessor = null, f_vertexDisableVertexAttribArrayOpenGLProcessor = null, f_textureDisableVertexAttribArrayOpenGLProcessor = null, f_uniformLightPositionOpenGLProcessor = null, f_uniformLightColorOpenGLProcessor = null, f_uniformCameraPositionOpenGLProcessor = null, f_uniformTextureUnitOpenGLProcessor = null, f_programHandle = 0], [], 'org.allbinary.graphics.opengles.shader', class).

jmethod('JcShaderComposite', s, jclinit, [],
    [nop]).

    
jmethod('JcShaderComposite', s, jnew, [l_requiresOpenGLVersion, l_shaderArray, l_compositeShaderUpdater, l_shaderInitializer, l_modelViewProjection, l_colorOpenGLProcessor, l_vertexOpenGLProcessor, l_disableProgramShaderOpenGLProcessor],
    [ret(alloc('JcShaderComposite', jinit_JcShaderComposite, [l_requiresOpenGLVersion, l_shaderArray, l_compositeShaderUpdater, l_shaderInitializer, l_modelViewProjection, l_colorOpenGLProcessor, l_vertexOpenGLProcessor, l_disableProgramShaderOpenGLProcessor], false))]).

jmethod('JcShaderComposite', i, jinit_JcShaderComposite, [l_requiresOpenGLVersion, l_shaderArray, l_compositeShaderUpdater, l_shaderInitializer, l_modelViewProjection, l_colorOpenGLProcessor, l_vertexOpenGLProcessor, l_disableProgramShaderOpenGLProcessor],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_useProgramShaderOpenGLProcessor), scall('JcNullOpenGLProcessorFactory', jm_getInstance, [])),
        set(fld(this, f_shaderMatrixOpenGLProcessor), scall('JcNullOpenGLProcessorFactory', jm_getInstance, [])),
        set(fld(this, f_colorEnableVertexAttribArrayOpenGLProcessor), scall('JcNullOpenGLProcessorFactory', jm_getInstance, [])),
        set(fld(this, f_normalEnableVertexAttribArrayOpenGLProcessor), scall('JcNullOpenGLProcessorFactory', jm_getInstance, [])),
        set(fld(this, f_vertexEnableVertexAttribArrayOpenGLProcessor), scall('JcNullOpenGLProcessorFactory', jm_getInstance, [])),
        set(fld(this, f_textureEnableVertexAttribArrayOpenGLProcessor), scall('JcNullOpenGLProcessorFactory', jm_getInstance, [])),
        set(fld(this, f_colorDisableVertexAttribArrayOpenGLProcessor), scall('JcNullOpenGLProcessorFactory', jm_getInstance, [])),
        set(fld(this, f_normalDisableVertexAttribArrayOpenGLProcessor), scall('JcNullOpenGLProcessorFactory', jm_getInstance, [])),
        set(fld(this, f_vertexDisableVertexAttribArrayOpenGLProcessor), scall('JcNullOpenGLProcessorFactory', jm_getInstance, [])),
        set(fld(this, f_textureDisableVertexAttribArrayOpenGLProcessor), scall('JcNullOpenGLProcessorFactory', jm_getInstance, [])),
        set(fld(this, f_uniformLightPositionOpenGLProcessor), scall('JcNullOpenGLTextureProcessor', jm_getInstance, [])),
        set(fld(this, f_uniformLightColorOpenGLProcessor), scall('JcNullOpenGLTextureProcessor', jm_getInstance, [])),
        set(fld(this, f_uniformCameraPositionOpenGLProcessor), scall('JcNullOpenGLTextureProcessor', jm_getInstance, [])),
        set(fld(this, f_uniformTextureUnitOpenGLProcessor), scall('JcNullOpenGLTextureProcessor', jm_getInstance, [])),
        set(fld(this, f_requiresOpenGLVersion), l_requiresOpenGLVersion),
        set(fld(this, f_shaderArray), l_shaderArray),
        set(fld(this, f_shaderInitializer), l_shaderInitializer),
        set(fld(this, f_compositeShaderUpdater), l_compositeShaderUpdater),
        set(fld(this, f_modelViewProjection), l_modelViewProjection),
        set(fld(this, f_colorOpenGLProcessor), l_colorOpenGLProcessor),
        set(fld(this, f_vertexOpenGLProcessor), l_vertexOpenGLProcessor),
        set(fld(this, f_disableProgramShaderOpenGLProcessor), l_disableProgramShaderOpenGLProcessor)]).

    
jmethod('JcShaderComposite', i, jm_init, [l_gl],
    [nop,
        set(fld(this, f_programHandle), send(fld(this, f_shaderInitializer), jm_init, [l_gl, fld(this, f_shaderArray), send(scall('JcStringUtil', jm_getInstance, []), jm_getArrayInstance, [])]))]).

