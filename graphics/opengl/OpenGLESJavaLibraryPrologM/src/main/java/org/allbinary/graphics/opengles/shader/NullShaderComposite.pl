% Generated Code Do Not Modify

jclass('JcNullShaderComposite', 'JcShaderComposite', [], [], ['instance' = null], 'org.allbinary.graphics.opengles.shader', class).

jmethod('JcNullShaderComposite', s, jclinit, [],
    [nop,
        do(scall('JcShaderComposite', jclinit, [])),
        set(sf('JcNullShaderComposite', 'instance'), anon(1, 'JcAnon_org_allbinary_graphics_opengles_shader_NullShaderComposite_1', 'JcNullShaderComposite', [fld(scall('JcOpenGLCapabilities', jm_getInstance, []), f_VERSION_2_0), arr([new('JcShader', []), new('JcShader', [])]), scall('JcCompositeShaderUpdater', jm_getInstance, []), scall('JcShaderInitializer', jm_getInstance, []), scall('JcModelViewProjection', jm_getInstance, []), scall('JcNullOpenGLProcessorFactory', jm_getInstance, []), scall('JcNullOpenGLProcessorFactory', jm_getInstance, []), scall('JcNullOpenGLProcessorFactory', jm_getInstance, [])], [m(jm_init, [l_gl], [nop])], []))]).

    
jmethod('JcNullShaderComposite', s, jm_getInstance, [],
    [nop,
        ret(sf('JcNullShaderComposite', 'instance'))]).

    
jmethod('JcNullShaderComposite', s, jnew, [l_requiresOpenGLVersion, l_shaderArray, l_compositeShaderUpdater, l_shaderInitializer, l_modelViewProjection, l_colorOpenGLProcessor, l_vertexOpenGLProcessor, l_disableProgramShaderOpenGLProcessor],
    [ret(alloc('JcNullShaderComposite', jinit_JcNullShaderComposite, [l_requiresOpenGLVersion, l_shaderArray, l_compositeShaderUpdater, l_shaderInitializer, l_modelViewProjection, l_colorOpenGLProcessor, l_vertexOpenGLProcessor, l_disableProgramShaderOpenGLProcessor], false))]).

jmethod('JcNullShaderComposite', i, jinit_JcNullShaderComposite, [l_requiresOpenGLVersion, l_shaderArray, l_compositeShaderUpdater, l_shaderInitializer, l_modelViewProjection, l_colorOpenGLProcessor, l_vertexOpenGLProcessor, l_disableProgramShaderOpenGLProcessor],
    [nop,
        do(nv(this, 'JcShaderComposite', jinit_JcShaderComposite, [l_requiresOpenGLVersion, l_shaderArray, l_compositeShaderUpdater, l_shaderInitializer, l_modelViewProjection, l_colorOpenGLProcessor, l_vertexOpenGLProcessor, l_disableProgramShaderOpenGLProcessor])),
        set(fld(this, f_useProgramShaderOpenGLProcessor), scall('JcNullOpenGLProcessorFactory', jm_getInstance, []))]).

jclass('JcAnon_org_allbinary_graphics_opengles_shader_NullShaderComposite_1', 'JcNullShaderComposite', [], [jcap = []], [], 'org.allbinary.graphics.opengles.shader', anonymous).

