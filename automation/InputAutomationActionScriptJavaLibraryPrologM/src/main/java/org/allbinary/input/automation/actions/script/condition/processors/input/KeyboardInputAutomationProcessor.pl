% Generated Code Do Not Modify

jclass('JcKeyboardInputAutomationProcessor', 'JObject', [], [], [], 'org.allbinary.input.automation.actions.script.condition.processors.input', class).

jmethod('JcKeyboardInputAutomationProcessor', s, jclinit, [],
    [nop]).

    
jmethod('JcKeyboardInputAutomationProcessor', s, jnew, [],
    [ret(alloc('JcKeyboardInputAutomationProcessor', jinit_JcKeyboardInputAutomationProcessor, [], false))]).

jmethod('JcKeyboardInputAutomationProcessor', i, jinit_JcKeyboardInputAutomationProcessor, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcKeyboardInputAutomationProcessor', s, jm_process, [l_keyActionScriptInputInterface],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        do(send(l_logUtil, jm_putF, [cat(str(fld(scall('JcCommonLabels', jm_getInstance, []), f_START)), str(send(l_keyActionScriptInputInterface, jm_toString, []))), "KeyInputAutomationProcessor", fld(l_commonStrings, f_PROCESS)])),
        local(l_inputRobotInterface, send(l_keyActionScriptInputInterface, jm_getInputRobotInterface, [])),
        local(l_integer, send(l_keyActionScriptInputInterface, jm_getKeyArray, [])),
        if(eq(send(l_keyActionScriptInputInterface, jm_getDelayBetweenKeys, []), 0), [
            for([local(l_index, 0)], cmp(lt, l_index, alen(send(l_keyActionScriptInputInterface, jm_getKeyArray, []))), [do(pre(l_index, i, 1))], [
                if(send(l_keyActionScriptInputInterface, jm_isPress, []), [
                    do(send(l_inputRobotInterface, jm_keyPress, [idx(l_integer, l_index)]))], [])]),
            do(scall('JcThread', jm_sleep, [send(l_keyActionScriptInputInterface, jm_getTime, [])])),
            for([local(l_index, bin(i, sub, alen(send(l_keyActionScriptInputInterface, jm_getKeyArray, [])), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
                if(send(l_keyActionScriptInputInterface, jm_isRelease, []), [
                    do(send(l_inputRobotInterface, jm_keyRelease, [idx(l_integer, l_index)]))], [])])], [
            for([local(l_index, 0)], cmp(lt, l_index, alen(send(l_keyActionScriptInputInterface, jm_getKeyArray, []))), [do(pre(l_index, i, 1))], [
                if(send(l_keyActionScriptInputInterface, jm_isPress, []), [
                    do(send(l_inputRobotInterface, jm_keyPress, [idx(l_integer, l_index)]))], []),
                do(scall('JcThread', jm_sleep, [send(l_keyActionScriptInputInterface, jm_getTime, [])])),
                if(send(l_keyActionScriptInputInterface, jm_isRelease, []), [
                    do(send(l_inputRobotInterface, jm_keyRelease, [idx(l_integer, l_index)]))], []),
                local(l_timeHelper, new('JcTimeDelayHelper', [send(l_keyActionScriptInputInterface, jm_getDelayBetweenKeys, [])])),
                local(l_toLong, 0),
                while(or(not(send(l_timeHelper, jm_isTimeTNT, [])), cmp(gt, l_toLong, 6000)), [
                    do(pre(l_toLong, i, 1)),
                    do(scall('JcThread', jm_sleep, [50]))])])])]).

