% Generated Code Do Not Modify

jclass('JcCryptServiceFactory', 'JObject', ['JcServiceFactory'], [f_logUtil = null, f_commonStrings = null, f_cryptService = null], [], 'org.allbinary.bundle.logic.system.loader', class).

jmethod('JcCryptServiceFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcCryptServiceFactory', s, jnew, [],
    [ret(alloc('JcCryptServiceFactory', jinit_JcCryptServiceFactory, [], false))]).

jmethod('JcCryptServiceFactory', i, jinit_JcCryptServiceFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_cryptService), new('JcCryptService', []))]).

    
jmethod('JcCryptServiceFactory', i, jm_getService, [l_bundle, l_registration],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "getService"])),
        ret(fld(this, f_cryptService))]).

    
jmethod('JcCryptServiceFactory', i, jm_ungetService, [l_bundle, l_registration, l_service],
    [nop]).

