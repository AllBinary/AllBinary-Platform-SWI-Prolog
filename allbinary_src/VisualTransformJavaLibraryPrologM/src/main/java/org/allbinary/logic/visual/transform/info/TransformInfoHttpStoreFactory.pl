% Generated Code Do Not Modify

jclass('JcTransformInfoHttpStoreFactory', 'JObject', ['JcTransformInfoFactoryInterface'], [], ['instance' = null], 'org.allbinary.logic.visual.transform.info', class).

jmethod('JcTransformInfoHttpStoreFactory', s, jclinit, [],
    [nop,
        set(sf('JcTransformInfoHttpStoreFactory', 'instance'), new('JcTransformInfoHttpStoreFactory', []))]).

    
jmethod('JcTransformInfoHttpStoreFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTransformInfoHttpStoreFactory', 'instance'))]).

    
jmethod('JcTransformInfoHttpStoreFactory', s, jnew, [],
    [ret(alloc('JcTransformInfoHttpStoreFactory', jinit_JcTransformInfoHttpStoreFactory, [], false))]).

jmethod('JcTransformInfoHttpStoreFactory', i, jinit_JcTransformInfoHttpStoreFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcTransformInfoHttpStoreFactory', i, jm_getInstance, [l_databaseHashMap, l_propertiesHashMap, l_pageContext],
    [nop,
        ret(new('JcTransformInfoHttpStore', [l_databaseHashMap, l_propertiesHashMap, l_pageContext]))]).

