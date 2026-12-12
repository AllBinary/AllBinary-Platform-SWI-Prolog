% Generated Code Do Not Modify

jclass('JcCustomTextBoxIndexedAnimation', 'JcIndexedAnimation', ['JcRawKeyEventListener', 'JcUpdateMyFontInterface', 'JcTextInterface'], [f_customTextBox = null, f_lastText = null, f_hasChanged = false, f_textChangeListener = null], [], 'org.allbinary.animation.text', class).

jmethod('JcCustomTextBoxIndexedAnimation', s, jclinit, [],
    [nop,
        do(scall('JcIndexedAnimation', jclinit, []))]).

    
jmethod('JcCustomTextBoxIndexedAnimation', s, jnew, [l_customTextBox],
    [ret(alloc('JcCustomTextBoxIndexedAnimation', jinit_JcCustomTextBoxIndexedAnimation, [l_customTextBox], false))]).

jmethod('JcCustomTextBoxIndexedAnimation', i, jinit_JcCustomTextBoxIndexedAnimation, [l_customTextBox],
    [nop,
        do(nv(this, 'JcIndexedAnimation', jinit_JcIndexedAnimation, [scall('JcAnimationBehavior', jm_getInstance, [])])),
        set(fld(this, f_lastText), fld(scall('JcStringUtil', jm_getInstance, []), f_INIT_STRING)),
        set(fld(this, f_hasChanged), true),
        set(fld(this, f_textChangeListener), scall('JcTextChangeListener', jm_getInstance, [])),
        set(fld(this, f_customTextBox), l_customTextBox)]).

    
jmethod('JcCustomTextBoxIndexedAnimation', i, jm_setBasicColorP, [l_basicColor],
    [nop,
        do(send(send(fld(this, f_customTextBox), jm_getTextFieldItem, []), jm_setForegroundBasicColorP, [l_basicColor]))]).

    
jmethod('JcCustomTextBoxIndexedAnimation', i, jm_setBackgroundBasicColorP, [l_basicColor],
    [nop,
        do(send(send(fld(this, f_customTextBox), jm_getTextFieldItem, []), jm_setBackgroundBasicColorP, [l_basicColor]))]).

    
jmethod('JcCustomTextBoxIndexedAnimation', i, jm_setTextWithOnMeasure, [l_text, l_textChangeListener],
    [nop,
        do(send(this, jm_setText, [l_text])),
        set(fld(this, f_textChangeListener), l_textChangeListener)]).

    
jmethod('JcCustomTextBoxIndexedAnimation', i, jm_updateMeasurement, [l_graphics],
    [nop,
        local(l_font, send(l_graphics, jm_getFont, [])),
        do(send(fld(this, f_textChangeListener), jm_onMeasure, [])),
        set(fld(this, f_textChangeListener), scall('JcTextChangeListener', jm_getInstance, []))]).

    
jmethod('JcCustomTextBoxIndexedAnimation', i, jm_setText, [l_text],
    [nop,
        if(ne(fld(this, f_lastText), l_text), [
            set(fld(this, f_hasChanged), true),
            set(fld(this, f_lastText), l_text),
            do(send(send(fld(this, f_customTextBox), jm_getTextFieldItem, []), jm_setString, [l_text]))], [])]).

    
jmethod('JcCustomTextBoxIndexedAnimation', i, jm_getText, [],
    [nop,
        ret(send(send(fld(this, f_customTextBox), jm_getTextFieldItem, []), jm_getString, []))]).

    
jmethod('JcCustomTextBoxIndexedAnimation', i, jm_onEventRaw, [l_keyCode, l_deviceId, l_repeated],
    [nop,
        do(send(fld(this, f_customTextBox), jm_onEventRaw, [l_keyCode, l_deviceId, l_repeated]))]).

    
jmethod('JcCustomTextBoxIndexedAnimation', i, jm_getFontHeight, [],
    [nop,
        ret(send(send(fld(this, f_customTextBox), jm_getTextFieldItem, []), jm_getFontHeight, []))]).

    
jmethod('JcCustomTextBoxIndexedAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        do(send(fld(this, f_customTextBox), jm_paintXY, [l_graphics, l_x, l_y]))]).

    
jmethod('JcCustomTextBoxIndexedAnimation', i, jm_paintThreedXYZ, [l_graphics, l_x, l_y, l_z],
    [nop]).

    
jmethod('JcCustomTextBoxIndexedAnimation', i, jm_getWidth, [],
    [nop,
        ret(sup(this, 'JcIndexedAnimation', jm_getWidth, []))]).

