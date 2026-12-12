% Generated Code Do Not Modify

jclass('JcLayerProcessorInterface', 'JObject', ['JcBasicLayerProcessorInterface'], [], [], 'org.allbinary.layer', interface).

jmethod('JcLayerProcessorInterface', s, jclinit, [],
    [nop]).

    
jmethod('JcLayerProcessorInterface', i, jm_getLayerManager, [],
    [abstract('JcLayerProcessorInterface.getLayerManager')]).

    
jmethod('JcLayerProcessorInterface', i, jm_processAt, [l_allBinaryLayerManager, l_layerInterface, l_index],
    [abstract('JcLayerProcessorInterface.processAt')]).

    
jmethod('JcLayerProcessorInterface', i, jm_isProcessorLayer, [l_layerInterface],
    [abstract('JcLayerProcessorInterface.isProcessorLayer')]).

