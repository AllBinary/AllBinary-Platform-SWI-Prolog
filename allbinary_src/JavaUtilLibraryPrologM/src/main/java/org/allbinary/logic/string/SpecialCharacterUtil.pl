% Generated Code Do Not Modify

jclass('JcSpecialCharacterUtil', 'JObject', [], [], [], 'org.allbinary.logic.string', class).

jmethod('JcSpecialCharacterUtil', s, jclinit, [],
    [nop]).

jmethod('JcSpecialCharacterUtil', s, jnew, [],
    [ret(alloc('JcSpecialCharacterUtil', jinit_JcSpecialCharacterUtil, [], false))]).

jmethod('JcSpecialCharacterUtil', i, jinit_JcSpecialCharacterUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcSpecialCharacterUtil', s, jm_getHashMap, [],
    [nop,
        local(l_commonSeps, scall('JcCommonSeps', jm_getInstance, [])),
        local(l_commonPhoneStrings, scall('JcCommonPhoneStrings', jm_getInstance, [])),
        local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_hashMap, jm_put, ["!", fld(l_stringUtil, f_EMPTY_STRING)])),
        do(send(l_hashMap, jm_put, ["@", fld(l_stringUtil, f_EMPTY_STRING)])),
        do(send(l_hashMap, jm_put, [fld(l_commonPhoneStrings, f_POUND), fld(l_stringUtil, f_EMPTY_STRING)])),
        do(send(l_hashMap, jm_put, ["$", fld(l_stringUtil, f_EMPTY_STRING)])),
        do(send(l_hashMap, jm_put, ["%", fld(l_stringUtil, f_EMPTY_STRING)])),
        do(send(l_hashMap, jm_put, ["^", fld(l_stringUtil, f_EMPTY_STRING)])),
        do(send(l_hashMap, jm_put, [fld(l_commonSeps, f_AMPERSAND), fld(l_stringUtil, f_EMPTY_STRING)])),
        do(send(l_hashMap, jm_put, [fld(l_commonPhoneStrings, f_STAR), fld(l_stringUtil, f_EMPTY_STRING)])),
        do(send(l_hashMap, jm_put, [fld(l_commonSeps, f_PARENTHESIS_OPEN), fld(l_stringUtil, f_EMPTY_STRING)])),
        do(send(l_hashMap, jm_put, [fld(l_commonSeps, f_PARENTHESIS_CLOSE), fld(l_stringUtil, f_EMPTY_STRING)])),
        do(send(l_hashMap, jm_put, [fld(l_commonSeps, f_DASH), fld(l_stringUtil, f_EMPTY_STRING)])),
        do(send(l_hashMap, jm_put, [fld(l_commonSeps, f_UNDERSCORE), fld(l_stringUtil, f_EMPTY_STRING)])),
        do(send(l_hashMap, jm_put, [fld(scall('JcMathData', jm_getInstance, []), f_PLUS), fld(l_stringUtil, f_EMPTY_STRING)])),
        do(send(l_hashMap, jm_put, [fld(l_commonSeps, f_EQUALS), fld(l_stringUtil, f_EMPTY_STRING)])),
        do(send(l_hashMap, jm_put, [jesc("\\\\"), fld(l_stringUtil, f_EMPTY_STRING)])),
        do(send(l_hashMap, jm_put, ["|", fld(l_stringUtil, f_EMPTY_STRING)])),
        do(send(l_hashMap, jm_put, [fld(scall('JcAbPathData', jm_getInstance, []), f_EXTENSION_SEP), fld(l_stringUtil, f_EMPTY_STRING)])),
        do(send(l_hashMap, jm_put, [",", fld(l_stringUtil, f_EMPTY_STRING)])),
        do(send(l_hashMap, jm_put, ["<", fld(l_stringUtil, f_EMPTY_STRING)])),
        do(send(l_hashMap, jm_put, [">", fld(l_stringUtil, f_EMPTY_STRING)])),
        do(send(l_hashMap, jm_put, ["?", fld(l_stringUtil, f_EMPTY_STRING)])),
        do(send(l_hashMap, jm_put, [fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR), fld(l_stringUtil, f_EMPTY_STRING)])),
        do(send(l_hashMap, jm_put, ["~", fld(l_stringUtil, f_EMPTY_STRING)])),
        do(send(l_hashMap, jm_put, ["`", fld(l_stringUtil, f_EMPTY_STRING)])),
        ret(l_hashMap)]).

