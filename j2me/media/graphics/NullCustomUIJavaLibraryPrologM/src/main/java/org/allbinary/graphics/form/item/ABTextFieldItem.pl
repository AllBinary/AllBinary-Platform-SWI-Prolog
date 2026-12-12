% Generated Code Do Not Modify

jclass('JcABTextFieldItem', 'JcABTextItem', [], [f_font = null], [], 'org.allbinary.graphics.form.item', class).

jmethod('JcABTextFieldItem', s, jclinit, [],
    [nop,
        do(scall('JcABTextItem', jclinit, []))]).

    
jmethod('JcABTextFieldItem', s, jnew, [l_canvas, l_visitor, l_label, l_value, l_maxSize, l_layout, l_altText, l_font, l_backgroundBasicColor, l_foregroundBasicColor],
    [ret(alloc('JcABTextFieldItem', jinit_JcABTextFieldItem, [l_canvas, l_visitor, l_label, l_value, l_maxSize, l_layout, l_altText, l_font, l_backgroundBasicColor, l_foregroundBasicColor], false))]).

jmethod('JcABTextFieldItem', i, jinit_JcABTextFieldItem, [l_canvas, l_visitor, l_label, l_value, l_maxSize, l_layout, l_altText, l_font, l_backgroundBasicColor, l_foregroundBasicColor],
    [nop,
        do(nv(this, 'JcABTextItem', jinit_JcABTextItem, [l_label, l_layout, l_altText, l_backgroundBasicColor, l_foregroundBasicColor])),
        set(fld(this, f_font), l_font)]).

    
jmethod('JcABTextFieldItem', i, jm_getLabel, [],
    [nop,
        ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))]).

    
jmethod('JcABTextFieldItem', i, jm_setLabel, [l_label],
    [nop]).

    
jmethod('JcABTextFieldItem', i, jm_getString, [],
    [nop,
        ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))]).

    
jmethod('JcABTextFieldItem', i, jm_setString, [l_string],
    [nop]).

    
jmethod('JcABTextFieldItem', i, jm_setFocus, [l_state],
    [nop]).

    
jmethod('JcABTextFieldItem', i, jm_getFontHeight, [],
    [nop,
        ret(send(fld(this, f_font), jm_getHeight, []))]).

    
jmethod('JcABTextFieldItem', i, jm_setBackgroundBasicColorP, [l_basicColor],
    [nop]).

    
jmethod('JcABTextFieldItem', i, jm_setForegroundBasicColorP, [l_basicColor],
    [nop]).

