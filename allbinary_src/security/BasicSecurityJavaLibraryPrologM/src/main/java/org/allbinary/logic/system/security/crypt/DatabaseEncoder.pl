% Generated Code Do Not Modify

jclass('JcDatabaseEncoder', 'JObject', [], [], [], 'org.allbinary.logic.system.security.crypt', class).

jmethod('JcDatabaseEncoder', s, jclinit, [],
    [nop]).

    
jmethod('JcDatabaseEncoder', s, jnew, [],
    [ret(alloc('JcDatabaseEncoder', jinit_JcDatabaseEncoder, [], false))]).

jmethod('JcDatabaseEncoder', i, jinit_JcDatabaseEncoder, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcDatabaseEncoder', s, jm_encode, [l_value],
    [nop,
        try([
            local(l_array, l_value),
            local(l_stringBuffer, new('JcStringMaker', [])),
            for([local(l_index, 0)], cmp(lt, l_index, alen(l_array)), [do(pre(l_index, i, 1))], [
                do(send(l_stringBuffer, jm_append, [send(idx(l_array, l_index), jm_toString, [])])),
                if(cmp(lt, l_index, bin(i, sub, alen(l_array), 1)), [
                    do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)]))], [])]),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(scall('JcPreLogUtil', jm_putOE, [fld(l_commonStrings, f_EXCEPTION), "DatabaseEncoder", "decode", l_e])),
            ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))])], none)]).

    
jmethod('JcDatabaseEncoder', s, jm_decode, [l_value],
    [nop,
        try([
            local(l_tokenizer, new('JcTokenizer', [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)])),
            local(l_vector, send(l_tokenizer, jm_getTokensFromString, [l_value, new('JcBasicArrayListD', [])])),
            local(l_size, send(l_vector, jm_size, [])),
            local(l_decode, newarr([l_size], 0)),
            local(l_byteOfData, null),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                set(l_byteOfData, idx(fld(l_vector, f_objectArray), l_index)),
                set(idx(l_decode, l_index), scall('JcByte', jm_parseByte, [l_byteOfData]))]),
            ret(l_decode)], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(scall('JcPreLogUtil', jm_putSE, [fld(l_commonStrings, f_EXCEPTION), "DatabaseEncoder", "decode", l_e])),
            ret(fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_BYTE_ARRAY))])], none)]).

