% Generated Code Do Not Modify

jclass('JcCamelCaseUtil', 'JObject', [], [f_commonSeps = null], ['instance' = null], 'org.allbinary.data', class).

jmethod('JcCamelCaseUtil', s, jclinit, [],
    [nop,
        set(sf('JcCamelCaseUtil', 'instance'), new('JcCamelCaseUtil', []))]).

jmethod('JcCamelCaseUtil', s, jnew, [],
    [ret(alloc('JcCamelCaseUtil', jinit_JcCamelCaseUtil, [], false))]).

jmethod('JcCamelCaseUtil', i, jinit_JcCamelCaseUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_commonSeps), scall('JcCommonSeps', jm_getInstance, []))]).

    
jmethod('JcCamelCaseUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcCamelCaseUtil', 'instance'))]).

    
jmethod('JcCamelCaseUtil', i, jm_getAsCamelCase, [l_string, l_stringBuilder],
    [nop,
        local(l_stringValidationUtil, scall('JcStringValidationUtil', jm_getInstance, [])),
        do(send(l_stringBuilder, jm_delete, [0, send(l_stringBuilder, jm_length, [])])),
        local(l_list, new('JcBasicArrayListD', [])),
        local(l_tokenizer, new('JcTokenizer', [fld(fld(this, f_commonSeps), f_UNDERSCORE)])),
        do(send(l_tokenizer, jm_getTokensFromString, [l_string, l_list])),
        local(l_size, send(l_list, jm_size, [])),
        local(l_word, null),
        for([local(l_i, 0)], cmp(lt, l_i, l_size), [do(pre(l_i, i, 1))], [
            set(l_word, send(l_list, jm_get, [l_i])),
            set(l_word, cond(send(l_stringValidationUtil, jm_isEmpty, [l_word]), l_word, send(send(sendh(new('JcStringMaker', []), jm_appendchar, [scall('JcCharacter', jm_toUpperCase, [send(l_word, jm_charAt, [0])])], ['C']), jm_append, [send(send(l_word, jm_substring, [1]), jm_toLowerCase, [])]), jm_toString, []))),
            do(send(l_stringBuilder, jm_append, [l_word]))]),
        ret(send(l_stringBuilder, jm_toString, []))]).

