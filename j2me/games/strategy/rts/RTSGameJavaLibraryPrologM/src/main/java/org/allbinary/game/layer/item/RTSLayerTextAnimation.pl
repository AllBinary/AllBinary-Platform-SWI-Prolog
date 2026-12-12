% Generated Code Do Not Modify

jclass('JcRTSLayerTextAnimation', 'JcAnimation', ['JcUpdateMyFontInterface'], [f_image = null, f_text = null, f_myFontProcessor = null, f_fontHeight = 0], [], 'org.allbinary.game.layer.item', class).

jmethod('JcRTSLayerTextAnimation', s, jclinit, [],
    [nop,
        do(scall('JcAnimation', jclinit, []))]).

    
jmethod('JcRTSLayerTextAnimation', s, jnew, [l_text, l_image],
    [ret(alloc('JcRTSLayerTextAnimation', jinit_JcRTSLayerTextAnimation, [l_text, l_image], false))]).

jmethod('JcRTSLayerTextAnimation', i, jinit_JcRTSLayerTextAnimation, [l_text, l_image],
    [nop,
        do(nv(this, 'JcAnimation', jinit_JcAnimation, [])),
        set(fld(this, f_myFontProcessor), new('JcUpdateMyFontProcessor', [this])),
        set(fld(this, f_fontHeight), 0),
        set(fld(this, f_text), l_text),
        set(fld(this, f_image), l_image)]).

    
jmethod('JcRTSLayerTextAnimation', i, jm_updateMeasurement, [l_graphics],
    [nop,
        local(l_font, send(l_graphics, jm_getFont, [])),
        set(fld(this, f_fontHeight), send(l_font, jm_getHeight, [])),
        set(fld(this, f_myFontProcessor), scall('JcMyFontProcessor', jm_getInstance, []))]).

    
jmethod('JcRTSLayerTextAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcAnimation', jm_paintXY, [l_graphics, l_x, l_y]))], []),
        do(send(fld(this, f_myFontProcessor), jm_process, [l_graphics])),
        do(sup(this, 'JcAnimation', jm_paintXY, [l_graphics, l_x, l_y])),
        local(l_adjustedCostY, bin(i, sub, send(fld(this, f_image), jm_getHeight, []), fld(this, f_fontHeight))),
        do(send(l_graphics, jm_drawString, [fld(this, f_text), l_x, bin(i, add, l_y, l_adjustedCostY), 0]))]).

