% Generated Code Do Not Modify

jclass('JcTransformInfoRequestHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'taghelpers.transform.info', class).

jmethod('JcTransformInfoRequestHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcTransformInfoRequestHelperFactory', 'CLASSNAME'), "taghelpers.transform.info.TransformInfoRequestHelper"),
        set(sf('JcTransformInfoRequestHelperFactory', 'FACTORYNAME'), "TransformInfoRequestHelperFactory")]).

    
jmethod('JcTransformInfoRequestHelperFactory', s, jnew, [],
    [ret(alloc('JcTransformInfoRequestHelperFactory', jinit_JcTransformInfoRequestHelperFactory, [], false))]).

jmethod('JcTransformInfoRequestHelperFactory', i, jinit_JcTransformInfoRequestHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcTransformInfoRequestHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcTransformInfoRequestHelperFactory', 'FACTORYNAME'), sf('JcTransformInfoRequestHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

