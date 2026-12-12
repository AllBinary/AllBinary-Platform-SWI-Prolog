% Generated Code Do Not Modify

jclass('JcInputAutomationRobotChangeEvent', 'JObject', [], [f_inputAutomationRobotInterfaceWrapper = null], [], 'org.allbinary.input.automation.robot.osgi', class).

jmethod('JcInputAutomationRobotChangeEvent', s, jclinit, [],
    [nop]).

    
jmethod('JcInputAutomationRobotChangeEvent', s, jnew, [l_inputAutomationRobotInterfaceWrapper],
    [ret(alloc('JcInputAutomationRobotChangeEvent', jinit_JcInputAutomationRobotChangeEvent, [l_inputAutomationRobotInterfaceWrapper], false))]).

jmethod('JcInputAutomationRobotChangeEvent', i, jinit_JcInputAutomationRobotChangeEvent, [l_inputAutomationRobotInterfaceWrapper],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        do(send(this, jm_setInputAutomationRobotInterfaceWrapper, [l_inputAutomationRobotInterfaceWrapper]))]).

    
jmethod('JcInputAutomationRobotChangeEvent', i, jm_getInputAutomationRobotInterfaceWrapper, [],
    [nop,
        ret(fld(this, f_inputAutomationRobotInterfaceWrapper))]).

    
jmethod('JcInputAutomationRobotChangeEvent', i, jm_setInputAutomationRobotInterfaceWrapper, [l_inputAutomationRobotInterfaceWrapper],
    [nop,
        set(fld(this, f_inputAutomationRobotInterfaceWrapper), l_inputAutomationRobotInterfaceWrapper)]).

