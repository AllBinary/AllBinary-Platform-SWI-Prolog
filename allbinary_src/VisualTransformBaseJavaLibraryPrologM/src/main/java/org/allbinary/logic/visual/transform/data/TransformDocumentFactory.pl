% Generated Code Do Not Modify

jclass('JcTransformDocumentFactory', 'JObject', [], [], [], 'org.allbinary.logic.visual.transform.data', class).

jmethod('JcTransformDocumentFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcTransformDocumentFactory', s, jnew, [],
    [ret(alloc('JcTransformDocumentFactory', jinit_JcTransformDocumentFactory, [], false))]).

jmethod('JcTransformDocumentFactory', i, jinit_JcTransformDocumentFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcTransformDocumentFactory', s, jm_getInstance, [],
    [nop,
        ret(new('JcTransformDocument', []))]).

