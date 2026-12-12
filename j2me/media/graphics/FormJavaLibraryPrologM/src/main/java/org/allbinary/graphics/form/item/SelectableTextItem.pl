% Generated Code Do Not Modify

jclass('JcSelectableTextItem', 'JcABTextItem', [], [], [], 'org.allbinary.graphics.form.item', class).

jmethod('JcSelectableTextItem', s, jclinit, [],
    [nop,
        do(scall('JcABTextItem', jclinit, []))]).

    
jmethod('JcSelectableTextItem', s, jnew, [l_label, l_layout, l_altText, l_backgroundBasicColor, l_foregroundBasicColor],
    [ret(alloc('JcSelectableTextItem', jinit_JcSelectableTextItem, [l_label, l_layout, l_altText, l_backgroundBasicColor, l_foregroundBasicColor], false))]).

jmethod('JcSelectableTextItem', i, jinit_JcSelectableTextItem, [l_label, l_layout, l_altText, l_backgroundBasicColor, l_foregroundBasicColor],
    [nop,
        do(nv(this, 'JcABTextItem', jinit_JcABTextItem, [l_label, l_layout, l_altText, l_backgroundBasicColor, l_foregroundBasicColor]))]).

    
jmethod('JcSelectableTextItem', i, jm_isFocusable, [],
    [nop,
        ret(true)]).

    
jmethod('JcSelectableTextItem', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcABTextItem', jm_paintXY, [l_graphics, l_x, l_y]))], []),
        do(send(fld(this, f_myFontProcessor), jm_process, [l_graphics])),
        local(l_stringComponent, send(this, jm_getLabelStringComponent, [])),
        if(ne(l_stringComponent, null), [
            do(send(l_graphics, jm_setColor, [send(send(l_stringComponent, jm_getForegroundBasicColor, []), jm_intValue, [])]))], []),
        do(send(l_graphics, jm_drawString, [send(this, jm_getLabel, []), bin(i, add, l_x, 2), l_y, 0]))]).

