% Generated Code Do Not Modify

jclass('JcSimpleCompositeShaderUpdater', 'JcCompositeShaderUpdater', [], [], [], 'org.allbinary.graphics.opengles.shader', class).

jmethod('JcSimpleCompositeShaderUpdater', s, jclinit, [],
    [nop,
        do(scall('JcCompositeShaderUpdater', jclinit, []))]).

    
jmethod('JcSimpleCompositeShaderUpdater', s, jnew, [l_uniformBlockArray, l_uniformArray, l_attributeArray, l_attributeHandleArray],
    [ret(alloc('JcSimpleCompositeShaderUpdater', jinit_JcSimpleCompositeShaderUpdater, [l_uniformBlockArray, l_uniformArray, l_attributeArray, l_attributeHandleArray], false))]).

jmethod('JcSimpleCompositeShaderUpdater', i, jinit_JcSimpleCompositeShaderUpdater, [l_uniformBlockArray, l_uniformArray, l_attributeArray, l_attributeHandleArray],
    [nop,
        do(nv(this, 'JcCompositeShaderUpdater', jinit_JcCompositeShaderUpdater, [l_uniformBlockArray, l_uniformArray, l_attributeArray, l_attributeHandleArray]))]).

