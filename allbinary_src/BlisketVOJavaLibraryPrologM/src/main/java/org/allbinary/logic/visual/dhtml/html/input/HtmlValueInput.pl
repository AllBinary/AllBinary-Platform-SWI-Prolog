% Generated Code Do Not Modify

jclass('JcHtmlValueInput', 'JcHtmlInput', [], [f_value = null, f_VALUE = null], [], 'org.allbinary.logic.visual.dhtml.html.input', class).

jmethod('JcHtmlValueInput', s, jclinit, [],
    [nop,
        do(scall('JcHtmlInput', jclinit, []))]).

    
jmethod('JcHtmlValueInput', s, jnew, [l_before, l_type, l_name, l_value, l_after],
    [ret(alloc('JcHtmlValueInput', jinit_JcHtmlValueInput, [l_before, l_type, l_name, l_value, l_after], false))]).

jmethod('JcHtmlValueInput', i, jinit_JcHtmlValueInput, [l_before, l_type, l_name, l_value, l_after],
    [nop,
        do(nv(this, 'JcHtmlInput', jinit_JcHtmlInput, [l_before, l_type, l_name, l_after])),
        set(fld(this, f_VALUE), "VALUE"),
        local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
        set(fld(this, f_value), fld(l_stringUtil, f_EMPTY_STRING)),
        do(send(this, jm_addAttribute, [fld(this, f_VALUE), l_value]))]).

