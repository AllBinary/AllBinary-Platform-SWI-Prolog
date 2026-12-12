% Generated Code Do Not Modify

jclass('JcInputAutomationRobotUtil', 'JObject', [], [], [], 'org.allbinary.input.automation.robot.osgi', class).

jmethod('JcInputAutomationRobotUtil', s, jclinit, [],
    [nop]).

    
jmethod('JcInputAutomationRobotUtil', s, jnew, [],
    [ret(alloc('JcInputAutomationRobotUtil', jinit_JcInputAutomationRobotUtil, [], false))]).

jmethod('JcInputAutomationRobotUtil', i, jinit_JcInputAutomationRobotUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcInputAutomationRobotUtil', s, jm_getChangeEvent, [l_inputRobotInterface],
    [nop,
        local(l_inputAutomationRobotInterfaceWrapper, new('JcInputAutomationRobotInterfaceWrapper', [l_inputRobotInterface])),
        local(l_inputAutomationRobotChangeEvent, new('JcInputAutomationRobotChangeEvent', [l_inputAutomationRobotInterfaceWrapper])),
        ret(l_inputAutomationRobotChangeEvent)]).

