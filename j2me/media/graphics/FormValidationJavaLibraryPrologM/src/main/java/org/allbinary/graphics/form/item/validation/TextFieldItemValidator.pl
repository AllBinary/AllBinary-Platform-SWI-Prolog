% Generated Code Do Not Modify

jclass('JcTextFieldItemValidator', 'JcValidatorBase', [], [f_textFieldItem = null, f_min = 0, f_max = 0, f_allowOnEmpty = false], [], 'org.allbinary.graphics.form.item.validation', class).

jmethod('JcTextFieldItemValidator', s, jclinit, [],
    [nop,
        do(scall('JcValidatorBase', jclinit, []))]).

    
jmethod('JcTextFieldItemValidator', s, jnew, [l_textFieldItem, l_min, l_max, l_allowOnEmpty],
    [ret(alloc('JcTextFieldItemValidator', jinit_JcTextFieldItemValidator, [l_textFieldItem, l_min, l_max, l_allowOnEmpty], false))]).

jmethod('JcTextFieldItemValidator', i, jinit_JcTextFieldItemValidator, [l_textFieldItem, l_min, l_max, l_allowOnEmpty],
    [nop,
        do(nv(this, 'JcValidatorBase', jinit_JcValidatorBase, [])),
        set(fld(this, f_textFieldItem), l_textFieldItem),
        set(fld(this, f_min), l_min),
        set(fld(this, f_max), l_max),
        set(fld(this, f_allowOnEmpty), l_allowOnEmpty)]).

    
jmethod('JcTextFieldItemValidator', i, jm_isValid, [],
    [nop,
        local(l_booleanFactory, scall('JcBooleanFactory', jm_getInstance, [])),
        local(l_result, fld(l_booleanFactory, f_TRUE)),
        local(l_string, send(fld(this, f_textFieldItem), jm_getString, [])),
        local(l_textLength, send(l_string, jm_length, [])),
        if(or(and(eq(l_textLength, 0), fld(this, f_allowOnEmpty)), and(cmp(gt, l_textLength, fld(this, f_min)), cmp(lt, l_textLength, fld(this, f_max)))), [], [
            if(cmp(lt, l_textLength, fld(this, f_min)), [
                set(l_result, fld(l_booleanFactory, f_FALSE))], [
                if(cmp(gt, l_textLength, fld(this, f_max)), [
                set(l_result, fld(l_booleanFactory, f_FALSE))], [])])]),
        ret(l_result)]).

    
jmethod('JcTextFieldItemValidator', i, jm_toList, [],
    [nop,
        local(l_list, new('JcBasicArrayListD', [])),
        local(l_string, send(fld(this, f_textFieldItem), jm_getString, [])),
        local(l_textLength, send(l_string, jm_length, [])),
        if(and(cmp(gt, l_textLength, fld(this, f_min)), cmp(lt, l_textLength, fld(this, f_max))), [], [
            local(l_label, send(fld(this, f_textFieldItem), jm_getLabel, [])),
            local(l_name, send(l_label, jm_substring, [0, bin(i, sub, send(l_label, jm_length, []), 2)])),
            if(cmp(lt, l_textLength, fld(this, f_min)), [
                do(send(l_list, jm_add, [send(send(send(new('JcStringMaker', []), jm_append, [l_name]), jm_append, [" is to short"]), jm_toString, [])]))], [
                if(cmp(gt, l_textLength, fld(this, f_max)), [
                do(send(l_list, jm_add, [send(send(send(new('JcStringMaker', []), jm_append, [l_name]), jm_append, [" is to long"]), jm_toString, [])]))], [])])]),
        ret(l_list)]).

