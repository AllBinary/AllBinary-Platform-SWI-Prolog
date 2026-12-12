% Generated Code Do Not Modify

jclass('JcCategoryRequestHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcCategoryRequestHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcCategoryRequestHelperFactory', 'CLASSNAME'), "admin.taghelpers.CategoryRequestHelper"),
        set(sf('JcCategoryRequestHelperFactory', 'FACTORYNAME'), "CategoryRequestHelperFactory")]).

    
jmethod('JcCategoryRequestHelperFactory', s, jnew, [],
    [ret(alloc('JcCategoryRequestHelperFactory', jinit_JcCategoryRequestHelperFactory, [], false))]).

jmethod('JcCategoryRequestHelperFactory', i, jinit_JcCategoryRequestHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcCategoryRequestHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcCategoryRequestHelperFactory', 'FACTORYNAME'), sf('JcCategoryRequestHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

