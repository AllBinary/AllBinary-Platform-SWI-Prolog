% Generated Code Do Not Modify

jclass('JcInputAutomationGenericModuleServiceFactory', 'JcInputAutomationModuleServiceFactory', [], [f_logUtil_InputAutomationGenericModuleServiceFactory = null], ['inputAutomationGenericModuleServiceFactory' = null], 'org.allbinary.input.automation.module.generic', class).

jmethod('JcInputAutomationGenericModuleServiceFactory', s, jclinit, [],
    [nop,
        do(scall('JcInputAutomationModuleServiceFactory', jclinit, [])),
        set(sf('JcInputAutomationGenericModuleServiceFactory', 'inputAutomationGenericModuleServiceFactory'), new('JcInputAutomationGenericModuleServiceFactory', []))]).

    
jmethod('JcInputAutomationGenericModuleServiceFactory', s, jnew, [],
    [ret(alloc('JcInputAutomationGenericModuleServiceFactory', jinit_JcInputAutomationGenericModuleServiceFactory, [], false))]).

jmethod('JcInputAutomationGenericModuleServiceFactory', i, jinit_JcInputAutomationGenericModuleServiceFactory, [],
    [nop,
        do(nv(this, 'JcInputAutomationModuleServiceFactory', jinit_JcInputAutomationModuleServiceFactory, [])),
        set(fld(this, f_logUtil_InputAutomationGenericModuleServiceFactory), scall('JcLogUtil', jm_getInstance, [])),
        try([
            local(l_inputAutomationModuleInterfaceArray, newarr([1], null)),
            set(idx(l_inputAutomationModuleInterfaceArray, 0), new('JcGenericModuleFactory', [])),
            do(send(this, jm_setInputAutomationModuleInterfaceArray, [l_inputAutomationModuleInterfaceArray]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil_InputAutomationGenericModuleServiceFactory), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR), l_e]))])], none)]).

    
jmethod('JcInputAutomationGenericModuleServiceFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcInputAutomationGenericModuleServiceFactory', 'inputAutomationGenericModuleServiceFactory'))]).

