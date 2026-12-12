% Generated Code Do Not Modify

jclass('JcMouseInputAutomationProcessor', 'JObject', [], [], [], 'org.allbinary.input.automation.actions.script.condition.processors.input', class).

jmethod('JcMouseInputAutomationProcessor', s, jclinit, [],
    [nop]).

    
jmethod('JcMouseInputAutomationProcessor', s, jnew, [],
    [ret(alloc('JcMouseInputAutomationProcessor', jinit_JcMouseInputAutomationProcessor, [], false))]).

jmethod('JcMouseInputAutomationProcessor', i, jinit_JcMouseInputAutomationProcessor, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcMouseInputAutomationProcessor', s, jm_process, [l_mouseActionScriptInputInterface],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        do(send(l_logUtil, jm_putF, [send(send(send(send(send(new('JcStringMaker', []), jm_append, ["Start - Processing Mouse Input at: "]), jm_append, [send(send(l_mouseActionScriptInputInterface, jm_getPoint, []), jm_toString, [])]), jm_append, [" clicks: "]), jm_appendint, [send(l_mouseActionScriptInputInterface, jm_getButtonClicks, [])]), jm_toString, []), "MouseInputAutomationProcessor", fld(l_commonStrings, f_PROCESS)])),
        local(l_inputRobotInterface, send(l_mouseActionScriptInputInterface, jm_getInputRobotInterface, [])),
        if(and(ne(fld(send(l_mouseActionScriptInputInterface, jm_getPoint, []), f_x), neg(i, 1)), ne(fld(send(l_mouseActionScriptInputInterface, jm_getPoint, []), f_y), neg(i, 1))), [
            do(send(l_inputRobotInterface, jm_mouseMove, [send(l_mouseActionScriptInputInterface, jm_getPoint, [])]))], []),
        do(scall('JcThread', jm_sleep, [send(l_mouseActionScriptInputInterface, jm_getTime, [])])),
        if(ne(send(l_mouseActionScriptInputInterface, jm_getButtonClicks, []), 0), [
            do(send(l_inputRobotInterface, jm_mousePress, [send(l_mouseActionScriptInputInterface, jm_getButtonClicks, [])])),
            do(scall('JcThread', jm_sleep, [send(l_mouseActionScriptInputInterface, jm_getTime, [])])),
            do(send(l_inputRobotInterface, jm_mouseRelease, [send(l_mouseActionScriptInputInterface, jm_getButtonClicks, [])]))], []),
        do(scall('JcThread', jm_sleep, [send(l_mouseActionScriptInputInterface, jm_getTime, [])]))]).

