% Generated Code Do Not Modify

jclass('JcInputAutomationModuleService', 'JObject', ['JcInputAutomationModuleServiceInterface'], [f_inputAutomationModuleInterfaceArray = null], [], 'bundle.input.automation.module', class).

jmethod('JcInputAutomationModuleService', s, jclinit, [],
    [nop]).

    
jmethod('JcInputAutomationModuleService', s, jnew, [l_inputAutomationModuleInterfaceArray],
    [ret(alloc('JcInputAutomationModuleService', jinit_JcInputAutomationModuleService, [l_inputAutomationModuleInterfaceArray], false))]).

jmethod('JcInputAutomationModuleService', i, jinit_JcInputAutomationModuleService, [l_inputAutomationModuleInterfaceArray],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        do(send(this, jm_setInputAutomationModuleInterfaceArray, [l_inputAutomationModuleInterfaceArray]))]).

    
jmethod('JcInputAutomationModuleService', i, jm_getInputAutomationModuleInterfaceArray, [],
    [nop,
        ret(fld(this, f_inputAutomationModuleInterfaceArray))]).

    
jmethod('JcInputAutomationModuleService', i, jm_setInputAutomationModuleInterfaceArray, [l_inputAutomationModuleInterfaceArray],
    [nop,
        set(fld(this, f_inputAutomationModuleInterfaceArray), l_inputAutomationModuleInterfaceArray)]).

