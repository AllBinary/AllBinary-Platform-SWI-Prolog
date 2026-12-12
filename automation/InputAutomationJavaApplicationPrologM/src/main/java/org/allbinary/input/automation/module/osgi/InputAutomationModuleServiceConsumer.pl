% Generated Code Do Not Modify

jclass('JcInputAutomationModuleServiceConsumer', 'JcInputAutomationServiceConsumer', [], [], [], 'org.allbinary.input.automation.module.osgi', class).

jmethod('JcInputAutomationModuleServiceConsumer', s, jclinit, [],
    [nop,
        do(scall('JcInputAutomationServiceConsumer', jclinit, []))]).

    
jmethod('JcInputAutomationModuleServiceConsumer', s, jnew, [l_bundleContext],
    [ret(alloc('JcInputAutomationModuleServiceConsumer', jinit_JcInputAutomationModuleServiceConsumer, [l_bundleContext], false))]).

jmethod('JcInputAutomationModuleServiceConsumer', i, jinit_JcInputAutomationModuleServiceConsumer, [l_bundleContext],
    [nop,
        do(nv(this, 'JcInputAutomationServiceConsumer', jinit_JcInputAutomationServiceConsumer, [send(cls('JcInputAutomationModuleServiceInterface'), jm_getName, []), l_bundleContext, new('JcInputAutomationModuleOSGIServiceVisitor', [])]))]).

