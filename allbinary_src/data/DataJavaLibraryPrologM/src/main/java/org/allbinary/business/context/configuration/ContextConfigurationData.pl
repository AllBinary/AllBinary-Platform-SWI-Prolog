% Generated Code Do Not Modify

jclass('JcContextConfigurationData', 'JObject', [], [f_NAME = null, f_UNCRYPTED_EXTENSION = null, f_ENCRYPTED_EXTENSION = null], ['instance' = null], 'org.allbinary.business.context.configuration', class).

jmethod('JcContextConfigurationData', s, jclinit, [],
    [nop,
        set(sf('JcContextConfigurationData', 'instance'), new('JcContextConfigurationData', []))]).

    
jmethod('JcContextConfigurationData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcContextConfigurationData', 'instance'))]).

    
jmethod('JcContextConfigurationData', s, jnew, [],
    [ret(alloc('JcContextConfigurationData', jinit_JcContextConfigurationData, [], false))]).

jmethod('JcContextConfigurationData', i, jinit_JcContextConfigurationData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "CONTEXT_CONFIGURATION_NAME"),
        set(fld(this, f_UNCRYPTED_EXTENSION), fld(scall('JcCommonDataFileStrings', jm_getInstance, []), f_UNCRYPTED_EXTENSION)),
        set(fld(this, f_ENCRYPTED_EXTENSION), fld(scall('JcCommonDataFileStrings', jm_getInstance, []), f_ENCRYPTED_EXTENSION))]).

