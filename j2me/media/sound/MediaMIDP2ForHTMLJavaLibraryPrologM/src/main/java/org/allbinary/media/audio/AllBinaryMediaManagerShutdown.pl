% Generated Code Do Not Modify

jclass('JcAllBinaryMediaManagerShutdown', 'JObject', [], [], ['instance' = null], 'org.allbinary.media.audio', class).

jmethod('JcAllBinaryMediaManagerShutdown', s, jclinit, [],
    [nop,
        set(sf('JcAllBinaryMediaManagerShutdown', 'instance'), new('JcAllBinaryMediaManagerShutdown', []))]).

jmethod('JcAllBinaryMediaManagerShutdown', s, jnew, [],
    [ret(alloc('JcAllBinaryMediaManagerShutdown', jinit_JcAllBinaryMediaManagerShutdown, [], false))]).

jmethod('JcAllBinaryMediaManagerShutdown', i, jinit_JcAllBinaryMediaManagerShutdown, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcAllBinaryMediaManagerShutdown', s, jm_shutdown, [l_soundsFactoryInterface],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        do(send(l_logUtil, jm_putF, [fld(l_commonStrings, f_START), sf('JcAllBinaryMediaManagerShutdown', 'instance'), "shutdown"])),
        do(scall('JcAllBinaryMediaManager', jm_shutdown, [l_soundsFactoryInterface]))]).

