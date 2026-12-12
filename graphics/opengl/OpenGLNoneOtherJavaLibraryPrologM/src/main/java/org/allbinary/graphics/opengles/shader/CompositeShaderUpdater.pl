% Generated Code Do Not Modify

jclass('JcCompositeShaderUpdater', 'JcShaderUpdater', [], [f_commonSeps = null], ['instanceC' = null], 'org.allbinary.graphics.opengles.shader', class).

jmethod('JcCompositeShaderUpdater', s, jclinit, [],
    [nop,
        do(scall('JcShaderUpdater', jclinit, [])),
        set(sf('JcCompositeShaderUpdater', 'instanceC'), new('JcCompositeShaderUpdater', [send(scall('JcStringUtil', jm_getInstance, []), jm_getArrayInstance, []), send(scall('JcStringUtil', jm_getInstance, []), jm_getArrayInstance, []), send(scall('JcStringUtil', jm_getInstance, []), jm_getArrayInstance, []), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_INT_ARRAY)]))]).

    
jmethod('JcCompositeShaderUpdater', s, jm_getInstance, [],
    [nop,
        ret(sf('JcCompositeShaderUpdater', 'instanceC'))]).

    
jmethod('JcCompositeShaderUpdater', s, jnew, [l_uniformBlockArray, l_uniformArray, l_attributeArray, l_attributeHandleArray],
    [ret(alloc('JcCompositeShaderUpdater', jinit_JcCompositeShaderUpdater, [l_uniformBlockArray, l_uniformArray, l_attributeArray, l_attributeHandleArray], false))]).

jmethod('JcCompositeShaderUpdater', i, jinit_JcCompositeShaderUpdater, [l_uniformBlockArray, l_uniformArray, l_attributeArray, l_attributeHandleArray],
    [nop,
        do(nv(this, 'JcShaderUpdater', jinit_JcShaderUpdater, [])),
        set(fld(this, f_commonSeps), scall('JcCommonSeps', jm_getInstance, []))]).

    
jmethod('JcCompositeShaderUpdater', i, jm_onSurfaceCreated, [l_gl, l_eglConfig, l_programHandle],
    [nop]).

    
jmethod('JcCompositeShaderUpdater', i, jm_onSurfaceDestroyed, [l_gl],
    [nop]).

