% Generated Code Do Not Modify

jclass('JcReplace', 'JObject', [], [f_logUtil = null, f_j2seUtil = null, f_REPLACERS_ = null, f_ALL = null, f_FOUND_KEY = null, f_hashMap = null], [], 'org.allbinary.logic.string.regex.replace', class).

jmethod('JcReplace', s, jclinit, [],
    [nop]).

    
jmethod('JcReplace', s, jnew, [l_key, l_value],
    [ret(alloc('JcReplace', jinit_JcReplace, [l_key, l_value], false))]).

jmethod('JcReplace', i, jinit_JcReplace, [l_key, l_value],
    [ret(overload(this, [jinit_JcReplace__1, jinit_JcReplace__2], [['T', 'T'], ['[', '[']], [l_key, l_value]))]).

jmethod('JcReplace', i, jinit_JcReplace__1, [l_key, l_value],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_j2seUtil), scall('JcJ2SEUtil', jm_getInstance, [])),
        set(fld(this, f_REPLACERS_), "Replacers: "),
        set(fld(this, f_ALL), "all"),
        set(fld(this, f_FOUND_KEY), "found key total: "),
        set(fld(this, f_hashMap), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(fld(this, f_hashMap), jm_put, [arr([l_key]), arr([l_value])]))]).

    
jmethod('JcReplace', i, jinit_JcReplace__2, [l_keys, l_values],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_j2seUtil), scall('JcJ2SEUtil', jm_getInstance, [])),
        set(fld(this, f_REPLACERS_), "Replacers: "),
        set(fld(this, f_ALL), "all"),
        set(fld(this, f_FOUND_KEY), "found key total: "),
        set(fld(this, f_hashMap), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(fld(this, f_hashMap), jm_put, [l_keys, l_values]))]).

    
jmethod('JcReplace', s, jnew, [l_hashMap],
    [ret(alloc('JcReplace', jinit_JcReplace, [l_hashMap], false))]).

jmethod('JcReplace', i, jinit_JcReplace, [l_hashMap],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_j2seUtil), scall('JcJ2SEUtil', jm_getInstance, [])),
        set(fld(this, f_REPLACERS_), "Replacers: "),
        set(fld(this, f_ALL), "all"),
        set(fld(this, f_FOUND_KEY), "found key total: "),
        set(fld(this, f_hashMap), l_hashMap)]).

    
jmethod('JcReplace', i, jm_all, [l_replace],
    [nop,
        ret(send(this, jm_upTo, [l_replace, sf('JcInteger', 'MIN_VALUE')]))]).

    
