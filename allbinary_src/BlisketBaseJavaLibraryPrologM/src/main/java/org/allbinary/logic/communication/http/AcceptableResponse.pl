% Generated Code Do Not Modify

jclass('JcAcceptableResponse', 'JObject', [], [f_logUtil = null, f_commonStrings = null], [], 'org.allbinary.logic.communication.http', class).

jmethod('JcAcceptableResponse', s, jclinit, [],
    [nop]).

    
jmethod('JcAcceptableResponse', s, jnew, [l_candidate, l_tagName, l_index],
    [ret(alloc('JcAcceptableResponse', jinit_JcAcceptableResponse, [l_candidate, l_tagName, l_index], false))]).

jmethod('JcAcceptableResponse', i, jinit_JcAcceptableResponse, [l_candidate, l_tagName, l_index],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        do(send(fld(this, f_logUtil), jm_putF, [l_tagName, this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
        local(l_acceptableResponseUtil, scall('JcAcceptableResponseUtil', jm_getInstance, [])),
        do(send(fld(l_acceptableResponseUtil, f_candidateVector), jm_addAt, [l_index, l_candidate])),
        do(send(fld(l_acceptableResponseUtil, f_tagNameVector), jm_addAt, [l_index, l_tagName]))]).

