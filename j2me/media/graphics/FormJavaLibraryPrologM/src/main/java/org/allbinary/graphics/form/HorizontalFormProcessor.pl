% Generated Code Do Not Modify

jclass('JcHorizontalFormProcessor', 'JcProcessor', [], [f_scrollCurrentSelectionForm = null], [], 'org.allbinary.graphics.form', class).

jmethod('JcHorizontalFormProcessor', s, jclinit, [],
    [nop,
        do(scall('JcProcessor', jclinit, []))]).

    
jmethod('JcHorizontalFormProcessor', s, jnew, [l_scrollCurrentSelectionForm],
    [ret(alloc('JcHorizontalFormProcessor', jinit_JcHorizontalFormProcessor, [l_scrollCurrentSelectionForm], false))]).

jmethod('JcHorizontalFormProcessor', i, jinit_JcHorizontalFormProcessor, [l_scrollCurrentSelectionForm],
    [nop,
        do(nv(this, 'JcProcessor', jinit_JcProcessor, [])),
        set(fld(this, f_scrollCurrentSelectionForm), l_scrollCurrentSelectionForm)]).

    
jmethod('JcHorizontalFormProcessor', i, jm_process, [],
    [nop,
        do(send(fld(this, f_scrollCurrentSelectionForm), jm_processHorizontalForm, [])),
        set(fld(fld(this, f_scrollCurrentSelectionForm), f_processor), scall('JcProcessor', jm_getInstance, []))]).

