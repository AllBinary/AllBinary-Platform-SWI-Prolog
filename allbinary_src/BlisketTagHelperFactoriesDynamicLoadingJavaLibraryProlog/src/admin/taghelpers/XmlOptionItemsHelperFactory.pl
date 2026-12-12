% Generated Code Do Not Modify

jclass('JcXmlOptionItemsHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcXmlOptionItemsHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcXmlOptionItemsHelperFactory', 'CLASSNAME'), "admin.taghelpers.XmlOptionItemsHelper"),
        set(sf('JcXmlOptionItemsHelperFactory', 'FACTORYNAME'), "XmlOptionHelperFactory")]).

    
jmethod('JcXmlOptionItemsHelperFactory', s, jnew, [],
    [ret(alloc('JcXmlOptionItemsHelperFactory', jinit_JcXmlOptionItemsHelperFactory, [], false))]).

jmethod('JcXmlOptionItemsHelperFactory', i, jinit_JcXmlOptionItemsHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcXmlOptionItemsHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcXmlOptionItemsHelperFactory', 'FACTORYNAME'), sf('JcXmlOptionItemsHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

