% Generated Code Do Not Modify

jclass('JcCustomTextBox', 'JcGameCommandCanvas', ['JcRawKeyEventListener'], [f_textFieldItem = null, f_inputFactory = null], [], 'org.allbinary.graphics.form.item', class).

jmethod('JcCustomTextBox', s, jclinit, [],
    [nop,
        do(scall('JcGameCommandCanvas', jclinit, []))]).

    
jmethod('JcCustomTextBox', s, jnew, [l_cmdListener, l_label, l_text, l_maxSize, l_constraints, l_font, l_backgroundBasicColor, l_foregroundBasicColor],
    [ret(alloc('JcCustomTextBox', jinit_JcCustomTextBox, [l_cmdListener, l_label, l_text, l_maxSize, l_constraints, l_font, l_backgroundBasicColor, l_foregroundBasicColor], false))]).

jmethod('JcCustomTextBox', i, jinit_JcCustomTextBox, [l_cmdListener, l_label, l_text, l_maxSize, l_constraints, l_font, l_backgroundBasicColor, l_foregroundBasicColor],
    [nop,
        do(nv(this, 'JcGameCommandCanvas', jinit_JcGameCommandCanvas, [l_cmdListener, l_label, l_backgroundBasicColor, l_foregroundBasicColor])),
        set(fld(this, f_inputFactory), scall('JcInputFactory', jm_getInstance, [])),
        local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
        local(l_textFieldItem, new('JcABTextFieldItem', [this, new('JcTextItemVisitor', []), fld(l_stringUtil, f_EMPTY_STRING), fld(l_stringUtil, f_EMPTY_STRING), l_maxSize, 0, fld(l_stringUtil, f_EMPTY_STRING), l_font, l_backgroundBasicColor, l_foregroundBasicColor])),
        do(send(l_textFieldItem, jm_setString, [l_text])),
        set(fld(this, f_textFieldItem), l_textFieldItem),
        do(send(this, jm_setTitle, [l_label]))]).

    
jmethod('JcCustomTextBox', i, jm_submit, [],
    [nop]).

    
jmethod('JcCustomTextBox', i, jm_onEventRaw, [l_keyCode, l_deviceId, l_repeated],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_commonStrings), f_START)]), jm_appendint, [l_keyCode]), jm_toString, []), this, "onEvent"])),
        do(send(this, jm_keyPressedByDevice, [l_keyCode, l_deviceId]))]).

    
jmethod('JcCustomTextBox', i, jm_keyPressed, [l_keyCode],
    [nop,
        do(send(this, jm_keyPressedByDevice, [l_keyCode, 0]))]).

    
jmethod('JcCustomTextBox', i, jm_keyReleased, [l_keyCode],
    [nop,
        do(send(this, jm_keyReleasedByDevice, [l_keyCode, 0]))]).

    
jmethod('JcCustomTextBox', i, jm_keyRepeated, [l_keyCode],
    [nop,
        do(send(this, jm_keyRepeatedByDevice, [l_keyCode, 0]))]).

    
jmethod('JcCustomTextBox', i, jm_keyPressedByDevice, [l_keyCode, l_deviceId],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)]), jm_appendint, [l_keyCode]), jm_toString, []), this, fld(fld(this, f_gameInputStrings), f_KEY_PRESSED)])),
            local(l_platformKeyFactory, scall('JcPlatformKeyFactory', jm_getInstance, [])),
            local(l_input, send(fld(this, f_inputFactory), jm_getInstanceById, [l_keyCode])),
            if(send(l_platformKeyFactory, jm_isSubmission, [l_input]), [
                do(send(this, jm_submit, []))], [
                do(send(fld(this, f_textFieldItem), jm_keyPressed, [l_keyCode]))])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_gameInputStrings), f_KEY_PRESSED), l_e]))])], none)]).

    
jmethod('JcCustomTextBox', i, jm_keyReleasedByDevice, [l_keyCode, l_deviceId],
    [nop]).

    
jmethod('JcCustomTextBox', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcGameCommandCanvas', jm_paint, [l_graphics]))], []),
        do(send(l_graphics, jm_setColor, [fld(this, f_backgroundColor)])),
        do(send(l_graphics, jm_fillRect, [0, 0, send(fld(this, f_displayInfo), jm_getLastWidth, []), send(fld(this, f_displayInfo), jm_getLastHeight, [])])),
        do(send(l_graphics, jm_setColor, [fld(this, f_foregroundColor)])),
        if(not(scall('JcJ2MEUtil', jm_isJ2ME, [])), [
            do(send(l_graphics, jm_drawString, [send(this, jm_getTitle, []), 8, 1, 0]))], []),
        do(send(this, jm_paintXY, [l_graphics, 8, bin(i, add, send(send(l_graphics, jm_getFont, []), jm_getHeight, []), 2)])),
        do(sup(this, 'JcGameCommandCanvas', jm_paint, [l_graphics]))]).

    
jmethod('JcCustomTextBox', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        do(send(fld(this, f_textFieldItem), jm_paintXY, [l_graphics, l_x, l_y]))]).

    
jmethod('JcCustomTextBox', i, jm_getTextFieldItem, [],
    [nop,
        ret(fld(this, f_textFieldItem))]).

