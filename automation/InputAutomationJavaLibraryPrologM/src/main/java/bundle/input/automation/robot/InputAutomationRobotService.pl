% Generated Code Do Not Modify

jclass('JcInputAutomationRobotService', 'JObject', ['JcInputAutomationRobotServiceInterface'], [f_inputRobotInterfaceArray = null], [], 'bundle.input.automation.robot', class).

jmethod('JcInputAutomationRobotService', s, jclinit, [],
    [nop]).

    
jmethod('JcInputAutomationRobotService', s, jnew, [l_inputRobotInterfaceArray],
    [ret(alloc('JcInputAutomationRobotService', jinit_JcInputAutomationRobotService, [l_inputRobotInterfaceArray], false))]).

jmethod('JcInputAutomationRobotService', i, jinit_JcInputAutomationRobotService, [l_inputRobotInterfaceArray],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        do(send(this, jm_setInputRobotInterfaceArray, [l_inputRobotInterfaceArray]))]).

    
jmethod('JcInputAutomationRobotService', i, jm_getInputRobotInterfaceArray, [],
    [nop,
        ret(fld(this, f_inputRobotInterfaceArray))]).

    
jmethod('JcInputAutomationRobotService', i, jm_setInputRobotInterfaceArray, [l_inputRobotInterfaceArray],
    [nop,
        set(fld(this, f_inputRobotInterfaceArray), l_inputRobotInterfaceArray)]).

