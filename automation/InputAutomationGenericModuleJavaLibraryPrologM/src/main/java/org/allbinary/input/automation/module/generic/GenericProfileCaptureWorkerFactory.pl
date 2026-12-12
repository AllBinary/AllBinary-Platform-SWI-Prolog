% Generated Code Do Not Modify

jclass('JcGenericProfileCaptureWorkerFactory', 'JObject', [], [], [], 'org.allbinary.input.automation.module.generic', class).

jmethod('JcGenericProfileCaptureWorkerFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcGenericProfileCaptureWorkerFactory', s, jnew, [],
    [ret(alloc('JcGenericProfileCaptureWorkerFactory', jinit_JcGenericProfileCaptureWorkerFactory, [], false))]).

jmethod('JcGenericProfileCaptureWorkerFactory', i, jinit_JcGenericProfileCaptureWorkerFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcGenericProfileCaptureWorkerFactory', s, jm_getInstance, [l_genericProfile],
    [nop,
        local(l_vector, send(l_genericProfile, jm_getGenericProfileDataWorkerTypeVector, [])),
        local(l_size, send(l_vector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_genericProfileDataWorkerType, send(l_vector, jm_get, [l_index])),
            if(eq(l_genericProfileDataWorkerType, sf('JcGenericProfileDataWorkerType', 'SCREEN_CAPTURE')), [
                ret(new('JcScreenCaptureImagesWorker', []))], [
                if(eq(l_genericProfileDataWorkerType, sf('JcGenericProfileDataWorkerType', 'SAVED_CAPTURE')), [
                ret(new('JcSavedCaptureImagesWorker', [l_genericProfileDataWorkerType]))], [])])]),
        throw(new('JcException', ["No CaptureWorkerInterface specified in GenericProfile"]))]).

