% Generated Code Do Not Modify

jclass('JcBasicTransformerInterface', 'JObject', ['JcCompositeTransformInfoInterface'], [], [], 'org.allbinary.logic.visual.transform', interface).

jmethod('JcBasicTransformerInterface', s, jclinit, [],
    [nop]).

    
jmethod('JcBasicTransformerInterface', i, jm_setInputStream, [l_inputStream],
    [abstract('JcBasicTransformerInterface.setInputStream')]).

    
jmethod('JcBasicTransformerInterface', i, jm_setURIResolver, [l_uriResolver],
    [abstract('JcBasicTransformerInterface.setURIResolver')]).

    
jmethod('JcBasicTransformerInterface', i, jm_getStreamSource, [],
    [abstract('JcBasicTransformerInterface.getStreamSource')]).

    
jmethod('JcBasicTransformerInterface', i, jm_getInputStream, [],
    [abstract('JcBasicTransformerInterface.getInputStream')]).

    
jmethod('JcBasicTransformerInterface', i, jm_getURIResolver, [],
    [abstract('JcBasicTransformerInterface.getURIResolver')]).

    
jmethod('JcBasicTransformerInterface', i, jm_translate, [l_xmlDocumentStr],
    [abstract('JcBasicTransformerInterface.translate')]).

