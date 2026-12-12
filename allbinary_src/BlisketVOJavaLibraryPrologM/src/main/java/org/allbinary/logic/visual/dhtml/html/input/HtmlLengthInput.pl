% Generated Code Do Not Modify

jclass('JcHtmlLengthInput', 'JcHtmlValueInput', [], [f_MAXLENGTH = null, f_SIZE = null, f_length = null, f_size = null], [], 'org.allbinary.logic.visual.dhtml.html.input', class).

jmethod('JcHtmlLengthInput', s, jclinit, [],
    [nop,
        do(scall('JcHtmlValueInput', jclinit, []))]).

    
jmethod('JcHtmlLengthInput', s, jnew, [l_before, l_type, l_name, l_value, l_after],
    [ret(alloc('JcHtmlLengthInput', jinit_JcHtmlLengthInput, [l_before, l_type, l_name, l_value, l_after], false))]).

jmethod('JcHtmlLengthInput', i, jinit_JcHtmlLengthInput, [l_before, l_type, l_name, l_value, l_after],
    [nop,
        do(nv(this, 'JcHtmlValueInput', jinit_JcHtmlValueInput, [l_before, l_type, l_name, l_value, l_after])),
        set(fld(this, f_MAXLENGTH), "MAXLENGTH"),
        set(fld(this, f_SIZE), "SIZE")]).

    
jmethod('JcHtmlLengthInput', i, jm_setMaxLength, [l_length],
    [nop,
        set(fld(this, f_length), rt(newString, [send(l_length, jm_toString, [])])),
        do(send(this, jm_addAttribute, [fld(this, f_MAXLENGTH), fld(this, f_length)]))]).

    
jmethod('JcHtmlLengthInput', i, jm_setSize, [l_size],
    [nop,
        set(fld(this, f_size), rt(newString, [send(l_size, jm_toString, [])])),
        do(send(this, jm_addAttribute, [fld(this, f_MAXLENGTH), fld(this, f_size)]))]).

