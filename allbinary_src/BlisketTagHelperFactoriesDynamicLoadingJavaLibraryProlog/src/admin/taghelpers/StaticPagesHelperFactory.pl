% Generated Code Do Not Modify

jclass('JcStaticPagesHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcStaticPagesHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcStaticPagesHelperFactory', 'CLASSNAME'), "admin.taghelpers.StaticPagesHelper"),
        set(sf('JcStaticPagesHelperFactory', 'FACTORYNAME'), "StaticPagesHelperFactory")]).

    
jmethod('JcStaticPagesHelperFactory', s, jnew, [],
    [ret(alloc('JcStaticPagesHelperFactory', jinit_JcStaticPagesHelperFactory, [], false))]).

jmethod('JcStaticPagesHelperFactory', i, jinit_JcStaticPagesHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcStaticPagesHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcStaticPagesHelperFactory', 'FACTORYNAME'), sf('JcStaticPagesHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

