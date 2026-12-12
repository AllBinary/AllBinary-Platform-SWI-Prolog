% Generated Code Do Not Modify

jclass('JcOwnershipPaintable', 'JcPaintable', ['JcUpdateMyFontInterface'], [f_logUtil = null, f_displayInfo = null, f_myFontProcessor = null, f_COPYRIGHT = null, f_basicColor = null, f_color = 0, f_anchor = 0, f_COPYRIGHT_Y = 0, f_beginWidth = 0], [], 'org.allbinary.game.paint', class).

jmethod('JcOwnershipPaintable', s, jclinit, [],
    [nop,
        do(scall('JcPaintable', jclinit, []))]).

    
jmethod('JcOwnershipPaintable', s, jm_getInstance, [],
    [nop,
        ret(new('JcOwnershipPaintable', []))]).

    
jmethod('JcOwnershipPaintable', s, jnew, [],
    [ret(alloc('JcOwnershipPaintable', jinit_JcOwnershipPaintable, [], false))]).

jmethod('JcOwnershipPaintable', i, jinit_JcOwnershipPaintable, [],
    [nop,
        do(nv(this, 'JcPaintable', jinit_JcPaintable, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_displayInfo), scall('JcDisplayInfoSingleton', jm_getInstance, [])),
        set(fld(this, f_myFontProcessor), new('JcUpdateMyFontProcessor', [this])),
        set(fld(this, f_COPYRIGHT), "AllBinary Copyright (c) 2011"),
        set(fld(this, f_basicColor), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_WHITE)),
        set(fld(this, f_color), send(fld(this, f_basicColor), jm_intValue, [])),
        set(fld(this, f_anchor), sf('JcAnchor', 'TOP_LEFT'))]).

    
jmethod('JcOwnershipPaintable', i, jm_updateMeasurement, [l_graphics],
    [nop,
        local(l_font, send(l_graphics, jm_getFont, [])),
        set(fld(this, f_COPYRIGHT_Y), bin(i, mul, 2, send(l_font, jm_getHeight, []))),
        set(fld(this, f_beginWidth), bin(i, shr, send(l_font, jm_stringWidth, [fld(this, f_COPYRIGHT)]), 1)),
        set(fld(this, f_myFontProcessor), scall('JcMyFontProcessor', jm_getInstance, []))]).

    
jmethod('JcOwnershipPaintable', i, jm_setBasicColorP, [l_basicColor],
    [nop,
        if(any([and(ne(l_basicColor, null), not(inst(l_basicColor, 'JcBasicColor')))]), [ret(sup(this, 'JcPaintable', jm_setBasicColorP, [l_basicColor]))], []),
        set(fld(this, f_basicColor), l_basicColor),
        set(fld(this, f_color), send(l_basicColor, jm_intValue, []))]).

    
jmethod('JcOwnershipPaintable', i, jm_getBasicColorP, [],
    [nop,
        ret(fld(this, f_basicColor))]).

    
jmethod('JcOwnershipPaintable', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcPaintable', jm_paint, [l_graphics]))], []),
        do(send(fld(this, f_myFontProcessor), jm_process, [l_graphics])),
        do(send(l_graphics, jm_setColor, [fld(this, f_color)])),
        local(l_halfWidth, send(fld(this, f_displayInfo), jm_getLastHalfWidth, [])),
        local(l_height, send(fld(this, f_displayInfo), jm_getLastHeight, [])),
        do(send(l_graphics, jm_drawString, [fld(this, f_COPYRIGHT), bin(i, sub, l_halfWidth, fld(this, f_beginWidth)), bin(i, sub, l_height, fld(this, f_COPYRIGHT_Y)), fld(this, f_anchor)]))]).

