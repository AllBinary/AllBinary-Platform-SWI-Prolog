% Generated Code Do Not Modify

jclass('JcPropertyInitUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary.logic', class).

jmethod('JcPropertyInitUtil', s, jclinit, [],
    [nop,
        set(sf('JcPropertyInitUtil', 'instance'), new('JcPropertyInitUtil', []))]).

jmethod('JcPropertyInitUtil', s, jnew, [],
    [ret(alloc('JcPropertyInitUtil', jinit_JcPropertyInitUtil, [], false))]).

jmethod('JcPropertyInitUtil', i, jinit_JcPropertyInitUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcPropertyInitUtil', s, jm_getInstance, [l_value],
    [nop,
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        do(send(l_logUtil, jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["PropertyInitUtil: "]), jm_appendint, [l_value]), jm_toString, []), l_logUtil, fld(l_commonStrings, f_CONSTRUCTOR)])),
        ret(sf('JcPropertyInitUtil', 'instance'))]).

