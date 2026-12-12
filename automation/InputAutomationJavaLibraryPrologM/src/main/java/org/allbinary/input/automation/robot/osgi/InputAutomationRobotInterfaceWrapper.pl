% Generated Code Do Not Modify

jclass('JcInputAutomationRobotInterfaceWrapper', 'JObject', [], [f_inputRobotInterface = null], [], 'org.allbinary.input.automation.robot.osgi', class).

jmethod('JcInputAutomationRobotInterfaceWrapper', s, jclinit, [],
    [nop]).

    
jmethod('JcInputAutomationRobotInterfaceWrapper', s, jnew, [l_inputRobotInterface],
    [ret(alloc('JcInputAutomationRobotInterfaceWrapper', jinit_JcInputAutomationRobotInterfaceWrapper, [l_inputRobotInterface], false))]).

jmethod('JcInputAutomationRobotInterfaceWrapper', i, jinit_JcInputAutomationRobotInterfaceWrapper, [l_inputRobotInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        do(send(this, jm_setInputRobotInterface, [l_inputRobotInterface]))]).

    
jmethod('JcInputAutomationRobotInterfaceWrapper', i, jm_getInputRobotInterface, [],
    [nop,
        ret(fld(this, f_inputRobotInterface))]).

    
jmethod('JcInputAutomationRobotInterfaceWrapper', i, jm_setInputRobotInterface, [l_inputRobotInterface],
    [nop,
        set(fld(this, f_inputRobotInterface), l_inputRobotInterface)]).

