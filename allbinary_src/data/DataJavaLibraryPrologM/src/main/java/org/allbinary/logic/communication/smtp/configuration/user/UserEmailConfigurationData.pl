% Generated Code Do Not Modify

jclass('JcUserEmailConfigurationData', 'JObject', [], [], ['NAME' = null], 'org.allbinary.logic.communication.smtp.configuration.user', class).

jmethod('JcUserEmailConfigurationData', s, jclinit, [],
    [nop,
        set(sf('JcUserEmailConfigurationData', 'NAME'), "USER_EMAIL_CONFIGURATION_NAME")]).

    
jmethod('JcUserEmailConfigurationData', s, jnew, [],
    [ret(alloc('JcUserEmailConfigurationData', jinit_JcUserEmailConfigurationData, [], false))]).

jmethod('JcUserEmailConfigurationData', i, jinit_JcUserEmailConfigurationData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

