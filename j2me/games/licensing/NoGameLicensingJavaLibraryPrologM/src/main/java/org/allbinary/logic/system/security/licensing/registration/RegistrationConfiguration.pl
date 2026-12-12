% Generated Code Do Not Modify

jclass('JcRegistrationConfiguration', 'JObject', [], [f_registrationCode = null, f_NAME = null], ['SINGLETON' = null], 'org.allbinary.logic.system.security.licensing.registration', class).

jmethod('JcRegistrationConfiguration', s, jclinit, [],
    [nop,
        set(sf('JcRegistrationConfiguration', 'SINGLETON'), new('JcRegistrationConfiguration', []))]).

    
jmethod('JcRegistrationConfiguration', s, jnew, [],
    [ret(alloc('JcRegistrationConfiguration', jinit_JcRegistrationConfiguration, [], false))]).

jmethod('JcRegistrationConfiguration', i, jinit_JcRegistrationConfiguration, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_registrationCode), "No Registration Code"),
        set(fld(this, f_NAME), "registrationid")]).

    
jmethod('JcRegistrationConfiguration', s, jm_getInstance, [],
    [nop,
        ret(sf('JcRegistrationConfiguration', 'SINGLETON'))]).

    
jmethod('JcRegistrationConfiguration', i, jm_read, [],
    [nop]).

    
jmethod('JcRegistrationConfiguration', i, jm_write, [],
    [nop]).

    
jmethod('JcRegistrationConfiguration', i, jm_toString, [],
    [nop,
        ret(send(send(send(new('JcStringMaker', []), jm_append, ["Registration Code: "]), jm_append, [send(this, jm_getRegistrationCode, [])]), jm_toString, []))]).

    
jmethod('JcRegistrationConfiguration', i, jm_setRegistrationCode, [l_registrationCode],
    [nop,
        set(fld(this, f_registrationCode), l_registrationCode)]).

    
jmethod('JcRegistrationConfiguration', i, jm_getRegistrationCode, [],
    [nop,
        ret(fld(this, f_registrationCode))]).

