% Generated Code Do Not Modify

jclass('JcTestInputForMotionRectanglesResultsWorker', 'JObject', ['JcMotionRectanglesResultsListener'], [f_logUtil = null, f_commonStrings = null, f_index = 0, f_running = false, f_motionRectanglesVector = null], [], 'org.allbinary.media.image.comparison.motion', class).

jmethod('JcTestInputForMotionRectanglesResultsWorker', s, jclinit, [],
    [nop]).

    
jmethod('JcTestInputForMotionRectanglesResultsWorker', s, jnew, [],
    [ret(alloc('JcTestInputForMotionRectanglesResultsWorker', jinit_JcTestInputForMotionRectanglesResultsWorker, [], false))]).

jmethod('JcTestInputForMotionRectanglesResultsWorker', i, jinit_JcTestInputForMotionRectanglesResultsWorker, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_motionRectanglesVector), new('JcBasicArrayListD', []))]).

    
jmethod('JcTestInputForMotionRectanglesResultsWorker', i, jm_getMotionRectanglesVector, [],
    [nop,
        ret(fld(this, f_motionRectanglesVector))]).

    
jmethod('JcTestInputForMotionRectanglesResultsWorker', i, jm_onMotionRectanglesImageComparisonResultsEvent, [l_motionRectanglesImageComparisonResultsEvent],
    [nop,
        do(send(send(this, jm_getMotionRectanglesVector, []), jm_add, [send(l_motionRectanglesImageComparisonResultsEvent, jm_getMotionRectangles, [])])),
        do(send(this, jm_run, []))]).

    
jmethod('JcTestInputForMotionRectanglesResultsWorker', i, jm_onEvent, [l_allBinaryEventObject],
    [nop,
        do(send(this, jm_onMotionRectanglesImageComparisonResultsEvent, [l_allBinaryEventObject]))]).

    
jmethod('JcTestInputForMotionRectanglesResultsWorker', i, jm_isRunning, [],
    [nop,
        ret(fld(this, f_running))]).

    
jmethod('JcTestInputForMotionRectanglesResultsWorker', i, jm_setRunning, [l_running],
    [nop,
        set(fld(this, f_running), l_running)]).

    
jmethod('JcTestInputForMotionRectanglesResultsWorker', i, jm_run, [],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_RUN)])),
            do(send(this, jm_setRunning, [true])),
            local(l_timeHelper, new('JcTimeDelayHelper', [1000])),
            do(send(l_timeHelper, jm_setStartTimeTNT, [])),
            local(l_motionRectangles, send(send(this, jm_getMotionRectanglesVector, []), jm_get, [0])),
            local(l_motionRectangleVector, send(l_motionRectangles, jm_getVector, [])),
            if(cmp(gt, send(l_motionRectangleVector, jm_size, []), 0), [
                local(l_rectangle, send(l_motionRectangleVector, jm_get, [0])),
                local(l_robotHashtable, send(scall('JcInputRobotFactory', jm_getInstance, []), jm_get, [])),
                local(l_inputTypeNameArray, send(send(l_robotHashtable, jm_keySet, []), jm_toArray, [])),
                local(l_size, alen(l_inputTypeNameArray)),
                for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                    local(l_inputTypeNameString, idx(l_inputTypeNameArray, l_index)),
                    local(l_inputRobotInterface, send(l_robotHashtable, jm_get, [l_inputTypeNameString])),
                    do(send(l_inputRobotInterface, jm_mouseMoveToTarget, [l_rectangle])),
                    if(eq(send(send(l_inputRobotInterface, jm_getName, []), jm_compareTo, [sf('JcTempInputRobotNames', 'DX_NAME')]), 0), [
                        do(send(l_inputRobotInterface, jm_mousePress, [sf('JcInputEvent', 'BUTTON1_MASK')])),
                        do(scall('JcThread', jm_sleep, [300])),
                        do(send(l_inputRobotInterface, jm_mouseRelease, [sf('JcInputEvent', 'BUTTON1_MASK')])),
                        do(send(l_inputRobotInterface, jm_mousePress, [sf('JcInputEvent', 'BUTTON2_MASK')])),
                        do(scall('JcThread', jm_sleep, [300])),
                        do(send(l_inputRobotInterface, jm_mouseRelease, [sf('JcInputEvent', 'BUTTON2_MASK')])),
                        do(send(l_inputRobotInterface, jm_mousePress, [sf('JcInputEvent', 'BUTTON3_MASK')])),
                        do(scall('JcThread', jm_sleep, [300])),
                        do(send(l_inputRobotInterface, jm_mouseRelease, [sf('JcInputEvent', 'BUTTON3_MASK')])),
                        do(send(l_inputRobotInterface, jm_keyPress, [sf('JcKeyEvent', 'VK_1')])),
                        do(scall('JcThread', jm_sleep, [300])),
                        do(send(l_inputRobotInterface, jm_keyRelease, [sf('JcKeyEvent', 'VK_1')])),
                        do(send(l_inputRobotInterface, jm_keyPress, [sf('JcKeyEvent', 'VK_2')])),
                        do(scall('JcThread', jm_sleep, [300])),
                        do(send(l_inputRobotInterface, jm_keyRelease, [sf('JcKeyEvent', 'VK_2')])),
                        do(send(l_inputRobotInterface, jm_keyPress, [sf('JcKeyEvent', 'VK_3')])),
                        do(scall('JcThread', jm_sleep, [300])),
                        do(send(l_inputRobotInterface, jm_keyRelease, [sf('JcKeyEvent', 'VK_3')])),
                        do(send(l_inputRobotInterface, jm_keyPress, [sf('JcKeyEvent', 'VK_4')])),
                        do(scall('JcThread', jm_sleep, [300])),
                        do(send(l_inputRobotInterface, jm_keyRelease, [sf('JcKeyEvent', 'VK_4')])),
                        do(send(l_inputRobotInterface, jm_keyPress, [sf('JcKeyEvent', 'VK_F1')])),
                        do(scall('JcThread', jm_sleep, [300])),
                        do(send(l_inputRobotInterface, jm_keyRelease, [sf('JcKeyEvent', 'VK_F1')]))], [])])], []),
            do(pre(fld(this, f_index), l, 1)),
            do(send(send(this, jm_getMotionRectanglesVector, []), jm_remove, [l_motionRectangles])),
            do(send(fld(this, f_logUtil), jm_putF, [cat(str(fld(scall('JcCommonLabels', jm_getInstance, []), f_ELAPSED)), str(send(l_timeHelper, jm_getElapsedTNT, []))), this, fld(fld(this, f_commonStrings), f_RUN)])),
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_END), this, fld(fld(this, f_commonStrings), f_RUN)]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_RUN), l_e]))])], none)]).

