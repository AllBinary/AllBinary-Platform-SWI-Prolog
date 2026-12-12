% Generated Code Do Not Modify

jclass('JcLicenseUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary.logic.system.security.licensing', class).

jmethod('JcLicenseUtil', s, jclinit, [],
    [nop,
        set(sf('JcLicenseUtil', 'instance'), new('JcLicenseUtil', []))]).

jmethod('JcLicenseUtil', s, jnew, [],
    [ret(alloc('JcLicenseUtil', jinit_JcLicenseUtil, [], false))]).

jmethod('JcLicenseUtil', i, jinit_JcLicenseUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcLicenseUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLicenseUtil', 'instance'))]).

    
jmethod('JcLicenseUtil', i, jm_init, [],
    [nop]).

    
jmethod('JcLicenseUtil', i, jm_isRunning, [],
    [nop,
        ret(false)]).

    
jmethod('JcLicenseUtil', i, jm_setRunning, [l_running],
    [nop]).

    
jmethod('JcLicenseUtil', i, jm_shouldWait, [l_commandListener],
    [nop,
        ret(send(this, jm_isRunning, []))]).

