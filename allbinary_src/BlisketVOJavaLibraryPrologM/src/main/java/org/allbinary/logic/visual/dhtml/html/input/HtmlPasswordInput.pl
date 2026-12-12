% Generated Code Do Not Modify

jclass('JcHtmlPasswordInput', 'JcHtmlLengthInput', [], [], [], 'org.allbinary.logic.visual.dhtml.html.input', class).

jmethod('JcHtmlPasswordInput', s, jclinit, [],
    [nop,
        do(scall('JcHtmlLengthInput', jclinit, []))]).

    
jmethod('JcHtmlPasswordInput', s, jnew, [l_before, l_name, l_value, l_after],
    [ret(alloc('JcHtmlPasswordInput', jinit_JcHtmlPasswordInput, [l_before, l_name, l_value, l_after], false))]).

jmethod('JcHtmlPasswordInput', i, jinit_JcHtmlPasswordInput, [l_before, l_name, l_value, l_after],
    [nop,
        do(nv(this, 'JcHtmlLengthInput', jinit_JcHtmlLengthInput, [l_before, fld(scall('JcHtmlInputData', jm_getInstance, []), f_PASSWORD), l_name, l_value, l_after])),
        do(send(this, jm_setSize, [32])),
        do(send(this, jm_setMaxLength, [128]))]).

