% Generated Code Do Not Modify

jclass('JcHtmlRadioInput', 'JcHtmlValueInput', [], [f_CHECKED = null], [], 'org.allbinary.logic.visual.dhtml.html.input', class).

jmethod('JcHtmlRadioInput', s, jclinit, [],
    [nop,
        do(scall('JcHtmlValueInput', jclinit, []))]).

    
jmethod('JcHtmlRadioInput', s, jnew, [l_before, l_name, l_value, l_after],
    [ret(alloc('JcHtmlRadioInput', jinit_JcHtmlRadioInput, [l_before, l_name, l_value, l_after], false))]).

jmethod('JcHtmlRadioInput', i, jinit_JcHtmlRadioInput, [l_before, l_name, l_value, l_after],
    [nop,
        do(nv(this, 'JcHtmlValueInput', jinit_JcHtmlValueInput, [l_before, fld(scall('JcHtmlInputData', jm_getInstance, []), f_RADIO), l_name, l_value, l_after])),
        set(fld(this, f_CHECKED), "checked")]).

    
jmethod('JcHtmlRadioInput', i, jm_setSelected, [],
    [nop,
        do(sup(this, 'JcHtmlValueInput', jm_addAttribute, [fld(this, f_CHECKED), fld(scall('JcBooleanFactory', jm_getInstance, []), f_TRUE_STRING)]))]).

