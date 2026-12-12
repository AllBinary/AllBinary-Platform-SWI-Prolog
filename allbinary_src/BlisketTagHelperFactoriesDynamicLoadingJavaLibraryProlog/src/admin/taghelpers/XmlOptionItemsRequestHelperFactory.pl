% Generated Code Do Not Modify

jclass('JcXmlOptionItemsRequestHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcXmlOptionItemsRequestHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcXmlOptionItemsRequestHelperFactory', 'CLASSNAME'), "admin.taghelpers.XmlOptionItemsRequestHelper"),
        set(sf('JcXmlOptionItemsRequestHelperFactory', 'FACTORYNAME'), "XmlOptionHelperFactory")]).

    
jmethod('JcXmlOptionItemsRequestHelperFactory', s, jnew, [],
    [ret(alloc('JcXmlOptionItemsRequestHelperFactory', jinit_JcXmlOptionItemsRequestHelperFactory, [], false))]).

jmethod('JcXmlOptionItemsRequestHelperFactory', i, jinit_JcXmlOptionItemsRequestHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcXmlOptionItemsRequestHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcXmlOptionItemsRequestHelperFactory', 'FACTORYNAME'), sf('JcXmlOptionItemsRequestHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

