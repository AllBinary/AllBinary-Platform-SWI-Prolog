% Generated Code Do Not Modify

jclass('JcInputAutomationServiceFactory', 'JObject', ['JcServiceFactory'], [f_logUtil = null, f_commonStrings = null], ['inputAutomationServiceFactory' = null], 'org.allbinary.input.automation.osgi', class).

jmethod('JcInputAutomationServiceFactory', s, jclinit, [],
    [nop,
        set(sf('JcInputAutomationServiceFactory', 'inputAutomationServiceFactory'), new('JcInputAutomationServiceFactory', []))]).

    
jmethod('JcInputAutomationServiceFactory', s, jnew, [],
    [ret(alloc('JcInputAutomationServiceFactory', jinit_JcInputAutomationServiceFactory, [], false))]).

jmethod('JcInputAutomationServiceFactory', i, jinit_JcInputAutomationServiceFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, []))]).

    
jmethod('JcInputAutomationServiceFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcInputAutomationServiceFactory', 'inputAutomationServiceFactory'))]).

    
jmethod('JcInputAutomationServiceFactory', i, jm_getService, [l_bundle, l_registration],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "getService"])),
        ret(scall('JcInputAutomationJFrame', jm_getInstance, []))]).

    
jmethod('JcInputAutomationServiceFactory', i, jm_ungetService, [l_bundle, l_registration, l_service],
    [nop]).

