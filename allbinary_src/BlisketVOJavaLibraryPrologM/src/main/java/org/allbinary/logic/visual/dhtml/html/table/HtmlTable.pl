% Generated Code Do Not Modify

jclass('JcHtmlTable', 'JcHtmlTag', [], [f_END = null, f_START = null, f_ENDTAG = null, f_CLASS = null, f_DIRECTION = null, f_ID = null, f_LANG = null, f_UNITS = null, f_BORDER = null, f_CELLPADDING = null, f_CELLSPACING = null, f_COLS = null, f_FLOAT = null, f_FRAME = null, f_RULES = null, f_STYLE = null, f_BORDERCOLLAPSE = null, f_numberOfColumns = 0, f_before = null, f_border = null, f_cellpadding = null, f_cellspacing = null, f_style = null, f_name = null, f_after = null, f_htmlRowsVector = null], [], 'org.allbinary.logic.visual.dhtml.html.table', class).

jmethod('JcHtmlTable', s, jclinit, [],
    [nop,
        do(scall('JcHtmlTag', jclinit, []))]).

    
jmethod('JcHtmlTable', s, jnew, [l_before, l_cellpadding, l_cellspacing, l_after],
    [ret(alloc('JcHtmlTable', jinit_JcHtmlTable, [l_before, l_cellpadding, l_cellspacing, l_after], false))]).

jmethod('JcHtmlTable', i, jinit_JcHtmlTable, [l_before, l_cellpadding, l_cellspacing, l_after],
    [nop,
        do(nv(this, 'JcHtmlTag', jinit_JcHtmlTag, [])),
        set(fld(this, f_END), ">"),
        set(fld(this, f_START), "<table "),
        set(fld(this, f_ENDTAG), "</table>"),
        set(fld(this, f_CLASS), "class"),
        set(fld(this, f_DIRECTION), "dir"),
        set(fld(this, f_ID), "id"),
        set(fld(this, f_LANG), "lang"),
        set(fld(this, f_UNITS), "units"),
        set(fld(this, f_BORDER), "border"),
        set(fld(this, f_CELLPADDING), "cellpadding"),
        set(fld(this, f_CELLSPACING), "cellspacing"),
        set(fld(this, f_COLS), "cols"),
        set(fld(this, f_FLOAT), "float"),
        set(fld(this, f_FRAME), "frame"),
        set(fld(this, f_RULES), "rules"),
        set(fld(this, f_STYLE), "style"),
        set(fld(this, f_BORDERCOLLAPSE), "border-collapse: collapse"),
        set(fld(this, f_numberOfColumns), 0),
        set(fld(this, f_before), l_before),
        set(fld(this, f_cellpadding), l_cellpadding),
        set(fld(this, f_cellspacing), l_cellspacing),
        set(fld(this, f_after), l_after),
        set(fld(this, f_htmlRowsVector), new('JcBasicArrayListD', [])),
        do(send(this, jm_addAttribute, [fld(this, f_BORDER), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_ZERO)])),
        do(send(this, jm_addAttribute, [fld(this, f_CELLPADDING), fld(this, f_cellpadding)])),
        do(send(this, jm_addAttribute, [fld(this, f_CELLSPACING), fld(this, f_cellspacing)])),
        do(send(this, jm_addAttribute, [fld(this, f_STYLE), fld(this, f_BORDERCOLLAPSE)]))]).

    
jmethod('JcHtmlTable', i, jm_addRow, [l_htmlRow],
    [nop,
        if(cmp(lt, fld(this, f_numberOfColumns), send(l_htmlRow, jm_getNumberOfColumns, [])), [
            set(fld(this, f_numberOfColumns), send(l_htmlRow, jm_getNumberOfColumns, []))], []),
        do(send(fld(this, f_htmlRowsVector), jm_add, [l_htmlRow]))]).

    
jmethod('JcHtmlTable', i, jm_toString, [],
    [nop,
        local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
        local(l_result, fld(l_stringUtil, f_EMPTY_STRING)),
        local(l_attributeKeys, send(send(fld(this, f_otherAttributes), jm_keySet, []), jm_toArray, [])),
        set(l_result, fld(this, f_before)),
        set(l_result, cat(str(l_result), str(fld(this, f_START)))),
        set(l_result, cat(str(l_result), str(" "))),
        for([local(l_i, 0)], cmp(lt, l_i, alen(l_attributeKeys)), [do(pre(l_i, i, 1))], [
            local(l_key, idx(l_attributeKeys, l_i)),
            local(l_value, send(fld(this, f_otherAttributes), jm_get, [l_key])),
            if(and(ne(l_value, null), ne(send(l_value, jm_compareTo, [fld(l_stringUtil, f_EMPTY_STRING)]), 0)), [
                set(l_result, cat(str(l_result), str(l_key))),
                set(l_result, cat(str(l_result), str(jesc("=\\\"")))),
                set(l_result, cat(str(l_result), str(l_value))),
                set(l_result, cat(str(l_result), str(jesc("\\\" "))))], [])]),
        set(l_result, cat(str(l_result), str(fld(this, f_END)))),
        local(l_size, send(fld(this, f_htmlRowsVector), jm_size, [])),
        for([local(l_i, 0)], cmp(lt, l_i, l_size), [do(pre(l_i, i, 1))], [
            set(l_result, cat(str(l_result), str(send(send(fld(this, f_htmlRowsVector), jm_get, [l_i]), jm_toString, [])))),
            set(l_result, cat(str(l_result), str(" ")))]),
        set(l_result, cat(str(l_result), str(fld(this, f_ENDTAG)))),
        set(l_result, cat(str(l_result), str(fld(this, f_after)))),
        ret(l_result)]).

