% Generated Code Do Not Modify

jclass('JcCustomLoaderHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcCustomLoaderHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcCustomLoaderHelperFactory', 'CLASSNAME'), "admin.taghelpers.CustomLoaderHelper"),
        set(sf('JcCustomLoaderHelperFactory', 'FACTORYNAME'), "CustomLoaderHelperFactory")]).

    
jmethod('JcCustomLoaderHelperFactory', s, jnew, [],
    [ret(alloc('JcCustomLoaderHelperFactory', jinit_JcCustomLoaderHelperFactory, [], false))]).

jmethod('JcCustomLoaderHelperFactory', i, jinit_JcCustomLoaderHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcCustomLoaderHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        local(l_abeClientInformation, scall('JcServiceClientInformationInterfaceFactory', jm_getInstance, [])),
        ret(scall('JcHelperFactory', jm_getInstance, [l_abeClientInformation, sf('JcCustomLoaderHelperFactory', 'FACTORYNAME'), sf('JcCustomLoaderHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

    
jmethod('JcCustomLoaderHelperFactory', i, jm_getInstance, [l_abeClientInformation],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [l_abeClientInformation, sf('JcCustomLoaderHelperFactory', 'FACTORYNAME'), sf('JcCustomLoaderHelperFactory', 'CLASSNAME')]))]).

