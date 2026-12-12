% Generated Code Do Not Modify

jclass('JcAbstractInputAutomationFactory', 'JcInputAutomationModuleFactoryInterface', [], [f_name = null, f_jPanel = null, f_helpSet = null], [], 'org.allbinary.input.automation.module', class).

jmethod('JcAbstractInputAutomationFactory', s, jclinit, [],
    [nop,
        do(scall('JcInputAutomationModuleFactoryInterface', jclinit, []))]).

    
jmethod('JcAbstractInputAutomationFactory', s, jnew, [l_name, l_jPanel, l_helpSet],
    [ret(alloc('JcAbstractInputAutomationFactory', jinit_JcAbstractInputAutomationFactory, [l_name, l_jPanel, l_helpSet], false))]).

jmethod('JcAbstractInputAutomationFactory', i, jinit_JcAbstractInputAutomationFactory, [l_name, l_jPanel, l_helpSet],
    [nop,
        do(nv(this, 'JcInputAutomationModuleFactoryInterface', jinit_JcInputAutomationModuleFactoryInterface, [])),
        set(fld(this, f_name), l_name),
        set(fld(this, f_jPanel), l_jPanel),
        set(fld(this, f_helpSet), l_helpSet)]).

    
jmethod('JcAbstractInputAutomationFactory', s, jnew, [l_name, l_jPanel],
    [ret(alloc('JcAbstractInputAutomationFactory', jinit_JcAbstractInputAutomationFactory, [l_name, l_jPanel], false))]).

jmethod('JcAbstractInputAutomationFactory', i, jinit_JcAbstractInputAutomationFactory, [l_name, l_jPanel],
    [nop,
        do(nv(this, 'JcInputAutomationModuleFactoryInterface', jinit_JcInputAutomationModuleFactoryInterface, [])),
        set(fld(this, f_name), l_name),
        set(fld(this, f_jPanel), l_jPanel),
        local(l_url, send(send(this, jm_getClass, []), jm_getResource, ["/help/Help.hs"])),
        set(fld(this, f_helpSet), send(scall('JcJavaHelpUtil', jm_getInstance, []), jm_getHelpSet, [l_url]))]).

    
jmethod('JcAbstractInputAutomationFactory', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcAbstractInputAutomationFactory', i, jm_getConfigurationJPanel, [],
    [nop,
        ret(fld(this, f_jPanel))]).

    
jmethod('JcAbstractInputAutomationFactory', i, jm_getHelpSet, [],
    [nop,
        ret(fld(this, f_helpSet))]).

