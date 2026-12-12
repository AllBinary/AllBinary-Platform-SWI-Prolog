% Generated Code Do Not Modify

jclass('JcInputAutomationModuleServiceFactory', 'JObject', ['JcServiceFactory'], [f_logUtil = null, f_commonStrings = null, f_inputAutomationModuleInterfaceArray = null], [], 'org.allbinary.input.automation.module.osgi', class).

jmethod('JcInputAutomationModuleServiceFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcInputAutomationModuleServiceFactory', s, jnew, [],
    [ret(alloc('JcInputAutomationModuleServiceFactory', jinit_JcInputAutomationModuleServiceFactory, [], false))]).

jmethod('JcInputAutomationModuleServiceFactory', i, jinit_JcInputAutomationModuleServiceFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, []))]).

    
jmethod('JcInputAutomationModuleServiceFactory', i, jm_getService, [l_bundle, l_registration],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "getService"])),
        ret(new('JcInputAutomationModuleService', [send(this, jm_getInputAutomationModuleInterfaceArray, [])]))]).

    
jmethod('JcInputAutomationModuleServiceFactory', i, jm_ungetService, [l_bundle, l_registration, l_service],
    [nop]).

    
jmethod('JcInputAutomationModuleServiceFactory', i, jm_getInputAutomationModuleInterfaceArray, [],
    [nop,
        ret(fld(this, f_inputAutomationModuleInterfaceArray))]).

    
jmethod('JcInputAutomationModuleServiceFactory', i, jm_setInputAutomationModuleInterfaceArray, [l_inputAutomationModuleInterfaceArray],
    [nop,
        set(fld(this, f_inputAutomationModuleInterfaceArray), l_inputAutomationModuleInterfaceArray)]).

