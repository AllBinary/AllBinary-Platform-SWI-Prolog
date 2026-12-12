% Generated Code Do Not Modify

jclass('JcUserEmailConfiguration', 'JObject', ['JcUserEmailConfigurationInterface'], [f_logUtil = null, f_commonStrings = null, f_userEmailEventsConfigurationInterface = null], [], 'org.allbinary.logic.communication.smtp.configuration.user', class).

jmethod('JcUserEmailConfiguration', s, jclinit, [],
    [nop]).

    
jmethod('JcUserEmailConfiguration', s, jnew, [],
    [ret(alloc('JcUserEmailConfiguration', jinit_JcUserEmailConfiguration, [], false))]).

jmethod('JcUserEmailConfiguration', i, jinit_JcUserEmailConfiguration, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGING)]), [
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_CONSTRUCTOR), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], []),
        do(send(this, jm_setUserEmailEventsConfigurationInterface, [new('JcUserEmailEventsConfiguration', [])]))]).

    
jmethod('JcUserEmailConfiguration', s, jnew, [l_hashMap],
    [ret(alloc('JcUserEmailConfiguration', jinit_JcUserEmailConfiguration, [l_hashMap], false))]).

jmethod('JcUserEmailConfiguration', i, jinit_JcUserEmailConfiguration, [l_hashMap],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGING)]), [
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_CONSTRUCTOR), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], []),
        do(send(this, jm_setUserEmailEventsConfigurationInterface, [new('JcUserEmailEventsConfiguration', [l_hashMap])]))]).

    
jmethod('JcUserEmailConfiguration', i, jm_getUserEmailEventsConfigurationInterface, [],
    [nop,
        ret(fld(this, f_userEmailEventsConfigurationInterface))]).

    
jmethod('JcUserEmailConfiguration', i, jm_setUserEmailEventsConfigurationInterface, [l_userEmailEventsConfigurationInterface],
    [nop,
        set(fld(this, f_userEmailEventsConfigurationInterface), l_userEmailEventsConfigurationInterface)]).

