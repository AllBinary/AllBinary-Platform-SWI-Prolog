% Generated Code Do Not Modify

jclass('JcVerticalFormProcessor', 'JcProcessor', [], [f_scrollCurrentSelectionForm = null], [], 'org.allbinary.graphics.form', class).

jmethod('JcVerticalFormProcessor', s, jclinit, [],
    [nop,
        do(scall('JcProcessor', jclinit, []))]).

    
jmethod('JcVerticalFormProcessor', s, jnew, [l_scrollCurrentSelectionForm],
    [ret(alloc('JcVerticalFormProcessor', jinit_JcVerticalFormProcessor, [l_scrollCurrentSelectionForm], false))]).

jmethod('JcVerticalFormProcessor', i, jinit_JcVerticalFormProcessor, [l_scrollCurrentSelectionForm],
    [nop,
        do(nv(this, 'JcProcessor', jinit_JcProcessor, [])),
        set(fld(this, f_scrollCurrentSelectionForm), l_scrollCurrentSelectionForm)]).

    
jmethod('JcVerticalFormProcessor', i, jm_process, [],
    [nop,
        do(send(fld(this, f_scrollCurrentSelectionForm), jm_processVerticalForm, [])),
        set(fld(fld(this, f_scrollCurrentSelectionForm), f_processor), scall('JcProcessor', jm_getInstance, []))]).

