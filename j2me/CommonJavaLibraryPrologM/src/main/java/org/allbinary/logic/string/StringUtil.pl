% Generated Code Do Not Modify

jclass('JcStringUtil', 'JObject', [], [f_INIT_STRING = null, f_NULL_STRING = null, f_EMPTY_STRING = null, f_ONE_EMPTY_STRING_ARRAY = null, f_ONE_EMPTY_STRING_ARRAY_OF_ARRAYS = null, f_stringArray = null], ['instance' = null], 'org.allbinary.logic.string', class).

jmethod('JcStringUtil', s, jclinit, [],
    [nop,
        set(sf('JcStringUtil', 'instance'), new('JcStringUtil', []))]).

    
jmethod('JcStringUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcStringUtil', 'instance'))]).

    
jmethod('JcStringUtil', s, jnew, [],
    [ret(alloc('JcStringUtil', jinit_JcStringUtil, [], false))]).

jmethod('JcStringUtil', i, jinit_JcStringUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_INIT_STRING), rt(newString, [""])),
        set(fld(this, f_NULL_STRING), "null"),
        set(fld(this, f_EMPTY_STRING), ""),
        set(fld(this, f_ONE_EMPTY_STRING_ARRAY), arr([fld(this, f_EMPTY_STRING)])),
        set(fld(this, f_ONE_EMPTY_STRING_ARRAY_OF_ARRAYS), newarr([0, 0], null)),
        set(fld(this, f_stringArray), newarr([0], null))]).

    
jmethod('JcStringUtil', i, jm_getNonNull, [l_string],
    [nop,
        ret(l_string)]).

    
jmethod('JcStringUtil', i, jm_getArrayInstance, [],
    [nop,
        ret(fld(this, f_stringArray))]).

    
jmethod('JcStringUtil', i, jm_count, [l_string, l_aChar],
    [nop,
        local(l_count, 0),
        local(l_size, send(l_string, jm_length, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            if(eq(send(l_string, jm_charAt, [l_index]), l_aChar), [
                do(pre(l_count, i, 1))], [])]),
        ret(l_count)]).

    
jmethod('JcStringUtil', i, jm_toString, [l_anyType],
    [nop,
        if(ne(l_anyType, null), [
            ret(send(l_anyType, jm_toString, []))], [
            ret(fld(this, f_NULL_STRING))])]).

