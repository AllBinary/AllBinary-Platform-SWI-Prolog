% Generated Code Do Not Modify

jclass('JcPressStartMenuPaintable', 'JcPaintable', ['JcUpdateMyFontInterface'], [f_displayInfo = null, f_PRESS_START = null, f_KEY_START = null, f_MENU_START = null, f_myFontProcessor = null, f_startString = null, f_timeDelayHelper = null, f_flash = false, f_anchor = 0, f_beginWidth = 0, f_line = 0], [], 'org.allbinary.game.paint', class).

jmethod('JcPressStartMenuPaintable', s, jclinit, [],
    [nop,
        do(scall('JcPaintable', jclinit, []))]).

    
jmethod('JcPressStartMenuPaintable', s, jnew, [],
    [ret(alloc('JcPressStartMenuPaintable', jinit_JcPressStartMenuPaintable, [], false))]).

jmethod('JcPressStartMenuPaintable', i, jinit_JcPressStartMenuPaintable, [],
    [nop,
        do(nv(this, 'JcPaintable', jinit_JcPaintable, [])),
        set(fld(this, f_displayInfo), scall('JcDisplayInfoSingleton', jm_getInstance, [])),
        set(fld(this, f_PRESS_START), "Press Screen To Start"),
        set(fld(this, f_KEY_START), "Press or Click F2 To Begin"),
        set(fld(this, f_MENU_START), "Press Start From The Menu To Begin"),
        set(fld(this, f_myFontProcessor), new('JcUpdateMyFontProcessor', [this])),
        set(fld(this, f_startString), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_timeDelayHelper), new('JcTimeDelayHelper', [1100])),
        set(fld(this, f_anchor), sf('JcAnchor', 'TOP_LEFT')),
        if(send(scall('JcTouchScreenFactory', jm_getInstance, []), jm_isTouch, []), [
            set(fld(this, f_startString), fld(this, f_PRESS_START))], [
            if(scall('JcAppletUtil', jm_isAppletLoader, [this]), [
            set(fld(this, f_startString), fld(this, f_KEY_START))], [
            set(fld(this, f_startString), fld(this, f_MENU_START))])])]).

    
jmethod('JcPressStartMenuPaintable', i, jm_updateMeasurement, [l_graphics],
    [nop,
        local(l_font, send(l_graphics, jm_getFont, [])),
        set(fld(this, f_beginWidth), bin(i, shr, send(send(l_graphics, jm_getFont, []), jm_stringWidth, [fld(this, f_startString)]), 1)),
        set(fld(this, f_line), bin(i, add, bin(i, mul, 4, scall('JcMyFontProcessor', jm_defaultCharWidth, [l_font])), bin(i, shr, send(l_font, jm_getHeight, []), 1))),
        set(fld(this, f_myFontProcessor), scall('JcMyFontProcessor', jm_getInstance, []))]).

    
jmethod('JcPressStartMenuPaintable', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcPaintable', jm_paint, [l_graphics]))], []),
        if(send(fld(this, f_timeDelayHelper), jm_isTimeTNT, []), [
            if(send(this, jm_isFlash, []), [
                do(send(this, jm_setFlash, [false]))], [
                do(send(this, jm_setFlash, [true]))])], []),
        if(send(this, jm_isFlash, []), [
            do(send(fld(this, f_myFontProcessor), jm_process, [l_graphics])),
            do(send(l_graphics, jm_drawString, [fld(this, f_startString), bin(i, sub, send(fld(this, f_displayInfo), jm_getLastHalfWidth, []), fld(this, f_beginWidth)), bin(i, sub, send(fld(this, f_displayInfo), jm_getLastHeight, []), fld(this, f_line)), fld(this, f_anchor)]))], [])]).

    
jmethod('JcPressStartMenuPaintable', i, jm_setFlash, [l_flash],
    [nop,
        set(fld(this, f_flash), l_flash)]).

    
jmethod('JcPressStartMenuPaintable', i, jm_isFlash, [],
    [nop,
        ret(fld(this, f_flash))]).

