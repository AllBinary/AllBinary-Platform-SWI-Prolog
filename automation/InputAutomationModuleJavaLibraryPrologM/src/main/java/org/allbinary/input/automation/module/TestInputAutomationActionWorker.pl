% Generated Code Do Not Modify

jclass('JcTestInputAutomationActionWorker', 'JcAbstractInputAutomationWorker', [], [f_logUtil_TestInputAutomationActionWorker = null, f_sleep = 0], [], 'org.allbinary.input.automation.module', class).

jmethod('JcTestInputAutomationActionWorker', s, jclinit, [],
    [nop,
        do(scall('JcAbstractInputAutomationWorker', jclinit, []))]).

    
jmethod('JcTestInputAutomationActionWorker', s, jnew, [l_sleep, l_inputAutomationActionInterface, l_imageComparatorConstraintsInterface, l_motionRectangleConstraintsInterface],
    [ret(alloc('JcTestInputAutomationActionWorker', jinit_JcTestInputAutomationActionWorker, [l_sleep, l_inputAutomationActionInterface, l_imageComparatorConstraintsInterface, l_motionRectangleConstraintsInterface], false))]).

jmethod('JcTestInputAutomationActionWorker', i, jinit_JcTestInputAutomationActionWorker, [l_sleep, l_inputAutomationActionInterface, l_imageComparatorConstraintsInterface, l_motionRectangleConstraintsInterface],
    [nop,
        do(nv(this, 'JcAbstractInputAutomationWorker', jinit_JcAbstractInputAutomationWorker, [l_inputAutomationActionInterface])),
        set(fld(this, f_logUtil_TestInputAutomationActionWorker), scall('JcLogUtil', jm_getInstance, [])),
        do(send(fld(this, f_logUtil_TestInputAutomationActionWorker), jm_putF, ["BasicTestAttackWorder", this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
        set(fld(this, f_sleep), l_sleep)]).

    
jmethod('JcTestInputAutomationActionWorker', i, jm_processBetweenWorkers, [],
    [nop,
        do(scall('JcThread', jm_sleep, [2000]))]).

    
jmethod('JcTestInputAutomationActionWorker', i, jm_process, [],
    [nop,
        do(send(fld(this, f_logUtil_TestInputAutomationActionWorker), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_PROCESS)])),
        local(l_hashtable, send(scall('JcInputRobotFactory', jm_getInstance, []), jm_get, [])),
        local(l_set, send(l_hashtable, jm_keySet, [])),
        local(l_inputTypeNameArray, send(l_set, jm_toArray, [])),
        local(l_size, alen(l_inputTypeNameArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_inputTypeNameString, idx(l_inputTypeNameArray, l_index)),
            local(l_robot, send(l_hashtable, jm_get, [l_inputTypeNameString])),
            if(cmp(gt, fld(this, f_sleep), 0), [
                do(scall('JcThread', jm_sleep, [fld(this, f_sleep)]))], [])])]).

