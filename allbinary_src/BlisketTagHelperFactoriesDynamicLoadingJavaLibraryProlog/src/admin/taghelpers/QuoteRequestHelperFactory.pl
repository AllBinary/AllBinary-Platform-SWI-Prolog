% Generated Code Do Not Modify

jclass('JcQuoteRequestHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcQuoteRequestHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcQuoteRequestHelperFactory', 'CLASSNAME'), "admin.taghelpers.QuoteRequestHelper"),
        set(sf('JcQuoteRequestHelperFactory', 'FACTORYNAME'), "QuodeRequestHelperFactory")]).

    
jmethod('JcQuoteRequestHelperFactory', s, jnew, [],
    [ret(alloc('JcQuoteRequestHelperFactory', jinit_JcQuoteRequestHelperFactory, [], false))]).

jmethod('JcQuoteRequestHelperFactory', i, jinit_JcQuoteRequestHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcQuoteRequestHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcQuoteRequestHelperFactory', 'FACTORYNAME'), sf('JcQuoteRequestHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

