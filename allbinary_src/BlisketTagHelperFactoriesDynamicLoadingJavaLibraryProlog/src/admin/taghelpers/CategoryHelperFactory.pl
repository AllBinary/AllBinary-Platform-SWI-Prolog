% Generated Code Do Not Modify

jclass('JcCategoryHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcCategoryHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcCategoryHelperFactory', 'CLASSNAME'), "admin.taghelpers.CategoryHelper"),
        set(sf('JcCategoryHelperFactory', 'FACTORYNAME'), "CategoryHelperFactory")]).

    
jmethod('JcCategoryHelperFactory', s, jnew, [],
    [ret(alloc('JcCategoryHelperFactory', jinit_JcCategoryHelperFactory, [], false))]).

jmethod('JcCategoryHelperFactory', i, jinit_JcCategoryHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcCategoryHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcCategoryHelperFactory', 'FACTORYNAME'), sf('JcCategoryHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

