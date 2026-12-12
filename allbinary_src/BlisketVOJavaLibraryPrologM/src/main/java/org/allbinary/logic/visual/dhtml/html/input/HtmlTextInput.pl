% Generated Code Do Not Modify

jclass('JcHtmlTextInput', 'JcHtmlLengthInput', [], [], [], 'org.allbinary.logic.visual.dhtml.html.input', class).

jmethod('JcHtmlTextInput', s, jclinit, [],
    [nop,
        do(scall('JcHtmlLengthInput', jclinit, []))]).

    
jmethod('JcHtmlTextInput', s, jnew, [l_before, l_name, l_value, l_after],
    [ret(alloc('JcHtmlTextInput', jinit_JcHtmlTextInput, [l_before, l_name, l_value, l_after], false))]).

jmethod('JcHtmlTextInput', i, jinit_JcHtmlTextInput, [l_before, l_name, l_value, l_after],
    [nop,
        do(nv(this, 'JcHtmlLengthInput', jinit_JcHtmlLengthInput, [l_before, fld(scall('JcHtmlInputData', jm_getInstance, []), f_TEXT), l_name, l_value, l_after])),
        do(send(this, jm_setSize, [19])),
        do(send(this, jm_setMaxLength, [60]))]).

