% Generated Code Do Not Modify

jclass('JcStaticPagesRequestHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcStaticPagesRequestHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcStaticPagesRequestHelperFactory', 'CLASSNAME'), "admin.taghelpers.StaticPagesRequestHelper"),
        set(sf('JcStaticPagesRequestHelperFactory', 'FACTORYNAME'), "StaticPagesRequestHelperFactory")]).

    
jmethod('JcStaticPagesRequestHelperFactory', s, jnew, [],
    [ret(alloc('JcStaticPagesRequestHelperFactory', jinit_JcStaticPagesRequestHelperFactory, [], false))]).

jmethod('JcStaticPagesRequestHelperFactory', i, jinit_JcStaticPagesRequestHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcStaticPagesRequestHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcStaticPagesRequestHelperFactory', 'FACTORYNAME'), sf('JcStaticPagesRequestHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

