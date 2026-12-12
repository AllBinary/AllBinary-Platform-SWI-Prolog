% Generated Code Do Not Modify

jclass('JcAppRendererShaderUpdaterFactory', 'JcShaderUpdater', [], [f_NULL_SHADER_COMPOSITE_ARRAY = null, f_shaderCompositeArray = null, f_shaderOpenGLProcessorArray = null], ['instanceC' = null], 'org.allbinary.graphics.opengles.shader', class).

jmethod('JcAppRendererShaderUpdaterFactory', s, jclinit, [],
    [nop,
        do(scall('JcShaderUpdater', jclinit, [])),
        set(sf('JcAppRendererShaderUpdaterFactory', 'instanceC'), new('JcAppRendererShaderUpdaterFactory', []))]).

jmethod('JcAppRendererShaderUpdaterFactory', s, jnew, [],
    [ret(alloc('JcAppRendererShaderUpdaterFactory', jinit_JcAppRendererShaderUpdaterFactory, [], false))]).

jmethod('JcAppRendererShaderUpdaterFactory', i, jinit_JcAppRendererShaderUpdaterFactory, [],
    [do(nv(this, 'JcShaderUpdater', jinit_JcShaderUpdater, [])),
        set(fld(this, f_NULL_SHADER_COMPOSITE_ARRAY), newarr([0], null)),
        set(fld(this, f_shaderCompositeArray), fld(this, f_NULL_SHADER_COMPOSITE_ARRAY)),
        set(fld(this, f_shaderOpenGLProcessorArray), newarr([0], null))]).

    
jmethod('JcAppRendererShaderUpdaterFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAppRendererShaderUpdaterFactory', 'instanceC'))]).

    
jmethod('JcAppRendererShaderUpdaterFactory', i, jm_getTestShaders, [],
    [nop,
        ret(fld(this, f_shaderOpenGLProcessorArray))]).

    
jmethod('JcAppRendererShaderUpdaterFactory', i, jm_setShaderComposite, [l_object3d],
    [nop]).

