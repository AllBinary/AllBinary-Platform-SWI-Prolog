% Generated Code Do Not Modify

jclass('JcNumberTextFieldItemValidator', 'JcValidatorBase', [], [f_textFieldItem = null, f_min = 0, f_max = 0, f_maxChars = 0], [], 'org.allbinary.graphics.form.item.validation', class).

jmethod('JcNumberTextFieldItemValidator', s, jclinit, [],
    [nop,
        do(scall('JcValidatorBase', jclinit, []))]).

    
jmethod('JcNumberTextFieldItemValidator', s, jnew, [l_textFieldItem, l_maxChars, l_min, l_max],
    [ret(alloc('JcNumberTextFieldItemValidator', jinit_JcNumberTextFieldItemValidator, [l_textFieldItem, l_maxChars, l_min, l_max], false))]).

jmethod('JcNumberTextFieldItemValidator', i, jinit_JcNumberTextFieldItemValidator, [l_textFieldItem, l_maxChars, l_min, l_max],
    [nop,
        do(nv(this, 'JcValidatorBase', jinit_JcValidatorBase, [])),
        set(fld(this, f_textFieldItem), l_textFieldItem),
        set(fld(this, f_min), l_min),
        set(fld(this, f_max), l_max),
        set(fld(this, f_maxChars), l_maxChars)]).

    
jmethod('JcNumberTextFieldItemValidator', i, jm_isNumberValid, [l_value],
    [nop,
        ret(fld(scall('JcBooleanFactory', jm_getInstance, []), f_TRUE))]).

    
jmethod('JcNumberTextFieldItemValidator', i, jm_toNumberVector, [l_value],
    [nop,
        ret(new('JcBasicArrayListD', []))]).

    
jmethod('JcNumberTextFieldItemValidator', i, jm_isValid, [],
    [nop,
        local(l_result, fld(scall('JcBooleanFactory', jm_getInstance, []), f_TRUE)),
        local(l_string, send(fld(this, f_textFieldItem), jm_getString, [])),
        local(l_textLength, send(l_string, jm_length, [])),
        if(and(cmp(gt, l_textLength, 0), cmp(lt, l_textLength, fld(this, f_maxChars))), [
            try([
                do(scall('JcInteger', jm_parseInt, [send(fld(this, f_textFieldItem), jm_getString, [])]))], [c(['JcNumberFormatException'], l_e, [
                set(l_result, fld(scall('JcBooleanFactory', jm_getInstance, []), f_FALSE))])], none)], [
            if(cmp(lt, l_textLength, 1), [
                set(l_result, fld(scall('JcBooleanFactory', jm_getInstance, []), f_FALSE))], [
                if(cmp(gt, l_textLength, fld(this, f_maxChars)), [
                set(l_result, fld(scall('JcBooleanFactory', jm_getInstance, []), f_FALSE))], [])])]),
        ret(l_result)]).

    
jmethod('JcNumberTextFieldItemValidator', i, jm_toList, [],
    [nop,
        local(l_list, new('JcBasicArrayListD', [])),
        local(l_string, send(fld(this, f_textFieldItem), jm_getString, [])),
        local(l_textLength, send(l_string, jm_length, [])),
        local(l_label, send(fld(this, f_textFieldItem), jm_getLabel, [])),
        local(l_name, send(l_label, jm_substring, [0, bin(i, sub, send(l_label, jm_length, []), 2)])),
        local(l_smallIntegerSingletonFactory, scall('JcSmallIntegerSingletonFactory', jm_getInstance, [])),
        local(l_stringMaker, new('JcStringMaker', [])),
        if(and(cmp(gt, l_textLength, 0), cmp(lt, l_textLength, fld(this, f_maxChars))), [
            try([
                local(l_number, send(l_smallIntegerSingletonFactory, jm_createInstance, [scall('JcInteger', jm_parseInt, [send(fld(this, f_textFieldItem), jm_getString, [])])])),
                if(cmp(gt, send(l_number, jm_intValue, []), fld(this, f_min)), [
                    do(send(l_stringMaker, jm_delete, [0, send(l_stringMaker, jm_length, [])])),
                    do(send(l_list, jm_add, [send(send(send(l_stringMaker, jm_append, [l_name]), jm_append, [" is to small"]), jm_toString, [])]))], [
                    if(cmp(gt, send(l_number, jm_intValue, []), fld(this, f_max)), [
                    do(send(l_stringMaker, jm_delete, [0, send(l_stringMaker, jm_length, [])])),
                    do(send(l_list, jm_add, [send(send(send(l_stringMaker, jm_append, [l_name]), jm_append, [" is to large"]), jm_toString, [])]))], [])])], [c(['JcNumberFormatException'], l_e, [
                do(send(l_stringMaker, jm_delete, [0, send(l_stringMaker, jm_length, [])])),
                do(send(l_list, jm_add, [send(send(send(l_stringMaker, jm_append, [l_name]), jm_append, [" is not a number"]), jm_toString, [])]))])], none)], [
            if(cmp(lt, l_textLength, 1), [
                do(send(l_stringMaker, jm_delete, [0, send(l_stringMaker, jm_length, [])])),
                do(send(l_list, jm_add, [send(send(send(l_stringMaker, jm_append, [l_name]), jm_append, [" is to short"]), jm_toString, [])]))], [
                if(cmp(gt, l_textLength, fld(this, f_maxChars)), [
                do(send(l_stringMaker, jm_delete, [0, send(l_stringMaker, jm_length, [])])),
                do(send(l_list, jm_add, [send(send(send(l_stringMaker, jm_append, [l_name]), jm_append, [" is to long"]), jm_toString, [])]))], [])])]),
        ret(l_list)]).

