% Generated Code Do Not Modify

jclass('JcAdminConfigurationData', 'JObject', [], [], ['CONTEXTNAME' = null], 'org.allbinary.business.user.modules.admin.configuration', class).

jmethod('JcAdminConfigurationData', s, jclinit, [],
    [nop,
        set(sf('JcAdminConfigurationData', 'CONTEXTNAME'), "Admin")]).

jmethod('JcAdminConfigurationData', s, jnew, [],
    [ret(alloc('JcAdminConfigurationData', jinit_JcAdminConfigurationData, [], false))]).

jmethod('JcAdminConfigurationData', i, jinit_JcAdminConfigurationData, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

