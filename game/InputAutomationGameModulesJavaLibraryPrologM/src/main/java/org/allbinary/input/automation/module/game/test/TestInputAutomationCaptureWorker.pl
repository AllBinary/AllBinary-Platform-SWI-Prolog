% Generated Code Do Not Modify

jclass('JcTestInputAutomationCaptureWorker', 'JcAbstractInputAutomationWorker', [], [f_logUtil_TestInputAutomationCaptureWorker = null, f_genericProfileActions = null, f_MESSAGE = null, f_PROCESS_DATA_WORKER_RESULTS = null, f_IMAGE_AVAILABLE_SO_PROCESSING = null, f_IMAGE_NOT_AVAILABLE = null], [], 'org.allbinary.input.automation.module.game.test', class).

jmethod('JcTestInputAutomationCaptureWorker', s, jclinit, [],
    [nop,
        do(scall('JcAbstractInputAutomationWorker', jclinit, []))]).

    
jmethod('JcTestInputAutomationCaptureWorker', s, jnew, [l_inputAutomationActionInterface, l_genericProfileActions, l_imageComparatorConstraintsInterface, l_motionRectangleConstraintsInterface],
    [ret(alloc('JcTestInputAutomationCaptureWorker', jinit_JcTestInputAutomationCaptureWorker, [l_inputAutomationActionInterface, l_genericProfileActions, l_imageComparatorConstraintsInterface, l_motionRectangleConstraintsInterface], false))]).

jmethod('JcTestInputAutomationCaptureWorker', i, jinit_JcTestInputAutomationCaptureWorker, [l_inputAutomationActionInterface, l_genericProfileActions, l_imageComparatorConstraintsInterface, l_motionRectangleConstraintsInterface],
    [nop,
        do(nv(this, 'JcAbstractInputAutomationWorker', jinit_JcAbstractInputAutomationWorker, [l_inputAutomationActionInterface])),
        set(fld(this, f_logUtil_TestInputAutomationCaptureWorker), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_MESSAGE), "GenericInputAutomationCaptureWorker"),
        set(fld(this, f_PROCESS_DATA_WORKER_RESULTS), "processDataWorkerResults"),
        set(fld(this, f_IMAGE_AVAILABLE_SO_PROCESSING), "Image Available so processing"),
        set(fld(this, f_IMAGE_NOT_AVAILABLE), "Image Not Available"),
        do(send(fld(this, f_logUtil_TestInputAutomationCaptureWorker), jm_putF, [fld(this, f_MESSAGE), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
        do(send(this, jm_setGenericProfileActions, [l_genericProfileActions]))]).

    
jmethod('JcTestInputAutomationCaptureWorker', i, jm_processDataWorkerResults, [],
    [nop,
        local(l_cacheInterface, scall('JcCapturedBufferedImagesCacheSingleton', jm_getInstance, [])),
        if(cmp(gt, send(send(l_cacheInterface, jm_keySet, []), jm_size, []), 0), [
            do(send(fld(this, f_logUtil_TestInputAutomationCaptureWorker), jm_putF, [fld(this, f_IMAGE_AVAILABLE_SO_PROCESSING), this, fld(this, f_PROCESS_DATA_WORKER_RESULTS)])),
            local(l_anyType, idx(send(send(l_cacheInterface, jm_keySet, []), jm_toArray, []), 0)),
            local(l_hashMap, send(send(this, jm_getGenericProfileActions, []), jm_getHashMap, [])),
            local(l_set, send(l_hashMap, jm_keySet, [])),
            local(l_actionNameArray, send(l_set, jm_toArray, [])),
            local(l_size, alen(l_actionNameArray)),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_actionNameString, idx(l_actionNameArray, l_index)),
                local(l_genericProfileAction, send(l_hashMap, jm_get, [l_actionNameString])),
                local(l_genericProfileActionScript, send(l_genericProfileAction, jm_getGenericProfileActionScript, [])),
                local(l_vector, send(l_genericProfileActionScript, jm_getProfileActionConditionInterfaceVector, []))]),
            do(send(l_cacheInterface, jm_get, [l_anyType]))], [
            do(send(fld(this, f_logUtil_TestInputAutomationCaptureWorker), jm_putF, [fld(this, f_IMAGE_NOT_AVAILABLE), this, fld(this, f_PROCESS_DATA_WORKER_RESULTS)]))])]).

    
jmethod('JcTestInputAutomationCaptureWorker', i, jm_process, [],
    [nop,
        do(send(fld(this, f_logUtil_TestInputAutomationCaptureWorker), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_PROCESS)])),
        do(send(this, jm_startDataWorkers, [])),
        do(send(this, jm_processDataWorkerResults, []))]).

    
jmethod('JcTestInputAutomationCaptureWorker', i, jm_getGenericProfileActions, [],
    [nop,
        ret(fld(this, f_genericProfileActions))]).

    
jmethod('JcTestInputAutomationCaptureWorker', i, jm_setGenericProfileActions, [l_genericProfileActions],
    [nop,
        set(fld(this, f_genericProfileActions), l_genericProfileActions)]).

