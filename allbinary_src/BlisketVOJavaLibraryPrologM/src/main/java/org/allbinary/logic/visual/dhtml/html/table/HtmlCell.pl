% Generated Code Do Not Modify

jclass('JcHtmlCell', 'JcHtmlTag', [], [f_END = null, f_START = null, f_ENDTAG = null, f_HEIGHT = null, f_WIDTH = null, f_height = null, f_width = null, f_before = null, f_body = null, f_after = null], [], 'org.allbinary.logic.visual.dhtml.html.table', class).

jmethod('JcHtmlCell', s, jclinit, [],
    [nop,
        do(scall('JcHtmlTag', jclinit, []))]).

    
jmethod('JcHtmlCell', s, jnew, [l_before, l_width, l_height, l_after],
    [ret(alloc('JcHtmlCell', jinit_JcHtmlCell, [l_before, l_width, l_height, l_after], false))]).

jmethod('JcHtmlCell', i, jinit_JcHtmlCell, [l_before, l_width, l_height, l_after],
    [nop,
        do(nv(this, 'JcHtmlTag', jinit_JcHtmlTag, [])),
        set(fld(this, f_END), ">"),
        set(fld(this, f_START), "<td "),
        set(fld(this, f_ENDTAG), "</td>"),
        set(fld(this, f_HEIGHT), "height"),
        set(fld(this, f_WIDTH), "width"),
        set(fld(this, f_before), rt(newString, [l_before])),
        set(fld(this, f_after), rt(newString, [l_after])),
        set(fld(this, f_height), rt(newString, [l_height])),
        set(fld(this, f_width), rt(newString, [l_width])),
        do(send(this, jm_addAttribute, [fld(this, f_HEIGHT), fld(this, f_height)])),
        do(send(this, jm_addAttribute, [fld(this, f_WIDTH), fld(this, f_width)]))]).

    
jmethod('JcHtmlCell', i, jm_addText, [l_body],
    [nop,
        set(fld(this, f_body), l_body)]).

    
jmethod('JcHtmlCell', i, jm_toString, [],
    [nop,
        local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
        local(l_result, fld(l_stringUtil, f_EMPTY_STRING)),
        local(l_attributeKeys, send(send(fld(this, f_otherAttributes), jm_keySet, []), jm_toArray, [])),
        local(l_attributeSize, alen(l_attributeKeys)),
        set(l_result, fld(this, f_before)),
        set(l_result, cat(str(l_result), str(fld(this, f_START)))),
        set(l_result, cat(str(l_result), str(" "))),
        for([local(l_i, 0)], cmp(lt, l_i, l_attributeSize), [do(pre(l_i, i, 1))], [
            local(l_key, idx(l_attributeKeys, l_i)),
            local(l_value, send(fld(this, f_otherAttributes), jm_get, [l_key])),
            if(and(ne(l_value, null), ne(send(l_value, jm_compareTo, [fld(l_stringUtil, f_EMPTY_STRING)]), 0)), [
                set(l_result, cat(str(l_result), str(l_key))),
                set(l_result, cat(str(l_result), str(jesc("=\\\"")))),
                set(l_result, cat(str(l_result), str(l_value))),
                set(l_result, cat(str(l_result), str(jesc("\\\" "))))], [])]),
        set(l_result, cat(str(l_result), str(fld(this, f_END)))),
        set(l_result, cat(str(l_result), str(fld(this, f_body)))),
        set(l_result, cat(str(l_result), str(fld(this, f_ENDTAG)))),
        set(l_result, cat(str(l_result), str(fld(this, f_after)))),
        ret(l_result)]).

