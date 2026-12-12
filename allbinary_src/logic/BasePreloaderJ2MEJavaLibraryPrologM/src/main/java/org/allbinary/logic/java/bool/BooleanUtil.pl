% Generated Code Do Not Modify

jclass('JcBooleanUtil', 'JObject', [], [f_tsUtil = null], ['instance' = null], 'org.allbinary.logic.java.bool', class).

jmethod('JcBooleanUtil', s, jclinit, [],
    [nop,
        set(sf('JcBooleanUtil', 'instance'), new('JcBooleanUtil', []))]).

    
jmethod('JcBooleanUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcBooleanUtil', 'instance'))]).

    
jmethod('JcBooleanUtil', s, jnew, [],
    [ret(alloc('JcBooleanUtil', jinit_JcBooleanUtil, [], false))]).

jmethod('JcBooleanUtil', i, jinit_JcBooleanUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_tsUtil), scall('JcTsUtil', jm_getInstance, []))]).

    
jmethod('JcBooleanUtil', i, jm_getFromString, [l_booleanString],
    [nop,
        local(l_stringValidationUtil, scall('JcStringValidationUtil', jm_getInstance, [])),
        local(l_booleanFactory, scall('JcBooleanFactory', jm_getInstance, [])),
        if(send(l_stringValidationUtil, jm_isEmpty, [l_booleanString]), [
            ret(false)], []),
        local(l_booleanStringLowerCase, send(l_booleanString, jm_toLowerCase, [])),
        if(eq(send(fld(this, f_tsUtil), jm_compareTo, [l_booleanStringLowerCase, fld(l_booleanFactory, f_TRUE_STRING)]), 0), [
            ret(true)], [
            if(eq(send(fld(this, f_tsUtil), jm_compareTo, [l_booleanStringLowerCase, fld(l_booleanFactory, f_FALSE_STRING)]), 0), [
            ret(false)], [
            throw(new('JcException', ["Invalid booleanString - Must be true or false"]))])])]).

    
jmethod('JcBooleanUtil', i, jm_isStringBoolean, [l_booleanString],
    [nop,
        local(l_booleanFactory, scall('JcBooleanFactory', jm_getInstance, [])),
        local(l_booleanStringLowerCase, send(l_booleanString, jm_toLowerCase, [])),
        if(or(eq(send(l_booleanStringLowerCase, jm_compareTo, [fld(l_booleanFactory, f_TRUE_STRING)]), 0), eq(send(l_booleanStringLowerCase, jm_compareTo, [fld(l_booleanFactory, f_FALSE_STRING)]), 0)), [
            ret(true)], []),
        ret(false)]).

    
jmethod('JcBooleanUtil', i, jm_toStringFromBooleanArray, [l_booleanArray],
    [nop,
        local(l_stringMaker, new('JcStringMaker', [])),
        local(l_size, alen(l_booleanArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            do(send(l_stringMaker, jm_appendboolean, [idx(l_booleanArray, l_index)]))]),
        ret(send(l_stringMaker, jm_toString, []))]).

