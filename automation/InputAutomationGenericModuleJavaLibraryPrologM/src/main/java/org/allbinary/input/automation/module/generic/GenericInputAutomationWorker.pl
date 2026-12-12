% Generated Code Do Not Modify

jclass('JcGenericInputAutomationWorker', 'JcAbstractInputAutomationWorker', [], [f_logUtil_GenericInputAutomationWorker = null, f_PROCESS_DATA_WORKER_RESULTS = null, f_lastFrame = null, f_frame = null, f_genericProfile = null], [], 'org.allbinary.input.automation.module.generic', class).

jmethod('JcGenericInputAutomationWorker', s, jclinit, [],
    [nop,
        do(scall('JcAbstractInputAutomationWorker', jclinit, []))]).

    
jmethod('JcGenericInputAutomationWorker', s, jnew, [l_inputAutomationActionInterface, l_genericProfile, l_motionRectangleConstraintsInterface, l_imageComparatorConstraintsInterface],
    [ret(alloc('JcGenericInputAutomationWorker', jinit_JcGenericInputAutomationWorker, [l_inputAutomationActionInterface, l_genericProfile, l_motionRectangleConstraintsInterface, l_imageComparatorConstraintsInterface], false))]).

jmethod('JcGenericInputAutomationWorker', i, jinit_JcGenericInputAutomationWorker, [l_inputAutomationActionInterface, l_genericProfile, l_motionRectangleConstraintsInterface, l_imageComparatorConstraintsInterface],
    [nop,
        do(nv(this, 'JcAbstractInputAutomationWorker', jinit_JcAbstractInputAutomationWorker, [l_inputAutomationActionInterface])),
        set(fld(this, f_logUtil_GenericInputAutomationWorker), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_PROCESS_DATA_WORKER_RESULTS), "processDataWorkerResults"),
        set(fld(this, f_lastFrame), neg(i, 1)),
        do(send(fld(this, f_logUtil_GenericInputAutomationWorker), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
        do(send(this, jm_setCaptureWorker, [scall('JcGenericProfileCaptureWorkerFactory', jm_getInstance, [l_genericProfile])])),
        do(send(this, jm_setInputAutomationActionInterface, [l_inputAutomationActionInterface])),
        do(send(this, jm_setImageComparisonWorker, [new('JcImageComparisonWorker', [l_imageComparatorConstraintsInterface])])),
        do(send(this, jm_setMotionRectanglesWorker, [new('JcMotionRectanglesWorker', [l_motionRectangleConstraintsInterface])])),
        do(send(this, jm_setGenericProfile, [l_genericProfile])),
        local(l_vector, send(send(this, jm_getGenericProfile, []), jm_getGenericProfileDataWorkerTypeVector, [])),
        local(l_size, send(l_vector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_genericProfileDataWorkerType, send(l_vector, jm_get, [l_index])),
            do(send(fld(this, f_logUtil_GenericInputAutomationWorker), jm_putF, [cat(str("Adding Listener: "), str(l_genericProfileDataWorkerType)), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
            if(eq(l_genericProfileDataWorkerType, sf('JcGenericProfileDataWorkerType', 'COMPARISON')), [
                do(send(send(this, jm_getCaptureWorker, []), jm_addListenerInterface, [send(this, jm_getImageComparisonWorker, [])]))], [
                if(eq(l_genericProfileDataWorkerType, sf('JcGenericProfileDataWorkerType', 'MOTION')), [
                do(send(send(this, jm_getImageComparisonWorker, []), jm_addListenerInterface, [send(this, jm_getMotionRectanglesWorker, [])]))], [])])])]).

    
jmethod('JcGenericInputAutomationWorker', i, jm_processDataWorkerResults, [],
    [nop,
        do(send(fld(this, f_logUtil_GenericInputAutomationWorker), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(this, f_PROCESS_DATA_WORKER_RESULTS)])),
        do(send(this, jm_waitForDataWorkers, [])),
        local(l_cacheInterface, scall('JcCapturedBufferedImagesCacheSingleton', jm_getInstance, [])),
        local(l_keyArray, send(send(l_cacheInterface, jm_keySet, []), jm_toArray, [])),
        if(cmp(gt, alen(l_keyArray), 0), [
            do(send(fld(this, f_logUtil_GenericInputAutomationWorker), jm_putF, ["Image Available", this, fld(this, f_PROCESS_DATA_WORKER_RESULTS)])),
            do(send(this, jm_setFrame, [idx(l_keyArray, bin(i, sub, alen(l_keyArray), 1))])),
            if(cmp(gt, send(this, jm_getFrame, []), fld(this, f_lastFrame)), [
                do(send(fld(this, f_logUtil_GenericInputAutomationWorker), jm_putF, [cat(str("Processing new frame: "), str(send(this, jm_getFrame, []))), this, fld(this, f_PROCESS_DATA_WORKER_RESULTS)])),
                local(l_hashMap, send(send(send(this, jm_getGenericProfile, []), jm_getGenericProfileActions, []), jm_getHashMap, [])),
                local(l_set, send(l_hashMap, jm_keySet, [])),
                do(send(fld(this, f_logUtil_GenericInputAutomationWorker), jm_putF, [cat(str(cat(str("Processing "), str(send(l_set, jm_size, [])))), str("Actions")), this, fld(this, f_PROCESS_DATA_WORKER_RESULTS)])),
                local(l_actionNameArray, send(l_set, jm_toArray, [])),
                local(l_size, alen(l_actionNameArray)),
                for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                    local(l_actionNameString, idx(l_actionNameArray, l_index)),
                    do(send(fld(this, f_logUtil_GenericInputAutomationWorker), jm_putF, [cat(str("Processing Action: "), str(l_actionNameString)), this, fld(this, f_PROCESS_DATA_WORKER_RESULTS)])),
                    local(l_genericProfileAction, send(l_hashMap, jm_get, [l_actionNameString])),
                    local(l_genericProfileActionScript, send(l_genericProfileAction, jm_getGenericProfileActionScript, [])),
                    local(l_vector, send(l_genericProfileActionScript, jm_getProfileActionConditionInterfaceVector, [])),
                    do(scall('JcCaptureWorkerUtil', jm_processProfileActionConditions, [l_vector, send(this, jm_getFrame, [])]))]),
                set(fld(this, f_lastFrame), send(this, jm_getFrame, []))], [])], [
            do(send(fld(this, f_logUtil_GenericInputAutomationWorker), jm_putF, ["Image Not Available", this, fld(this, f_PROCESS_DATA_WORKER_RESULTS)]))])]).

    
jmethod('JcGenericInputAutomationWorker', i, jm_process, [],
    [nop,
        do(send(fld(this, f_logUtil_GenericInputAutomationWorker), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_PROCESS)])),
        do(send(this, jm_startDataWorkers, [])),
        do(send(this, jm_processDataWorkerResults, []))]).

    
jmethod('JcGenericInputAutomationWorker', i, jm_getGenericProfile, [],
    [nop,
        ret(fld(this, f_genericProfile))]).

    
jmethod('JcGenericInputAutomationWorker', i, jm_setGenericProfile, [l_genericProfile],
    [nop,
        set(fld(this, f_genericProfile), l_genericProfile)]).

    
jmethod('JcGenericInputAutomationWorker', i, jm_getFrame, [],
    [nop,
        ret(fld(this, f_frame))]).

    
jmethod('JcGenericInputAutomationWorker', i, jm_setFrame, [l_frame],
    [nop,
        set(fld(this, f_frame), l_frame)]).

