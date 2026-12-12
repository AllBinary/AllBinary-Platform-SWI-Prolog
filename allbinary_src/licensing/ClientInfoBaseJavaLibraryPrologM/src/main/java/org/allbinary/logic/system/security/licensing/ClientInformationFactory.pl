% Generated Code Do Not Modify

jclass('JcClientInformationFactory', 'JObject', [], [], [], 'org.allbinary.logic.system.security.licensing', class).

jmethod('JcClientInformationFactory', s, jclinit, [],
    [nop]).

jmethod('JcClientInformationFactory', s, jnew, [],
    [ret(alloc('JcClientInformationFactory', jinit_JcClientInformationFactory, [], false))]).

jmethod('JcClientInformationFactory', i, jinit_JcClientInformationFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcClientInformationFactory', i, jm_getInstance, [],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        do(send(l_logUtil, jm_putF, [fld(l_commonStrings, f_NOT_IMPLEMENTED), this, fld(l_commonStrings, f_GET_INSTANCE)])),
        local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
        ret(new('JcClientInformation', [fld(l_stringUtil, f_NULL_STRING), fld(l_stringUtil, f_NULL_STRING), fld(l_stringUtil, f_NULL_STRING), fld(l_stringUtil, f_NULL_STRING)]))]).

