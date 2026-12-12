% Generated Code Do Not Modify

jclass('JcCommandTextItem', 'JcABTextItem', [], [f_command = null], [], 'org.allbinary.graphics.form.item', class).

jmethod('JcCommandTextItem', s, jclinit, [],
    [nop,
        do(scall('JcABTextItem', jclinit, []))]).

    
jmethod('JcCommandTextItem', s, jnew, [l_command, l_layout, l_altText, l_backgroundBasicColor, l_foregroundBasicColor],
    [ret(alloc('JcCommandTextItem', jinit_JcCommandTextItem, [l_command, l_layout, l_altText, l_backgroundBasicColor, l_foregroundBasicColor], false))]).

jmethod('JcCommandTextItem', i, jinit_JcCommandTextItem, [l_command, l_layout, l_altText, l_backgroundBasicColor, l_foregroundBasicColor],
    [nop,
        do(nv(this, 'JcABTextItem', jinit_JcABTextItem, [send(l_command, jm_getLabel, []), l_layout, l_altText, l_backgroundBasicColor, l_foregroundBasicColor])),
        set(fld(this, f_command), l_command)]).

    
jmethod('JcCommandTextItem', i, jm_isFocusable, [],
    [nop,
        ret(true)]).

    
jmethod('JcCommandTextItem', i, jm_getCommand, [],
    [nop,
        ret(fld(this, f_command))]).

