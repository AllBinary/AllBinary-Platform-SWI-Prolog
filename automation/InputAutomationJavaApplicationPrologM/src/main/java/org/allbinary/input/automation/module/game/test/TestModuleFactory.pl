% Generated Code Do Not Modify

jclass('JcTestModuleFactory', 'JcAbstractInputAutomationFactory', [], [f_blankModuleConfigurationJPanel = null], ['NAME' = null], 'org.allbinary.input.automation.module.game.test', class).

jmethod('JcTestModuleFactory', s, jclinit, [],
    [nop,
        do(scall('JcAbstractInputAutomationFactory', jclinit, [])),
        set(sf('JcTestModuleFactory', 'NAME'), cat(str("Test New Game"), str(sf('JcInputAutomationModuleData', 'MODULE_NAME_END'))))]).

    
jmethod('JcTestModuleFactory', s, jnew, [],
    [ret(alloc('JcTestModuleFactory', jinit_JcTestModuleFactory, [], false))]).

jmethod('JcTestModuleFactory', i, jinit_JcTestModuleFactory, [],
    [nop,
        do(nv(this, 'JcAbstractInputAutomationFactory', jinit_JcAbstractInputAutomationFactory, [sf('JcTestModuleFactory', 'NAME'), new('JcBlankModuleConfigurationJPanel', [])]))]).

    
jmethod('JcTestModuleFactory', i, jm_getName, [],
    [nop,
        ret(sf('JcTestModuleFactory', 'NAME'))]).

    
jmethod('JcTestModuleFactory', i, jm_getConfigurationJPanel, [],
    [nop,
        ret(fld(this, f_blankModuleConfigurationJPanel))]).

    
jmethod('JcTestModuleFactory', i, jm_getInstance, [],
    [nop,
        ret(null)]).

