% Generated Code Do Not Modify

jclass('JcHtmlRow', 'JcHtmlTag', [], [f_END = null, f_START = null, f_ENDTAG = null, f_numberOfColumns = 0, f_before = null, f_after = null, f_htmlCellsVector = null], [], 'org.allbinary.logic.visual.dhtml.html.table', class).

jmethod('JcHtmlRow', s, jclinit, [],
    [nop,
        do(scall('JcHtmlTag', jclinit, []))]).

    
jmethod('JcHtmlRow', s, jnew, [l_before, l_after],
    [ret(alloc('JcHtmlRow', jinit_JcHtmlRow, [l_before, l_after], false))]).

jmethod('JcHtmlRow', i, jinit_JcHtmlRow, [l_before, l_after],
    [nop,
        do(nv(this, 'JcHtmlTag', jinit_JcHtmlTag, [])),
        set(fld(this, f_END), ">"),
        set(fld(this, f_START), "<tr "),
        set(fld(this, f_ENDTAG), "</tr>"),
        set(fld(this, f_numberOfColumns), 0),
        set(fld(this, f_before), rt(newString, [l_before])),
        set(fld(this, f_after), rt(newString, [l_after])),
        set(fld(this, f_htmlCellsVector), new('JcBasicArrayListD', []))]).

    
jmethod('JcHtmlRow', i, jm_addCell, [l_htmlCell],
    [nop,
        do(send(fld(this, f_htmlCellsVector), jm_add, [l_htmlCell])),
        do(pre(fld(this, f_numberOfColumns), i, 1))]).

    
jmethod('JcHtmlRow', i, jm_getNumberOfColumns, [],
    [nop,
        ret(fld(this, f_numberOfColumns))]).

    
jmethod('JcHtmlRow', i, jm_toString, [],
    [nop,
        local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
        local(l_result, fld(l_stringUtil, f_EMPTY_STRING)),
        local(l_attributeKeys, send(send(fld(this, f_otherAttributes), jm_keySet, []), jm_toArray, [])),
        local(l_attributeSize, alen(l_attributeKeys)),
        local(l_cellSize, send(fld(this, f_htmlCellsVector), jm_size, [])),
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
        for([local(l_i, 0)], cmp(lt, l_i, l_cellSize), [do(pre(l_i, i, 1))], [
            set(l_result, cat(str(l_result), str(send(send(fld(this, f_htmlCellsVector), jm_get, [l_i]), jm_toString, [])))),
            set(l_result, cat(str(l_result), str(" ")))]),
        set(l_result, cat(str(l_result), str(fld(this, f_ENDTAG)))),
        set(l_result, cat(str(l_result), str(fld(this, f_after)))),
        ret(l_result)]).

