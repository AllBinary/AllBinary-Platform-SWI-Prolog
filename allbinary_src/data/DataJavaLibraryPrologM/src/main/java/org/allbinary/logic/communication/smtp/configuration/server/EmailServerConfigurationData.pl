% Generated Code Do Not Modify

jclass('JcEmailServerConfigurationData', 'JObject', [], [], ['NAME' = null, 'SERVER' = null, 'ACCOUNT' = null, 'PASSWORD' = null], 'org.allbinary.logic.communication.smtp.configuration.server', class).

jmethod('JcEmailServerConfigurationData', s, jclinit, [],
    [nop,
        set(sf('JcEmailServerConfigurationData', 'NAME'), "EMAIL_SERVER_CONFIGURATION_NAME"),
        set(sf('JcEmailServerConfigurationData', 'SERVER'), "EMAIL_SERVER_CONFIGURATION_SERVER"),
        set(sf('JcEmailServerConfigurationData', 'ACCOUNT'), "EMAIL_SERVER_CONFIGURATION_ACCOUNT"),
        set(sf('JcEmailServerConfigurationData', 'PASSWORD'), "EMAIL_SERVER_CONFIGURATION_PASSWORD")]).

    
jmethod('JcEmailServerConfigurationData', s, jnew, [],
    [ret(alloc('JcEmailServerConfigurationData', jinit_JcEmailServerConfigurationData, [], false))]).

jmethod('JcEmailServerConfigurationData', i, jinit_JcEmailServerConfigurationData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

