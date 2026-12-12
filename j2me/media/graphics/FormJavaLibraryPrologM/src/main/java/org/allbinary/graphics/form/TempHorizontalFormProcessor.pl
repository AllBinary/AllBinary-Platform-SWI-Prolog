% Generated Code Do Not Modify

jclass('JcTempHorizontalFormProcessor', 'JcProcessor', [], [f_scrollCurrentSelectionForm = null], [], 'org.allbinary.graphics.form', class).

jmethod('JcTempHorizontalFormProcessor', s, jclinit, [],
    [nop,
        do(scall('JcProcessor', jclinit, []))]).

    
jmethod('JcTempHorizontalFormProcessor', s, jnew, [l_scrollCurrentSelectionForm],
    [ret(alloc('JcTempHorizontalFormProcessor', jinit_JcTempHorizontalFormProcessor, [l_scrollCurrentSelectionForm], false))]).

jmethod('JcTempHorizontalFormProcessor', i, jinit_JcTempHorizontalFormProcessor, [l_scrollCurrentSelectionForm],
    [nop,
        do(nv(this, 'JcProcessor', jinit_JcProcessor, [])),
        set(fld(this, f_scrollCurrentSelectionForm), l_scrollCurrentSelectionForm)]).

    
jmethod('JcTempHorizontalFormProcessor', i, jm_process, [],
    [nop,
        do(send(fld(this, f_scrollCurrentSelectionForm), jm_processTempHorizontalForm, [])),
        set(fld(fld(this, f_scrollCurrentSelectionForm), f_processor), scall('JcProcessor', jm_getInstance, []))]).

