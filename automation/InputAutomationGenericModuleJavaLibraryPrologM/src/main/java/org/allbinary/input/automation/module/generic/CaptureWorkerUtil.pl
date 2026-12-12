% Generated Code Do Not Modify

jclass('JcCaptureWorkerUtil', 'JObject', [], [f_logUtil = null], [], 'org.allbinary.input.automation.module.generic', class).

jmethod('JcCaptureWorkerUtil', s, jclinit, [],
    [nop]).

    
jmethod('JcCaptureWorkerUtil', s, jnew, [],
    [ret(alloc('JcCaptureWorkerUtil', jinit_JcCaptureWorkerUtil, [], false))]).

jmethod('JcCaptureWorkerUtil', i, jinit_JcCaptureWorkerUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcCaptureWorkerUtil', s, jm_processProfileActionConditions, [l_vector, l_frame],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        do(send(l_logUtil, jm_putF, [fld(l_commonStrings, f_START), "CaptureWorkerUtil", "processProfileActionConditions"])),
        local(l_size, send(l_vector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_profileActionConditionInterface, send(l_vector, jm_get, [l_index])),
            if(send(l_profileActionConditionInterface, jm_shouldProcess, [l_frame]), [
                do(send(l_profileActionConditionInterface, jm_process, [l_frame]))], [])])]).

