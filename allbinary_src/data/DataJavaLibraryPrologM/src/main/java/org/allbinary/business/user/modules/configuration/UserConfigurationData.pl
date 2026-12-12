% Generated Code Do Not Modify

jclass('JcUserConfigurationData', 'JObject', [], [], ['NAME' = null, 'UNCRYPTED_EXTENSION' = null, 'ENCRYPTED_EXTENSION' = null], 'org.allbinary.business.user.modules.configuration', class).

jmethod('JcUserConfigurationData', s, jclinit, [],
    [nop,
        set(sf('JcUserConfigurationData', 'NAME'), "USER_CONFIGURATION_NAME"),
        set(sf('JcUserConfigurationData', 'UNCRYPTED_EXTENSION'), fld(scall('JcCommonDataFileStrings', jm_getInstance, []), f_UNCRYPTED_EXTENSION)),
        set(sf('JcUserConfigurationData', 'ENCRYPTED_EXTENSION'), fld(scall('JcCommonDataFileStrings', jm_getInstance, []), f_ENCRYPTED_EXTENSION))]).

    
jmethod('JcUserConfigurationData', s, jnew, [],
    [ret(alloc('JcUserConfigurationData', jinit_JcUserConfigurationData, [], false))]).

jmethod('JcUserConfigurationData', i, jinit_JcUserConfigurationData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

