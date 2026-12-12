% Generated Code Do Not Modify

jclass('JcDownloadItemsRequestHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcDownloadItemsRequestHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcDownloadItemsRequestHelperFactory', 'CLASSNAME'), "admin.taghelpers.DownloadItemsRequestHelper"),
        set(sf('JcDownloadItemsRequestHelperFactory', 'FACTORYNAME'), "DownloadItemsRequestHelperFactory")]).

    
jmethod('JcDownloadItemsRequestHelperFactory', s, jnew, [],
    [ret(alloc('JcDownloadItemsRequestHelperFactory', jinit_JcDownloadItemsRequestHelperFactory, [], false))]).

jmethod('JcDownloadItemsRequestHelperFactory', i, jinit_JcDownloadItemsRequestHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcDownloadItemsRequestHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcDownloadItemsRequestHelperFactory', 'FACTORYNAME'), sf('JcDownloadItemsRequestHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

