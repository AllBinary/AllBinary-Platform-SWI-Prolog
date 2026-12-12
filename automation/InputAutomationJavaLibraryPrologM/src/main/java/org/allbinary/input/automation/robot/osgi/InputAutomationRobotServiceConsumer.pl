% Generated Code Do Not Modify

jclass('JcInputAutomationRobotServiceConsumer', 'JcInputAutomationServiceConsumer', [], [], [], 'org.allbinary.input.automation.robot.osgi', class).

jmethod('JcInputAutomationRobotServiceConsumer', s, jclinit, [],
    [nop,
        do(scall('JcInputAutomationServiceConsumer', jclinit, []))]).

    
jmethod('JcInputAutomationRobotServiceConsumer', s, jnew, [l_bundleContext],
    [ret(alloc('JcInputAutomationRobotServiceConsumer', jinit_JcInputAutomationRobotServiceConsumer, [l_bundleContext], false))]).

jmethod('JcInputAutomationRobotServiceConsumer', i, jinit_JcInputAutomationRobotServiceConsumer, [l_bundleContext],
    [nop,
        do(nv(this, 'JcInputAutomationServiceConsumer', jinit_JcInputAutomationServiceConsumer, [send(cls('JcInputAutomationRobotServiceInterface'), jm_getName, []), l_bundleContext, new('JcInputAutomationRobotOSGIServiceVisitor', [])]))]).

