% Generated Code Do Not Modify

jclass('JcHtmlInput', 'JcHtmlTag', [], [f_END = null, f_STARTINPUT = null, f_ENDINPUT = null, f_TYPE = null, f_NAME = null, f_before = null, f_type = null, f_name = null, f_after = null], [], 'org.allbinary.logic.visual.dhtml.html.input', class).

jmethod('JcHtmlInput', s, jclinit, [],
    [nop,
        do(scall('JcHtmlTag', jclinit, []))]).

    
jmethod('JcHtmlInput', s, jnew, [l_before, l_type, l_name, l_after],
    [ret(alloc('JcHtmlInput', jinit_JcHtmlInput, [l_before, l_type, l_name, l_after], false))]).

jmethod('JcHtmlInput', i, jinit_JcHtmlInput, [l_before, l_type, l_name, l_after],
    [nop,
        do(nv(this, 'JcHtmlTag', jinit_JcHtmlTag, [])),
        set(fld(this, f_END), ">"),
        set(fld(this, f_STARTINPUT), "<INPUT "),
        set(fld(this, f_ENDINPUT), "</INPUT>"),
        set(fld(this, f_TYPE), jesc("TYPE=\\\"")),
        set(fld(this, f_NAME), jesc("NAME=\\\"")),
        set(fld(this, f_before), l_before),
        set(fld(this, f_type), l_type),
        set(fld(this, f_name), l_name),
        set(fld(this, f_after), l_after)]).

    
jmethod('JcHtmlInput', i, jm_toString, [],
    [nop,
        local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
        local(l_result, fld(l_stringUtil, f_EMPTY_STRING)),
        local(l_attributeKeys, send(send(fld(this, f_otherAttributes), jm_keySet, []), jm_toArray, [])),
        local(l_attributeSize, alen(l_attributeKeys)),
        set(l_result, fld(this, f_before)),
        set(l_result, cat(str(l_result), str(fld(this, f_STARTINPUT)))),
        set(l_result, cat(str(l_result), str(fld(this, f_TYPE)))),
        set(l_result, cat(str(l_result), str(fld(this, f_type)))),
        set(l_result, cat(str(l_result), str(jesc("\\\" ")))),
        set(l_result, cat(str(l_result), str(fld(this, f_NAME)))),
        set(l_result, cat(str(l_result), str(fld(this, f_name)))),
        set(l_result, cat(str(l_result), str(jesc("\\\" ")))),
        for([local(l_i, 0)], cmp(lt, l_i, l_attributeSize), [do(pre(l_i, i, 1))], [
            local(l_key, idx(l_attributeKeys, l_i)),
            local(l_value, send(fld(this, f_otherAttributes), jm_get, [l_key])),
            if(and(ne(l_value, null), ne(send(l_value, jm_compareTo, [fld(l_stringUtil, f_EMPTY_STRING)]), 0)), [
                set(l_result, cat(str(l_result), str(l_key))),
                set(l_result, cat(str(l_result), str(jesc("=\\\"")))),
                set(l_result, cat(str(l_result), str(l_value))),
                set(l_result, cat(str(l_result), str(jesc("\\\" "))))], [])]),
        set(l_result, cat(str(l_result), str(fld(this, f_END)))),
        set(l_result, cat(str(l_result), str(fld(this, f_ENDINPUT)))),
        set(l_result, cat(str(l_result), str(fld(this, f_after)))),
        ret(l_result)]).

