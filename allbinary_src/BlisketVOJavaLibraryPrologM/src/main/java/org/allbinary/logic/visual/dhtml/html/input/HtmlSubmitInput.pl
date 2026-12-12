% Generated Code Do Not Modify

jclass('JcHtmlSubmitInput', 'JcHtmlValueInput', [], [], [], 'org.allbinary.logic.visual.dhtml.html.input', class).

jmethod('JcHtmlSubmitInput', s, jclinit, [],
    [nop,
        do(scall('JcHtmlValueInput', jclinit, []))]).

    
jmethod('JcHtmlSubmitInput', s, jnew, [l_before, l_name, l_value, l_after],
    [ret(alloc('JcHtmlSubmitInput', jinit_JcHtmlSubmitInput, [l_before, l_name, l_value, l_after], false))]).

jmethod('JcHtmlSubmitInput', i, jinit_JcHtmlSubmitInput, [l_before, l_name, l_value, l_after],
    [nop,
        do(nv(this, 'JcHtmlValueInput', jinit_JcHtmlValueInput, [l_before, fld(scall('JcHtmlInputData', jm_getInstance, []), f_SUBMIT), l_name, l_value, l_after]))]).

