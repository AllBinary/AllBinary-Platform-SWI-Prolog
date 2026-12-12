% Generated Code Do Not Modify

jclass('JcDownloadItemsHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcDownloadItemsHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcDownloadItemsHelperFactory', 'CLASSNAME'), "admin.taghelpers.DownloadItemsHelper"),
        set(sf('JcDownloadItemsHelperFactory', 'FACTORYNAME'), "DownloadItemsHelperFactory")]).

    
jmethod('JcDownloadItemsHelperFactory', s, jnew, [],
    [ret(alloc('JcDownloadItemsHelperFactory', jinit_JcDownloadItemsHelperFactory, [], false))]).

jmethod('JcDownloadItemsHelperFactory', i, jinit_JcDownloadItemsHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcDownloadItemsHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcDownloadItemsHelperFactory', 'FACTORYNAME'), sf('JcDownloadItemsHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

