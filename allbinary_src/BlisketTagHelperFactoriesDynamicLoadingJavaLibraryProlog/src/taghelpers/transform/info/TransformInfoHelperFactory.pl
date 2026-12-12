% Generated Code Do Not Modify

jclass('JcTransformInfoHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'taghelpers.transform.info', class).

jmethod('JcTransformInfoHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcTransformInfoHelperFactory', 'CLASSNAME'), "taghelpers.transform.info.TransformInfoHelper"),
        set(sf('JcTransformInfoHelperFactory', 'FACTORYNAME'), "TransformInfoHelperFactory")]).

    
jmethod('JcTransformInfoHelperFactory', s, jnew, [],
    [ret(alloc('JcTransformInfoHelperFactory', jinit_JcTransformInfoHelperFactory, [], false))]).

jmethod('JcTransformInfoHelperFactory', i, jinit_JcTransformInfoHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcTransformInfoHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcTransformInfoHelperFactory', 'FACTORYNAME'), sf('JcTransformInfoHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

