% Generated Code Do Not Modify

jclass('JcQuoteHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcQuoteHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcQuoteHelperFactory', 'CLASSNAME'), "admin.taghelpers.QuoteHelper"),
        set(sf('JcQuoteHelperFactory', 'FACTORYNAME'), "QuoteHelperFactory")]).

    
jmethod('JcQuoteHelperFactory', s, jnew, [],
    [ret(alloc('JcQuoteHelperFactory', jinit_JcQuoteHelperFactory, [], false))]).

jmethod('JcQuoteHelperFactory', i, jinit_JcQuoteHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcQuoteHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcQuoteHelperFactory', 'FACTORYNAME'), sf('JcQuoteHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

