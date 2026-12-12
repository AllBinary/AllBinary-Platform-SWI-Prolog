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

    
jmethod('JcTsUtil', i, jm_getRecord, [l_anyType, l_recordId],
    [nop,
        local(l_recordStore, l_anyType),
        local(l_data, null),
        block([do(this), 
            set(l_data, newarr([send(l_recordStore, jm_getRecordSize, [l_recordId])], 0)),
            do(send(l_recordStore, jm_getRecord, [l_recordId, l_data, 0]))]),
        ret(cond(cmp(lt, alen(l_data), 1), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_BYTE_ARRAY), l_data))]).

    
jmethod('JcTsUtil', i, jm_compareTo, [l_a, l_b],
    [nop,
        ret(send(l_a, jm_compareTo, [l_b]))]).

    
jmethod('JcTsUtil', i, jm_equalIgnoreCase, [l_a, l_b],
    [nop,
        ret(send(l_a, jm_equalsIgnoreCase, [l_b]))]).

    
jmethod('JcTsUtil', i, jm_equalsNotstring, [l_anyType, l_object2],
    [nop,
        ret(send(l_anyType, jm_equals, [l_object2]))]).

    
jmethod('JcTsUtil', i, jm_getClassClassLoader, [l_anyType],
    [nop,
        ret(send(send(l_anyType, jm_getClass, []), jm_getClassLoader, []))]).

    
jmethod('JcTsUtil', i, jm_toNumberFromChar, [l_value],
    [nop,
        ret(conv(i, l_value))]).

    
jmethod('JcTsUtil', i, jm_toNumber, [l_value],
    [nop,
        ret(l_value)]).

    
jmethod('JcTsUtil', i, jm_getByteArray, [l_string],
    [nop,
        ret(send(l_string, jm_getBytes, []))]).

    
jmethod('JcTsUtil', i, jm_isItemListener, [l_owner],
    [nop,
        if(inst(l_owner, 'JcForm'), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcTsUtil', i, jm_gc, [],
    [nop,
        do(scall('JcSystem', jm_gc, []))]).

