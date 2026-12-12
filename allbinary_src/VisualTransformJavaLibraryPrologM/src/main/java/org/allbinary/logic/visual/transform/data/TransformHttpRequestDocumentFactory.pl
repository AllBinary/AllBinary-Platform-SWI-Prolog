% Generated Code Do Not Modify

jclass('JcTransformHttpRequestDocumentFactory', 'JObject', [], [], [], 'org.allbinary.logic.visual.transform.data', class).

jmethod('JcTransformHttpRequestDocumentFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcTransformHttpRequestDocumentFactory', s, jnew, [],
    [ret(alloc('JcTransformHttpRequestDocumentFactory', jinit_JcTransformHttpRequestDocumentFactory, [], false))]).

jmethod('JcTransformHttpRequestDocumentFactory', i, jinit_JcTransformHttpRequestDocumentFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcTransformHttpRequestDocumentFactory', s, jm_getInstance, [l_pageContext, l_weblisketSession],
    [nop,
        ret(new('JcTransformHttpRequestDocument', [l_pageContext, l_weblisketSession]))]).

