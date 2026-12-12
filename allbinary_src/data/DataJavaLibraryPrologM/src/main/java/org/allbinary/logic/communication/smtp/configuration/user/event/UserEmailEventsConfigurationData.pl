% Generated Code Do Not Modify

jclass('JcUserEmailEventsConfigurationData', 'JObject', [], [], ['NAME' = null], 'org.allbinary.logic.communication.smtp.configuration.user.event', class).

jmethod('JcUserEmailEventsConfigurationData', s, jclinit, [],
    [nop,
        set(sf('JcUserEmailEventsConfigurationData', 'NAME'), "EMAIL_EVENTS_CONFIGURATION_NAME")]).

    
jmethod('JcUserEmailEventsConfigurationData', s, jnew, [],
    [ret(alloc('JcUserEmailEventsConfigurationData', jinit_JcUserEmailEventsConfigurationData, [], false))]).

jmethod('JcUserEmailEventsConfigurationData', i, jinit_JcUserEmailEventsConfigurationData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

