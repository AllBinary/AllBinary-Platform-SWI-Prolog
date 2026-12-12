% Generated Code Do Not Modify

jclass('JcInputAutomationGenericModuleBundleActivator', 'JcInputAutomationModuleBundleActivator', [], [], [], 'bundle.input.automation.module.generic', class).

jmethod('JcInputAutomationGenericModuleBundleActivator', s, jclinit, [],
    [nop,
        do(scall('JcInputAutomationModuleBundleActivator', jclinit, []))]).

    
jmethod('JcInputAutomationGenericModuleBundleActivator', s, jnew, [],
    [ret(alloc('JcInputAutomationGenericModuleBundleActivator', jinit_JcInputAutomationGenericModuleBundleActivator, [], false))]).

jmethod('JcInputAutomationGenericModuleBundleActivator', i, jinit_JcInputAutomationGenericModuleBundleActivator, [],
    [nop,
        do(nv(this, 'JcInputAutomationModuleBundleActivator', jinit_JcInputAutomationModuleBundleActivator, []))]).

    
jmethod('JcInputAutomationGenericModuleBundleActivator', i, jm_init, [],
    [nop,
        local(l_inputAutomationGenericModuleServiceFactory, scall('JcInputAutomationGenericModuleServiceFactory', jm_getInstance, [])),
        do(send(this, jm_setInputAutomationModuleInterface, [send(l_inputAutomationGenericModuleServiceFactory, jm_getInputAutomationModuleInterfaceArray, [])])),
        do(send(this, jm_setServiceFactory, [l_inputAutomationGenericModuleServiceFactory]))]).

