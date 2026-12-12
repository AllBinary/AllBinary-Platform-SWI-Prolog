% Generated Code Do Not Modify

jclass('JcSavedCaptureGenericProfileDataWorkerType', 'JcGenericProfileDataWorkerType', [], [f_path = null, f_lastFrame = 0], ['SAVED_CAPTURE' = null], 'org.allbinary.input.automation.module.generic.configuration.profile', class).

jmethod('JcSavedCaptureGenericProfileDataWorkerType', s, jclinit, [],
    [nop,
        do(scall('JcGenericProfileDataWorkerType', jclinit, [])),
        set(sf('JcSavedCaptureGenericProfileDataWorkerType', 'SAVED_CAPTURE'), new('JcSavedCaptureGenericProfileDataWorkerType', [cat(str("Saved "), str(send(sf('JcInputImageType', 'CAPTURE'), jm_getName, []))), jesc("c:\\\\share\\\\captures\\\\2\\\\"), 100]))]).

    
jmethod('JcSavedCaptureGenericProfileDataWorkerType', s, jnew, [l_name, l_path, l_lastFrame],
    [ret(alloc('JcSavedCaptureGenericProfileDataWorkerType', jinit_JcSavedCaptureGenericProfileDataWorkerType, [l_name, l_path, l_lastFrame], false))]).

jmethod('JcSavedCaptureGenericProfileDataWorkerType', i, jinit_JcSavedCaptureGenericProfileDataWorkerType, [l_name, l_path, l_lastFrame],
    [nop,
        do(nv(this, 'JcGenericProfileDataWorkerType', jinit_JcGenericProfileDataWorkerType, [l_name])),
        do(send(this, jm_setPath, [l_path])),
        do(send(this, jm_setLastFrame, [l_lastFrame]))]).

    
jmethod('JcSavedCaptureGenericProfileDataWorkerType', i, jm_getPath, [],
    [nop,
        ret(fld(this, f_path))]).

    
jmethod('JcSavedCaptureGenericProfileDataWorkerType', i, jm_setPath, [l_path],
    [nop,
        set(fld(this, f_path), l_path)]).

    
jmethod('JcSavedCaptureGenericProfileDataWorkerType', i, jm_getLastFrame, [],
    [nop,
        ret(fld(this, f_lastFrame))]).

    
jmethod('JcSavedCaptureGenericProfileDataWorkerType', i, jm_setLastFrame, [l_lastFrame],
    [nop,
        set(fld(this, f_lastFrame), l_lastFrame)]).

