% Generated Code Do Not Modify

jclass('JcInputAutomationConfigurationModuleChangeEvent', 'JObject', [], [f_inputAutomationModuleConfiguration = null], [], 'org.allbinary.input.automation.configuration', class).

jmethod('JcInputAutomationConfigurationModuleChangeEvent', s, jclinit, [],
    [nop]).

    
jmethod('JcInputAutomationConfigurationModuleChangeEvent', s, jnew, [l_inputAutomationModuleConfiguration],
    [ret(alloc('JcInputAutomationConfigurationModuleChangeEvent', jinit_JcInputAutomationConfigurationModuleChangeEvent, [l_inputAutomationModuleConfiguration], false))]).

jmethod('JcInputAutomationConfigurationModuleChangeEvent', i, jinit_JcInputAutomationConfigurationModuleChangeEvent, [l_inputAutomationModuleConfiguration],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        do(send(this, jm_setInputAutomationModuleConfiguration, [l_inputAutomationModuleConfiguration]))]).

    
jmethod('JcInputAutomationConfigurationModuleChangeEvent', i, jm_getInputAutomationModuleConfiguration, [],
    [nop,
        ret(fld(this, f_inputAutomationModuleConfiguration))]).

    
jmethod('JcInputAutomationConfigurationModuleChangeEvent', i, jm_setInputAutomationModuleConfiguration, [l_inputAutomationModuleConfiguration],
    [nop,
        set(fld(this, f_inputAutomationModuleConfiguration), l_inputAutomationModuleConfiguration)]).

