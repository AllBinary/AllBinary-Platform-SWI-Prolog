% Generated Code Do Not Modify

jclass('JcInputAutomationModuleData', 'JObject', [], [], ['NAME' = null, 'MODULE_NAME_END' = null], 'org.allbinary.input.automation.module', class).

jmethod('JcInputAutomationModuleData', s, jclinit, [],
    [nop,
        set(sf('JcInputAutomationModuleData', 'NAME'), "INPUT_AUTOMATION_MODULE"),
        set(sf('JcInputAutomationModuleData', 'MODULE_NAME_END'), " Module")]).

    
jmethod('JcInputAutomationModuleData', s, jnew, [],
    [ret(alloc('JcInputAutomationModuleData', jinit_JcInputAutomationModuleData, [], false))]).

jmethod('JcInputAutomationModuleData', i, jinit_JcInputAutomationModuleData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

