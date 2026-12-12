% Generated Code Do Not Modify

jclass('JcStringValidationUtil', 'JObject', [], [f_stringUtil = null, f_tsUtil = null], ['instance' = null], 'org.allbinary.logic.string', class).

jmethod('JcStringValidationUtil', s, jclinit, [],
    [nop,
        set(sf('JcStringValidationUtil', 'instance'), new('JcStringValidationUtil', []))]).

    
jmethod('JcStringValidationUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcStringValidationUtil', 'instance'))]).

    
jmethod('JcStringValidationUtil', s, jnew, [],
    [ret(alloc('JcStringValidationUtil', jinit_JcStringValidationUtil, [], false))]).

jmethod('JcStringValidationUtil', i, jinit_JcStringValidationUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_stringUtil), scall('JcStringUtil', jm_getInstance, [])),
        set(fld(this, f_tsUtil), scall('JcTsUtil', jm_getInstance, []))]).

    
jmethod('JcStringValidationUtil', i, jm_containsSpaces, [l_value],
    [nop,
        if(cmp(ge, sendh(l_value, jm_indexOf, [32], ['C']), 0), [
            ret(true)], []),
        ret(false)]).

    
jmethod('JcStringValidationUtil', i, jm_isNumber, [l_value],
    [nop,
        local(l_numberOfDecimalPoints, 0),
        for([local(l_index, 0)], cmp(lt, l_index, send(l_value, jm_length, [])), [do(pre(l_index, i, 1))], [
            local(l_digit, send(l_value, jm_charAt, [l_index])),
            if(and(not(sendh(this, jm_isNumberFromChar, [l_digit], ['C'])), ne(l_digit, 46)), [
                ret(false)], []),
            if(eq(l_digit, 46), [
                do(pre(l_numberOfDecimalPoints, i, 1)),
                if(cmp(gt, l_numberOfDecimalPoints, 1), [
                    ret(false)], [])], [])]),
        ret(true)]).

    
jmethod('JcStringValidationUtil', i, jm_isNumberFromChar, [l_digit],
    [nop,
        if(and(and(and(and(and(and(and(and(and(ne(l_digit, 48), ne(l_digit, 49)), ne(l_digit, 50)), ne(l_digit, 51)), ne(l_digit, 52)), ne(l_digit, 53)), ne(l_digit, 54)), ne(l_digit, 55)), ne(l_digit, 56)), ne(l_digit, 57)), [
            ret(false)], []),
        ret(true)]).

    
jmethod('JcStringValidationUtil', i, jm_isValidRequired, [l_value, l_min, l_max],
    [nop,
        if(or(cmp(lt, send(l_value, jm_length, []), l_min), cmp(gt, send(l_value, jm_length, []), l_max)), [
            ret(false)], []),
        ret(true)]).

    
jmethod('JcStringValidationUtil', i, jm_isValidRequiredNumber, [l_value, l_min, l_max],
    [nop,
        if(or(or(send(this, jm_isEmpty, [l_value]), cmp(lt, send(l_value, jm_length, []), l_min)), cmp(gt, send(l_value, jm_length, []), l_max)), [
            ret(false)], []),
        if(not(send(this, jm_isNumber, [l_value])), [
            ret(false)], []),
        ret(true)]).

    
jmethod('JcStringValidationUtil', i, jm_isValidNotRequired, [l_value, l_min, l_max],
    [nop,
        if(cmp(gt, send(l_value, jm_length, []), 0), [
            if(or(cmp(lt, send(l_value, jm_length, []), l_min), cmp(gt, send(l_value, jm_length, []), l_max)), [
                ret(false)], [])], []),
        ret(true)]).

    
jmethod('JcStringValidationUtil', i, jm_isValidNotRequiredNumber, [l_value, l_min, l_max],
    [nop,
        if(cmp(gt, send(l_value, jm_length, []), 0), [
            if(or(or(eq(send(fld(this, f_tsUtil), jm_compareTo, [l_value, fld(fld(this, f_stringUtil), f_NULL_STRING)]), 0), cmp(lt, send(l_value, jm_length, []), l_min)), cmp(gt, send(l_value, jm_length, []), l_max)), [
                ret(false)], []),
            if(not(send(this, jm_isNumber, [l_value])), [
                ret(false)], [])], []),
        ret(true)]).

    
jmethod('JcStringValidationUtil', i, jm_isEmpty, [l_string],
    [nop,
        if(and(ne(send(fld(this, f_tsUtil), jm_compareTo, [l_string, fld(fld(this, f_stringUtil), f_NULL_STRING)]), 0), ne(send(fld(this, f_tsUtil), jm_compareTo, [l_string, fld(fld(this, f_stringUtil), f_EMPTY_STRING)]), 0)), [
            ret(false)], [
            ret(true)])]).

