% Generated Code Do Not Modify

jclass('JcTextAnimation', 'JcIndexedAnimation', ['JcUpdateMyFontInterface'], [f_updateMyFontProcessor = null, f_myFontProcessor = null, f_textArrayP = null, f_anchor = 0, f_fontHeight = 0, f_offsetY = 0, f_textChangeListener = null], [], 'org.allbinary.animation.text', class).

jmethod('JcTextAnimation', s, jclinit, [],
    [nop,
        do(scall('JcIndexedAnimation', jclinit, []))]).

    
jmethod('JcTextAnimation', s, jnew, [l_text, l_animationBehavior],
    [ret(alloc('JcTextAnimation', jinit_JcTextAnimation, [l_text, l_animationBehavior], false))]).

jmethod('JcTextAnimation', i, jinit_JcTextAnimation, [l_text, l_animationBehavior],
    [nop,
        do(nv(this, 'JcIndexedAnimation', jinit_JcIndexedAnimation, [l_animationBehavior])),
        set(fld(this, f_updateMyFontProcessor), new('JcUpdateMyFontProcessor', [this])),
        set(fld(this, f_myFontProcessor), fld(this, f_updateMyFontProcessor)),
        set(fld(this, f_textArrayP), fld(scall('JcStringUtil', jm_getInstance, []), f_ONE_EMPTY_STRING_ARRAY)),
        set(fld(this, f_anchor), sf('JcAnchor', 'TOP_LEFT')),
        set(fld(this, f_fontHeight), 0),
        set(fld(this, f_offsetY), 0),
        set(fld(this, f_textChangeListener), scall('JcTextChangeListener', jm_getInstance, [])),
        do(send(this, jm_setText, [l_text]))]).

    
jmethod('JcTextAnimation', i, jm_updateMeasurement, [l_graphics],
    [nop,
        local(l_font, send(l_graphics, jm_getFont, [])),
        set(fld(this, f_fontHeight), send(l_font, jm_getHeight, [])),
        local(l_adjustedFontHeight, conv(i, neg(d, bin(d, mul, conv(d, fld(this, f_fontHeight)), 2.00)))),
        set(fld(this, f_offsetY), cond(send(scall('JcSWTJOGLProcessor', jm_getInstance, []), jm_isJOGL, []), l_adjustedFontHeight, 0)),
        do(send(fld(this, f_textChangeListener), jm_onMeasure, [])),
        set(fld(this, f_textChangeListener), scall('JcTextChangeListener', jm_getInstance, [])),
        set(fld(this, f_myFontProcessor), scall('JcMyFontProcessor', jm_getInstance, []))]).

    
jmethod('JcTextAnimation', i, jm_nextFrame, [],
    [nop]).

    
jmethod('JcTextAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        do(send(fld(this, f_myFontProcessor), jm_process, [l_graphics])),
        do(send(this, jm_paintXYNoUpdate, [l_graphics, l_x, l_y]))]).

    
jmethod('JcTextAnimation', i, jm_paintXYNoUpdate, [l_graphics, l_x, l_y],
    [nop,
        do(send(fld(this, f_basicSetColorUtil), jm_setBasicColorP3, [l_graphics, send(this, jm_getBasicColorP, []), send(this, jm_getColor, [])])),
        local(l_size, alen(fld(this, f_textArrayP))),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            do(send(l_graphics, jm_drawString, [idx(fld(this, f_textArrayP), l_index), l_x, bin(i, add, bin(i, add, l_y, fld(this, f_offsetY)), bin(i, mul, l_index, fld(this, f_fontHeight))), fld(this, f_anchor)]))])]).

    
jmethod('JcTextAnimation', i, jm_setTextWithOnMeasure, [l_text, l_textChangeListener],
    [nop,
        do(send(this, jm_setText, [l_text])),
        set(fld(this, f_textChangeListener), l_textChangeListener)]).

    
jmethod('JcTextAnimation', i, jm_setText, [l_text],
    [nop,
        local(l_list, new('JcBasicArrayListD', [])),
        if(cmp(gt, send(l_text, jm_length, []), 0), [
            local(l_index, 0),
            local(l_startIndex, 0),
            local(l_endIndex, 0),
            while(cmp(ge, l_index, 0), [
                set(l_startIndex, l_index),
                set(l_index, sendh(l_text, jm_indexOf, [10, l_startIndex], ['C', '_'])),
                set(l_endIndex, l_index),
                if(cmp(lt, l_index, 0), [
                    set(l_endIndex, send(l_text, jm_length, []))], []),
                do(send(l_list, jm_add, [send(l_text, jm_substring, [l_startIndex, l_endIndex])])),
                if(cmp(lt, l_index, 0), [
                    break], []),
                do(pre(l_index, i, 1))])], []),
        if(cmp(gt, send(l_list, jm_size, []), 0), [
            local(l_textArray, newarr([send(l_list, jm_size, [])], null)),
            local(l_size, send(l_list, jm_size, [])),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                set(idx(l_textArray, l_index), send(l_list, jm_get, [l_index]))]),
            set(fld(this, f_textArrayP), l_textArray)], [
            set(fld(this, f_textArrayP), fld(scall('JcStringUtil', jm_getInstance, []), f_ONE_EMPTY_STRING_ARRAY))]),
        set(fld(this, f_myFontProcessor), fld(this, f_updateMyFontProcessor))]).

    
jmethod('JcTextAnimation', i, jm_getTextArray, [],
    [nop,
        ret(fld(this, f_textArrayP))]).

    
jmethod('JcTextAnimation', i, jm_getFontHeight, [],
    [nop,
        ret(fld(this, f_fontHeight))]).

