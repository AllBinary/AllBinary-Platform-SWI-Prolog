% Generated Code Do Not Modify

jclass('JcAcceptableResponseUtil', 'JObject', [], [f_candidateVector = null, f_tagNameVector = null], ['instance' = null], 'org.allbinary.logic.communication.http', class).

jmethod('JcAcceptableResponseUtil', s, jclinit, [],
    [nop,
        set(sf('JcAcceptableResponseUtil', 'instance'), new('JcAcceptableResponseUtil', [])),
        do(scall('JcAcceptableResponseUtil', jclinitBlock1, []))]).

jmethod('JcAcceptableResponseUtil', s, jnew, [],
    [ret(alloc('JcAcceptableResponseUtil', jinit_JcAcceptableResponseUtil, [], false))]).

jmethod('JcAcceptableResponseUtil', i, jinit_JcAcceptableResponseUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_candidateVector), new('JcBasicArrayListD', [])),
        set(fld(this, f_tagNameVector), new('JcBasicArrayListD', []))]).

    
jmethod('JcAcceptableResponseUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAcceptableResponseUtil', 'instance'))]).

    
jmethod('JcAcceptableResponseUtil', s, jclinitBlock1, [],
    [nop,
        do(send(scall('JcTsUtil', jm_getInstance, []), jm_hashCode, [fld(scall('JcAcceptableResponseFactory', jm_getInstance, []), f_HTML)]))]).

    
jmethod('JcAcceptableResponseUtil', i, jm_get, [l_index],
    [nop,
        ret(send(fld(this, f_candidateVector), jm_get, [l_index]))]).

    
jmethod('JcAcceptableResponseUtil', i, jm_getTagName, [l_index],
    [nop,
        ret(send(fld(this, f_tagNameVector), jm_get, [l_index]))]).

    
jmethod('JcAcceptableResponseUtil', i, jm_size, [],
    [nop,
        ret(send(fld(this, f_candidateVector), jm_size, []))]).