jmethod('JcReplace', i, jm_upTo, [l_replace, l_total],
    [nop,
        local(l_newStringBuffer, new('JcStringMaker', [])),
        local(l_totalNumberOfReplaces, 0),
        local(l_keys, null),
        local(l_values, null),
        local(l_keyArray, send(fld(this, f_j2seUtil), jm_getHashMapAsArray, [fld(this, f_hashMap)])),
        local(l_size, alen(l_keyArray)),
        for([local(l_index2, 0)], cmp(lt, l_index2, l_size), [do(pre(l_index2, i, 1))], [
            set(l_keys, idx(l_keyArray, l_index2)),
            set(l_values, send(fld(this, f_hashMap), jm_get, [l_keys])),
            local(l_foundTotal, 0),
            local(l_index, 0),
            local(l_nextKey, null),
            local(l_end, 0),
            local(l_nextSecondKey, null),
            local(l_begin2, 0),
            while(cmp(lt, l_index, send(l_replace, jm_length, [])), [
                local(l_begin, send(l_replace, jm_indexOf, [idx(l_keys, 0), l_index])),
                if(ne(l_begin, neg(i, 1)), [
                    do(pre(l_foundTotal, l, 1)),
                    if(eq(bin(l, rem, l_foundTotal, 100), 0), [
                        do(rt(println, [str(cat(str(fld(this, f_FOUND_KEY)), str(l_foundTotal)))]))], []),
                    set(l_nextKey, idx(l_keys, 0)),
                    set(l_end, bin(i, add, l_begin, send(l_nextKey, jm_length, []))),
                    do(send(l_newStringBuffer, jm_delete, [0, send(l_newStringBuffer, jm_length, [])])),
                    do(send(l_newStringBuffer, jm_append, [send(l_replace, jm_substring, [0, l_begin])])),
                    do(send(l_newStringBuffer, jm_append, [idx(l_values, 0)])),
                    set(l_index, send(l_newStringBuffer, jm_length, [])),
                    do(send(l_newStringBuffer, jm_append, [send(l_replace, jm_substring, [l_end, send(l_replace, jm_length, [])])])),
                    set(l_replace, send(l_newStringBuffer, jm_toString, [])),
                    if(cmp(gt, alen(l_keys), 1), [
                        set(l_nextSecondKey, idx(l_keys, 1)),
                        set(l_begin2, send(l_replace, jm_indexOf, [l_nextSecondKey, l_index])),
                        if(ne(l_begin2, neg(i, 1)), [
                            local(l_end2, bin(i, add, l_begin2, send(l_nextSecondKey, jm_length, []))),
                            do(send(l_newStringBuffer, jm_delete, [0, send(l_newStringBuffer, jm_length, [])])),
                            do(send(l_newStringBuffer, jm_append, [send(l_replace, jm_substring, [0, l_begin2])])),
                            do(send(l_newStringBuffer, jm_append, [idx(l_values, 1)])),
                            set(l_index, send(l_newStringBuffer, jm_length, [])),
                            do(send(l_newStringBuffer, jm_append, [send(l_replace, jm_substring, [l_end2, send(l_replace, jm_length, [])])])),
                            set(l_replace, send(l_newStringBuffer, jm_toString, []))], [])], []),
                    do(pre(l_totalNumberOfReplaces, i, 1)),
                    if(and(ne(l_total, sf('JcInteger', 'MIN_VALUE')), cmp(ge, l_totalNumberOfReplaces, l_total)), [
                        break], [])], [
                    break])])]),
        if(cmp(gt, l_totalNumberOfReplaces, 0), [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_REPLACE)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Total Number Of Replaces: "), str(l_totalNumberOfReplaces)), this, fld(this, f_ALL)]))], [])], []),
        ret(l_replace)]).

    
jmethod('JcReplace', i, jm_line, [l_replace],
    [nop,
        local(l_newStringBuffer, new('JcStringMaker', [])),
        local(l_totalNumberOfReplaces, 0),
        local(l_key, null),
        local(l_value, null),
        local(l_keyArray, send(fld(this, f_j2seUtil), jm_getHashMapAsArray, [fld(this, f_hashMap)])),
        local(l_size, alen(l_keyArray)),
        for([local(l_index2, 0)], cmp(lt, l_index2, l_size), [do(pre(l_index2, i, 1))], [
            set(l_key, idx(l_keyArray, l_index2)),
            set(l_value, send(fld(this, f_hashMap), jm_get, [l_key])),
            local(l_index, 0),
            while(cmp(lt, l_index, send(l_replace, jm_length, [])), [
                do(send(l_newStringBuffer, jm_delete, [0, send(l_newStringBuffer, jm_length, [])])),
                local(l_begin, send(l_replace, jm_indexOf, [l_key, l_index])),
                if(ne(l_begin, neg(i, 1)), [
                    do(rt(println, [str(fld(this, f_FOUND_KEY))])),
                    local(l_end, bin(i, add, sendh(l_replace, jm_indexOf, [10, bin(i, add, l_begin, send(l_key, jm_length, []))], ['C', '_']), 1)),
                    if(cmp(ge, l_end, 0), [
                        do(send(l_newStringBuffer, jm_append, [send(l_replace, jm_substring, [0, l_begin])])),
                        set(l_index, send(l_newStringBuffer, jm_length, [])),
                        do(send(l_newStringBuffer, jm_append, [send(l_replace, jm_substring, [l_end, send(l_replace, jm_length, [])])])),
                        set(l_replace, send(l_newStringBuffer, jm_toString, [])),
                        do(pre(l_totalNumberOfReplaces, i, 1))], [])], [
                    break])])]),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_REPLACE)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Total Number Of Replaces: "), str(l_totalNumberOfReplaces)), this, fld(this, f_ALL)]))], []),
        ret(l_replace)]).

    
jmethod('JcReplace', s, jm_main, [l_args],
    [nop,
        try([
            local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
            local(l_appUrlGlobals, new('JcAppUrlGlobals', [])),
            do(send(l_appUrlGlobals, jm_setWebappPath, ["G:/mnt/bc/mydev/work/allbinary_src/ToolsJavaLibrary/tools"])),
            do(scall('JcURLGLOBALS', jm_init, [l_appUrlGlobals])),
            local(l_testString, jesc("\\\"super gun\\\" big tank \\\"goodgunriflegun")),
            local(l_replace, new('JcReplace', ["gun", "abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz"])),
            do(rt(println, [str(cat(str("Old String: "), str(l_testString)))])),
            set(l_testString, send(l_replace, jm_all, [l_testString])),
            do(rt(println, [str(cat(str("New String: "), str(l_testString)))])),
            local(l_replaceCat, new('JcReplace', ["abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz", fld(l_stringUtil, f_EMPTY_STRING)])),
            set(l_testString, send(l_replaceCat, jm_all, [l_testString])),
            do(rt(println, [str(cat(str("New String: "), str(l_testString)))]))], [c(['JcException'], l_e, [])], none)]).

