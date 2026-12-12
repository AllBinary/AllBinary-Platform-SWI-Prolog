% Generated Code Do Not Modify

jclass('JcTsUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary', class).

jmethod('JcTsUtil', s, jclinit, [],
    [nop,
        set(sf('JcTsUtil', 'instance'), new('JcTsUtil', []))]).

jmethod('JcTsUtil', s, jnew, [],
    [ret(alloc('JcTsUtil', jinit_JcTsUtil, [], false))]).

jmethod('JcTsUtil', i, jinit_JcTsUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcTsUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTsUtil', 'instance'))]).

    
jmethod('JcTsUtil', i, jm_longBitsToDouble, [l_bits],
    [nop,
        ret(scall('JcDouble', jm_longBitsToDouble, [l_bits]))]).

    
jmethod('JcTsUtil', i, jm_intBitsToFloat, [l_bits],
    [nop,
        ret(scall('JcFloat', jm_intBitsToFloat, [l_bits]))]).

    
jmethod('JcTsUtil', i, jm_hashCode, [l_anyType],
    [nop,
        ret(send(l_anyType, jm_hashCode, []))]).

    
jmethod('JcTsUtil', i, jm_waitFor, [l_any, l_timeoutMillis],
    [nop,
        local(l_anyType, l_any),
        do(send(l_anyType, jm_wait, [l_timeoutMillis]))]).

    
jmethod('JcTsUtil', i, jm_compareTo, [l_a, l_b],
    [nop,
        ret(send(l_a, jm_compareTo, [l_b]))]).

