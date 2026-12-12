% Generated Code Do Not Modify

jclass('JcGenericModuleFactory', 'JcAbstractInputAutomationFactory', [], [], ['NAME' = null], 'org.allbinary.input.automation.module.generic', class).

jmethod('JcGenericModuleFactory', s, jclinit, [],
    [nop,
        do(scall('JcAbstractInputAutomationFactory', jclinit, [])),
        set(sf('JcGenericModuleFactory', 'NAME'), cat(str("Generic"), str(sf('JcInputAutomationModuleData', 'MODULE_NAME_END'))))]).

    
jmethod('JcGenericModuleFactory', s, jnew, [],
    [ret(alloc('JcGenericModuleFactory', jinit_JcGenericModuleFactory, [], false))]).

jmethod('JcGenericModuleFactory', i, jinit_JcGenericModuleFactory, [],
    [nop,
        do(nv(this, 'JcAbstractInputAutomationFactory', jinit_JcAbstractInputAutomationFactory, [sf('JcGenericModuleFactory', 'NAME'), new('JcGenericModuleConfigurationJPanel', [])]))]).

    
jmethod('JcGenericModuleFactory', i, jm_getInstance, [],
    [nop,
        local(l_genericProfile, send(send(this, jm_getConfigurationJPanel, []), jm_getSelectedGenericProfile, [])),
        local(l_inputAutomationActionInterface, new('JcGenericInputAutomationAction', [])),
        ret(new('JcGenericInputAutomationWorker', [l_inputAutomationActionInterface, l_genericProfile, new('JcNoMotionRectangleConstraints', []), new('JcNoImageComparatorConstraints', [])]))]).

