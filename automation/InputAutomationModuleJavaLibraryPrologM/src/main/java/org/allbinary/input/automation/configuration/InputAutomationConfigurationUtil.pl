% Generated Code Do Not Modify

jclass('JcInputAutomationConfigurationUtil', 'JObject', [], [], [], 'org.allbinary.input.automation.configuration', class).

jmethod('JcInputAutomationConfigurationUtil', s, jclinit, [],
    [nop]).

    
jmethod('JcInputAutomationConfigurationUtil', s, jnew, [],
    [ret(alloc('JcInputAutomationConfigurationUtil', jinit_JcInputAutomationConfigurationUtil, [], false))]).

jmethod('JcInputAutomationConfigurationUtil', i, jinit_JcInputAutomationConfigurationUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcInputAutomationConfigurationUtil', s, jm_getChangeEvent, [l_inputAutomationModuleInterface],
    [nop,
        local(l_inputAutomationModuleConfiguration, new('JcInputAutomationModuleConfiguration', [l_inputAutomationModuleInterface])),
        local(l_inputAutomationConfigurationModuleChangeEvent, new('JcInputAutomationConfigurationModuleChangeEvent', [l_inputAutomationModuleConfiguration])),
        ret(l_inputAutomationConfigurationModuleChangeEvent)]).

