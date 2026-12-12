% Generated Code Do Not Modify

jclass('JcCustomTextAnimation', 'JcTextAnimation', ['JcTextInterface'], [f_fontDebugFactory = null, f_fontSize = 0, f_font = null, f_lastText = null, f_hasChanged = false, f_textWidth = 0], [], 'org.allbinary.animation.text', class).

jmethod('JcCustomTextAnimation', s, jclinit, [],
    [nop,
        do(scall('JcTextAnimation', jclinit, []))]).

    
jmethod('JcCustomTextAnimation', s, jnew, [l_text, l_fontSize, l_animationBehavior],
    [ret(alloc('JcCustomTextAnimation', jinit_JcCustomTextAnimation, [l_text, l_fontSize, l_animationBehavior], false))]).

jmethod('JcCustomTextAnimation', i, jinit_JcCustomTextAnimation, [l_text, l_fontSize, l_animationBehavior],
    [nop,
        do(nv(this, 'JcTextAnimation', jinit_JcTextAnimation, [l_text, l_animationBehavior])),
        set(fld(this, f_fontDebugFactory), scall('JcFontDebugFactory', jm_getInstance, [])),
        set(fld(this, f_lastText), fld(scall('JcStringUtil', jm_getInstance, []), f_INIT_STRING)),
        set(fld(this, f_hasChanged), true),
        set(fld(this, f_fontSize), l_fontSize),
        set(fld(this, f_font), scall('JcFont', jm_getFont, [sf('JcFont', 'FACE_SYSTEM'), sf('JcFont', 'STYLE_PLAIN'), l_fontSize]))]).

    
jmethod('JcCustomTextAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcTextAnimation', jm_paintXY, [l_graphics, l_x, l_y]))], []),
        do(send(fld(this, f_myFontProcessor), jm_process, [l_graphics])),
        local(l_existingFont, send(l_graphics, jm_getFont, [])),
        do(send(fld(this, f_fontDebugFactory), jm_setFont, [fld(this, f_font), l_graphics])),
        do(sup(this, 'JcTextAnimation', jm_paintXYNoUpdate, [l_graphics, l_x, l_y])),
        do(send(fld(this, f_fontDebugFactory), jm_setFont, [l_existingFont, l_graphics]))]).

    
jmethod('JcCustomTextAnimation', i, jm_setScale, [l_scaleX, l_scaleY],
    [nop,
        if(ne(l_scaleX, l_scaleY), [
            throw(new('JcRuntimeException', []))], []),
        set(fld(this, f_hasChanged), true),
        set(fld(this, f_font), scall('JcFont', jm_getFont, [sf('JcFont', 'FACE_SYSTEM'), sf('JcFont', 'STYLE_PLAIN'), conv(i, bin(d, mul, conv(d, fld(this, f_fontSize)), l_scaleX))]))]).

    
jmethod('JcCustomTextAnimation', i, jm_setTextWithOnMeasure, [l_text, l_textChangeListener],
    [nop,
        if(any([and(ne(l_textChangeListener, null), not(inst(l_textChangeListener, 'JcTextChangeListener')))]), [ret(sup(this, 'JcTextAnimation', jm_setTextWithOnMeasure, [l_text, l_textChangeListener]))], []),
        do(sup(this, 'JcTextAnimation', jm_setTextWithOnMeasure, [l_text, l_textChangeListener]))]).

    
jmethod('JcCustomTextAnimation', i, jm_setText, [l_text],
    [nop,
        if(ne(fld(this, f_lastText), l_text), [
            set(fld(this, f_hasChanged), true),
            set(fld(this, f_lastText), l_text),
            do(sup(this, 'JcTextAnimation', jm_setText, [l_text]))], [])]).

    
jmethod('JcCustomTextAnimation', i, jm_getText, [],
    [nop,
        ret(fld(this, f_lastText))]).

    
jmethod('JcCustomTextAnimation', i, jm_getWidth, [],
    [nop,
        if(fld(this, f_hasChanged), [
            set(fld(this, f_textWidth), send(fld(this, f_font), jm_stringWidth, [idx(fld(this, f_textArrayP), 0)])),
            set(fld(this, f_hasChanged), false)], []),
        ret(fld(this, f_textWidth))]).

    
jmethod('JcCustomTextAnimation', i, jm_getFontHeight, [],
    [nop,
        ret(send(fld(this, f_font), jm_getHeight, []))]).

