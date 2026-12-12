% Generated Code Do Not Modify

jclass('JcUserEmailEventConfigurationData', 'JObject', [], [], ['NAME' = null, 'LISTENER_CLASSPATH' = null], 'org.allbinary.logic.communication.smtp.configuration.user.event', class).

jmethod('JcUserEmailEventConfigurationData', s, jclinit, [],
    [nop,
        set(sf('JcUserEmailEventConfigurationData', 'NAME'), "EMAIL_EVENT_CONFIGURATION_NAME"),
        set(sf('JcUserEmailEventConfigurationData', 'LISTENER_CLASSPATH'), "EMAIL_EVENT_CONFIGURATION_LISTENER_CLASSPATH")]).

    
jmethod('JcUserEmailEventConfigurationData', s, jnew, [],
    [ret(alloc('JcUserEmailEventConfigurationData', jinit_JcUserEmailEventConfigurationData, [], false))]).

jmethod('JcUserEmailEventConfigurationData', i, jinit_JcUserEmailEventConfigurationData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

