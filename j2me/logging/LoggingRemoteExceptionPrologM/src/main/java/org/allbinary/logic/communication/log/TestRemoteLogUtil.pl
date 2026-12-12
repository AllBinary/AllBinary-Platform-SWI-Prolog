% Generated Code Do Not Modify

jclass('JcTestRemoteLogUtil', 'JObject', [], [], ['PATH' = null], 'org.allbinary.logic.communication.log', class).

jmethod('JcTestRemoteLogUtil', s, jclinit, [],
    [nop,
        set(sf('JcTestRemoteLogUtil', 'PATH'), jesc("G:\\\\mnt\\\\bc\\\\mydev\\\\work\\\\allbinary_src\\\\licensing\\\\data\\\\"))]).

    
jmethod('JcTestRemoteLogUtil', s, jnew, [],
    [ret(alloc('JcTestRemoteLogUtil', jinit_JcTestRemoteLogUtil, [], false))]).

jmethod('JcTestRemoteLogUtil', i, jinit_JcTestRemoteLogUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        do(send(scall('JcGlobals', jm_getInstance, []), jm_init, [send(send(this, jm_getClass, []), jm_getClassLoader, []), sf('JcTestRemoteLogUtil', 'PATH')])),
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), "Test", "TestClass", new('JcException', ["Pretend Exception"])]))]).

    
jmethod('JcTestRemoteLogUtil', s, jm_main, [l_args],
    [nop,
        do(new('JcTestRemoteLogUtil', []))]).

