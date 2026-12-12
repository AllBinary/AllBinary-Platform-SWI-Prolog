% Generated Code Do Not Modify

jclass('JcAboutPaintable', 'JcPaintable', ['JcUpdateMyFontInterface'], [f_displayInfoSingleton = null, f_ABOUT = null, f_info = null, f_developers = null, f_paintableArray = null, f_myFontProcessor = null, f_charHeight = 0, f_aboutBeginWidth = 0, f_infoBeginWidth = null, f_developersBeginWidth = null, f_anchor = 0], [], 'org.allbinary.game.paint', class).

jmethod('JcAboutPaintable', s, jclinit, [],
    [nop,
        do(scall('JcPaintable', jclinit, []))]).

    
jmethod('JcAboutPaintable', s, jm_getInstance, [l_info, l_developers],
    [nop,
        ret(new('JcAboutPaintable', [l_info, l_developers]))]).

    
jmethod('JcAboutPaintable', s, jnew, [l_info, l_developers],
    [ret(alloc('JcAboutPaintable', jinit_JcAboutPaintable, [l_info, l_developers], false))]).

jmethod('JcAboutPaintable', i, jinit_JcAboutPaintable, [l_info, l_developers],
    [nop,
        do(nv(this, 'JcPaintable', jinit_JcPaintable, [])),
        set(fld(this, f_displayInfoSingleton), scall('JcDisplayInfoSingleton', jm_getInstance, [])),
        set(fld(this, f_ABOUT), fld(scall('JcCanvasStrings', jm_getInstance, []), f_ABOUT)),
        set(fld(this, f_paintableArray), arr([this])),
        set(fld(this, f_myFontProcessor), new('JcUpdateMyFontProcessor', [this])),
        set(fld(this, f_anchor), sf('JcAnchor', 'TOP_LEFT')),
        set(fld(this, f_info), l_info),
        set(fld(this, f_infoBeginWidth), newarr([alen(fld(this, f_info))], 0)),
        set(fld(this, f_developers), l_developers),
        set(fld(this, f_developersBeginWidth), newarr([alen(fld(this, f_developers))], 0))]).

    
jmethod('JcAboutPaintable', i, jm_updateMeasurement, [l_graphics],
    [nop,
        local(l_font, send(l_graphics, jm_getFont, [])),
        set(fld(this, f_charHeight), send(l_font, jm_getHeight, [])),
        set(fld(this, f_aboutBeginWidth), bin(i, shr, send(l_font, jm_stringWidth, [fld(this, f_ABOUT)]), 1)),
        local(l_infoSize, alen(fld(this, f_info))),
        for([local(l_index, 0)], cmp(lt, l_index, l_infoSize), [do(pre(l_index, i, 1))], [
            set(idx(fld(this, f_infoBeginWidth), l_index), bin(i, shr, send(l_font, jm_stringWidth, [idx(fld(this, f_info), l_index)]), 1))]),
        local(l_size, alen(fld(this, f_developers))),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(idx(fld(this, f_developersBeginWidth), l_index), bin(i, shr, send(l_font, jm_stringWidth, [idx(fld(this, f_developers), l_index)]), 1))]),
        set(fld(this, f_myFontProcessor), scall('JcMyFontProcessor', jm_getInstance, []))]).

    
jmethod('JcAboutPaintable', i, jm_getPaintableArrayInstance, [],
    [nop,
        ret(fld(this, f_paintableArray))]).

    
jmethod('JcAboutPaintable', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcPaintable', jm_paint, [l_graphics]))], []),
        do(send(fld(this, f_myFontProcessor), jm_process, [l_graphics])),
        local(l_halfWidth, send(fld(this, f_displayInfoSingleton), jm_getLastHalfWidth, [])),
        do(send(l_graphics, jm_drawString, [fld(this, f_ABOUT), bin(i, sub, l_halfWidth, fld(this, f_aboutBeginWidth)), bin(i, mul, 2, fld(this, f_charHeight)), fld(this, f_anchor)])),
        local(l_infoSize, alen(fld(this, f_info))),
        for([local(l_index, 0)], cmp(lt, l_index, l_infoSize), [do(pre(l_index, i, 1))], [
            do(send(l_graphics, jm_drawString, [idx(fld(this, f_info), l_index), bin(i, sub, l_halfWidth, idx(fld(this, f_infoBeginWidth), l_index)), bin(i, mul, bin(i, add, 4, l_index), fld(this, f_charHeight)), fld(this, f_anchor)]))]),
        local(l_size, alen(fld(this, f_developers))),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            do(send(l_graphics, jm_drawString, [idx(fld(this, f_developers), l_index), bin(i, sub, l_halfWidth, idx(fld(this, f_developersBeginWidth), l_index)), bin(i, mul, bin(i, add, bin(i, add, 5, l_infoSize), l_index), fld(this, f_charHeight)), fld(this, f_anchor)]))])]).

