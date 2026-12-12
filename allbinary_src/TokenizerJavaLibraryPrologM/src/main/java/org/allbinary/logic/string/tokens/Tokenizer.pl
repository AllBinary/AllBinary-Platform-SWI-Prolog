% Generated Code Do Not Modify

jclass('JcTokenizer', 'JObject', [], [f_sep = null, f_endSep = null], [], 'org.allbinary.logic.string.tokens', class).

jmethod('JcTokenizer', s, jclinit, [],
    [nop]).

    
jmethod('JcTokenizer', s, jnew, [l_sep],
    [ret(alloc('JcTokenizer', jinit_JcTokenizer, [l_sep], false))]).

jmethod('JcTokenizer', i, jinit_JcTokenizer, [l_sep],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_endSep), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        if(eq(send(scall('JcTsUtil', jm_getInstance, []), jm_compareTo, [l_sep, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]), 0), [
            throw(new('JcException', ["Sep provided is not valid"]))], []),
        set(fld(this, f_sep), l_sep)]).

    
jmethod('JcTokenizer', i, jm_setSep, [l_sep],
    [nop,
        set(fld(this, f_sep), l_sep)]).

    
jmethod('JcTokenizer', i, jm_setEndSep, [l_endSep],
    [nop,
        set(fld(this, f_endSep), l_endSep)]).

    
jmethod('JcTokenizer', i, jm_getInsideSep, [l_string],
    [nop,
        local(l_tokenList, new('JcBasicArrayListD', [])),
        local(l_index, 0),
        local(l_size, send(l_string, jm_length, [])),
        while(cmp(lt, l_index, l_size), [
            set(l_index, send(l_string, jm_indexOf, [fld(this, f_sep), l_index])),
            if(ne(l_index, neg(i, 1)), [
                local(l_end, send(l_string, jm_indexOf, [fld(this, f_endSep), bin(i, add, l_index, send(fld(this, f_sep), jm_length, []))])),
                if(ne(l_end, neg(i, 1)), [
                    do(send(l_tokenList, jm_add, [send(l_string, jm_substring, [bin(i, add, l_index, send(fld(this, f_sep), jm_length, [])), bin(i, sub, l_end, bin(i, sub, send(fld(this, f_endSep), jm_length, []), 1))])])),
                    set(l_index, bin(i, add, l_end, send(fld(this, f_endSep), jm_length, [])))], [])], [
                break])]),
        ret(l_tokenList)]).

    
jmethod('JcTokenizer', i, jm_getTokensFromString, [l_string, l_tokenVector],
    [nop,
        local(l_index, 0),
        local(l_end, 0),
        while(cmp(lt, l_index, send(l_string, jm_length, [])), [
            set(l_end, send(l_string, jm_indexOf, [fld(this, f_sep), l_index])),
            if(ne(l_end, neg(i, 1)), [
                do(send(l_tokenVector, jm_add, [send(l_string, jm_substring, [l_index, l_end])])),
                set(l_index, bin(i, add, l_end, send(fld(this, f_sep), jm_length, [])))], [
                do(send(l_tokenVector, jm_add, [send(l_string, jm_substring, [l_index, send(l_string, jm_length, [])])])),
                break])]),
        ret(l_tokenVector)]).

    
jmethod('JcTokenizer', i, jm_getTokens, [l_stringVector],
    [nop,
        local(l_tokenHashtable, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashtable, [])),
        local(l_string, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        local(l_end, 0),
        local(l_size, send(l_stringVector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_string, idx(fld(l_stringVector, f_objectArray), l_index)),
            set(l_end, send(l_string, jm_indexOf, [fld(this, f_sep)])),
            if(cmp(ge, l_end, 0), [
                do(send(l_tokenHashtable, jm_put, [send(l_string, jm_substring, [0, l_end]), send(l_string, jm_substring, [bin(i, add, l_end, 1), send(l_string, jm_length, [])])]))], [])]),
        ret(l_tokenHashtable)]).

