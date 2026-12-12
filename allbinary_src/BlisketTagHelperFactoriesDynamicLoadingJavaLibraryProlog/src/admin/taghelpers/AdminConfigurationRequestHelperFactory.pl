% Generated Code Do Not Modify

jclass('JcAdminConfigurationRequestHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcAdminConfigurationRequestHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcAdminConfigurationRequestHelperFactory', 'CLASSNAME'), "admin.taghelpers.AdminConfigurationRequestHelper"),
        set(sf('JcAdminConfigurationRequestHelperFactory', 'FACTORYNAME'), "AdminConfigurationRequestHelperFactory")]).

    
jmethod('JcAdminConfigurationRequestHelperFactory', s, jnew, [],
    [ret(alloc('JcAdminConfigurationRequestHelperFactory', jinit_JcAdminConfigurationRequestHelperFactory, [], false))]).

jmethod('JcAdminConfigurationRequestHelperFactory', i, jinit_JcAdminConfigurationRequestHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcAdminConfigurationRequestHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcAdminConfigurationRequestHelperFactory', 'FACTORYNAME'), sf('JcAdminConfigurationRequestHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

