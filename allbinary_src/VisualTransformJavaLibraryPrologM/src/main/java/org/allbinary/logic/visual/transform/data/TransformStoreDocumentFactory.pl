% Generated Code Do Not Modify

jclass('JcTransformStoreDocumentFactory', 'JObject', [], [], [], 'org.allbinary.logic.visual.transform.data', class).

jmethod('JcTransformStoreDocumentFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcTransformStoreDocumentFactory', s, jnew, [],
    [ret(alloc('JcTransformStoreDocumentFactory', jinit_JcTransformStoreDocumentFactory, [], false))]).

jmethod('JcTransformStoreDocumentFactory', i, jinit_JcTransformStoreDocumentFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcTransformStoreDocumentFactory', s, jm_getInstance, [l_pageContext, l_weblisketSession],
    [nop,
        ret(new('JcTransformStoreDocument', [l_pageContext, l_weblisketSession]))]).

    
jmethod('JcTransformStoreDocumentFactory', s, jm_getInstance, [l_searchRequest],
    [nop,
        ret(new('JcTransformStoreDocument', [l_searchRequest]))]).

