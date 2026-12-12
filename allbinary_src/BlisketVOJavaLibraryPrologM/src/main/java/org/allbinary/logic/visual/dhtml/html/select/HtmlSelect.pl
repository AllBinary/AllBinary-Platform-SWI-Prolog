% Generated Code Do Not Modify

jclass('JcHtmlSelect', 'JcHtmlTag', [], [f_END = null, f_STARTSELECT = null, f_ENDSELECT = null, f_SIZE = null, f_NAME = null, f_STARTOPTION = null, f_SELETED = null, f_ENDOPTION = null, f_before = null, f_name = null, f_after = null, f_size = null, f_selected = null, f_options = null, f_multiple = null, f_isMultipleSelect = false], [], 'org.allbinary.logic.visual.dhtml.html.select', class).

jmethod('JcHtmlSelect', s, jclinit, [],
    [nop,
        do(scall('JcHtmlTag', jclinit, []))]).

    
jmethod('JcHtmlSelect', s, jnew, [l_before, l_size, l_name, l_after],
    [ret(alloc('JcHtmlSelect', jinit_JcHtmlSelect, [l_before, l_size, l_name, l_after], false))]).

jmethod('JcHtmlSelect', i, jinit_JcHtmlSelect, [l_before, l_size, l_name, l_after],
    [nop,
        do(nv(this, 'JcHtmlTag', jinit_JcHtmlTag, [])),
        set(fld(this, f_END), ">"),
        set(fld(this, f_STARTSELECT), "<SELECT "),
        set(fld(this, f_ENDSELECT), "</SELECT>"),
        set(fld(this, f_SIZE), jesc("SIZE=\\\"")),
        set(fld(this, f_NAME), jesc("NAME=\\\"")),
        set(fld(this, f_STARTOPTION), "<OPTION"),
        set(fld(this, f_SELETED), "SELECTED"),
        set(fld(this, f_ENDOPTION), "</OPTION>"),
        set(fld(this, f_multiple), "multiple"),
        set(fld(this, f_isMultipleSelect), false),
        set(fld(this, f_before), l_before),
        set(fld(this, f_size), l_size),
        set(fld(this, f_name), l_name),
        set(fld(this, f_after), l_after),
        set(fld(this, f_options), new('JcBasicArrayListD', []))]).

    
jmethod('JcHtmlSelect', i, jm_addOption, [l_key],
    [nop,
        do(send(fld(this, f_options), jm_add, [l_key]))]).

    
jmethod('JcHtmlSelect', i, jm_addOptions, [l_fileName],
    [nop,
        try([
            local(l_lineReader, new('JcLineReader', [l_fileName])),
            while(send(l_lineReader, jm_hasNext, []), [
                local(l_option, send(l_lineReader, jm_next, [])),
                do(send(this, jm_addOption, [l_option]))])], [c(['JcException'], l_e, [
            do(send(this, jm_addOption, ["Error"]))])], none)]).

    
jmethod('JcHtmlSelect', i, jm_setSelected, [l_selected],
    [nop,
        set(fld(this, f_selected), l_selected)]).

    
jmethod('JcHtmlSelect', i, jm_isMultiple, [],
    [nop,
        ret(fld(this, f_isMultipleSelect))]).

    
jmethod('JcHtmlSelect', i, jm_setMultiple, [l_value],
    [nop,
        set(fld(this, f_isMultipleSelect), l_value)]).

    
jmethod('JcHtmlSelect', i, jm_getOptions, [],
    [nop,
        local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
        local(l_result, fld(l_stringUtil, f_EMPTY_STRING)),
        local(l_optionsArray, send(fld(this, f_options), jm_toArray, [])),
        local(l_optionsSize, alen(l_optionsArray)),
        for([local(l_i, 0)], cmp(lt, l_i, l_optionsSize), [do(pre(l_i, i, 1))], [
            local(l_value, idx(l_optionsArray, l_i)),
            if(and(ne(l_value, null), ne(send(l_value, jm_compareTo, [fld(l_stringUtil, f_EMPTY_STRING)]), 0)), [
                set(l_result, cat(str(l_result), str(fld(this, f_STARTOPTION)))),
                set(l_result, cat(str(l_result), str(fld(this, f_END)))),
                set(l_result, cat(str(l_result), str(l_value))),
                set(l_result, cat(str(l_result), str(fld(this, f_ENDOPTION))))], [])]),
        ret(l_result)]).

    
jmethod('JcHtmlSelect', i, jm_toString, [],
    [nop,
        local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
        local(l_result, fld(l_stringUtil, f_EMPTY_STRING)),
        local(l_attributeKeys, send(send(fld(this, f_otherAttributes), jm_keySet, []), jm_toArray, [])),
        local(l_attributeSize, alen(l_attributeKeys)),
        set(l_result, fld(this, f_before)),
        set(l_result, cat(str(l_result), str(fld(this, f_STARTSELECT)))),
        set(l_result, cat(str(l_result), str(fld(this, f_NAME)))),
        set(l_result, cat(str(l_result), str(fld(this, f_name)))),
        set(l_result, cat(str(l_result), str(jesc("\\\" ")))),
        set(l_result, cat(str(l_result), str(fld(this, f_SIZE)))),
        set(l_result, cat(str(l_result), str(fld(this, f_size)))),
        set(l_result, cat(str(l_result), str(jesc("\\\" ")))),
        for([local(l_i, 0)], cmp(lt, l_i, l_attributeSize), [do(pre(l_i, i, 1))], [
            local(l_key, idx(l_attributeKeys, l_i)),
            local(l_value, send(fld(this, f_otherAttributes), jm_get, [l_key])),
            if(and(ne(l_value, null), ne(send(l_value, jm_compareTo, [fld(l_stringUtil, f_EMPTY_STRING)]), 0)), [
                set(l_result, cat(str(l_result), str(l_key))),
                set(l_result, cat(str(l_result), str(jesc("=\\\"")))),
                set(l_result, cat(str(l_result), str(l_value))),
                set(l_result, cat(str(l_result), str(jesc("\\\" "))))], [])]),
        if(send(this, jm_isMultiple, []), [
            set(l_result, cat(str(l_result), str(cat(str(cat(str(" "), str(fld(this, f_multiple)))), str(" ")))))], []),
        set(l_result, cat(str(l_result), str(fld(this, f_END)))),
        set(l_result, cat(str(l_result), str(send(this, jm_getOptions, [])))),
        set(l_result, cat(str(l_result), str(fld(this, f_ENDSELECT)))),
        set(l_result, cat(str(l_result), str(fld(this, f_after)))),
        ret(l_result)]).

