% Generated Code Do Not Modify

jclass('JcAdminConfigurationHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcAdminConfigurationHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcAdminConfigurationHelperFactory', 'CLASSNAME'), "admin.taghelpers.AdminConfigurationHelper"),
        set(sf('JcAdminConfigurationHelperFactory', 'FACTORYNAME'), "AdminConfigurationHelperFactory")]).

    
jmethod('JcAdminConfigurationHelperFactory', s, jnew, [],
    [ret(alloc('JcAdminConfigurationHelperFactory', jinit_JcAdminConfigurationHelperFactory, [], false))]).

jmethod('JcAdminConfigurationHelperFactory', i, jinit_JcAdminConfigurationHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcAdminConfigurationHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcAdminConfigurationHelperFactory', 'FACTORYNAME'), sf('JcAdminConfigurationHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

