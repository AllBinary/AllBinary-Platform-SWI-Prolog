% Generated Code Do Not Modify

jclass('JcRTSLayerHudPaintable', 'JcSelectionHudPaintable', ['JcUpdateMyFontInterface'], [f_weaponProperties = null, f_rtsLayer = null, f_costY = 0, f_costY1 = 0, f_fontHeight = 0], ['instance' = null], 'org.allbinary.game.layer', class).

jmethod('JcRTSLayerHudPaintable', s, jclinit, [],
    [nop,
        do(scall('JcSelectionHudPaintable', jclinit, [])),
        set(sf('JcRTSLayerHudPaintable', 'instance'), new('JcRTSLayerHudPaintable', []))]).

    
jmethod('JcRTSLayerHudPaintable', s, jm_getInstance, [],
    [nop,
        ret(sf('JcRTSLayerHudPaintable', 'instance'))]).

    
jmethod('JcRTSLayerHudPaintable', s, jnew, [],
    [ret(alloc('JcRTSLayerHudPaintable', jinit_JcRTSLayerHudPaintable, [], false))]).

jmethod('JcRTSLayerHudPaintable', i, jinit_JcRTSLayerHudPaintable, [],
    [nop,
        do(nv(this, 'JcSelectionHudPaintable', jinit_JcSelectionHudPaintable, [])),
        set(fld(this, f_weaponProperties), send(scall('JcStringUtil', jm_getInstance, []), jm_getArrayInstance, [])),
        set(fld(this, f_rtsLayer), scall('JcCollidableDestroyableDamageableLayer', jm_getNullInstance, []))]).

    
jmethod('JcRTSLayerHudPaintable', i, jm_updateMeasurement, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcSelectionHudPaintable', jm_updateMeasurement, [l_graphics]))], []),
        do(sup(this, 'JcSelectionHudPaintable', jm_updateMeasurement, [l_graphics])),
        local(l_font, send(l_graphics, jm_getFont, [])),
        set(fld(this, f_fontHeight), send(l_font, jm_getHeight, [])),
        set(fld(this, f_costY1), bin(i, add, fld(this, f_y), bin(i, mul, bin(i, add, alen(fld(this, f_weaponProperties)), 1), fld(this, f_fontHeight)))),
        if(not(scall('JcAndroidUtil', jm_isAndroid, [])), [
            set(fld(this, f_costY), fld(this, f_costY1))], [
            set(fld(this, f_costY), bin(i, add, fld(this, f_y), bin(i, mul, bin(i, add, alen(fld(this, f_weaponProperties)), 2), fld(this, f_fontHeight))))])]).

    
jmethod('JcRTSLayerHudPaintable', i, jm_updateSelectionInfo, [],
    [nop,
        do(send(this, jm_setName, [send(send(this, jm_getRtsLayer, []), jm_getName, [])])),
        local(l_partInterface, idx(send(send(this, jm_getRtsLayer, []), jm_getPartInterfaceArray, []), 0)),
        set(fld(this, f_weaponProperties), send(send(l_partInterface, jm_getWeaponProperties, []), jm_toStringArray, [])),
        set(fld(this, f_myFontProcessor), fld(this, f_updateMyFontProcessor))]).

    
jmethod('JcRTSLayerHudPaintable', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcSelectionHudPaintable', jm_paint, [l_graphics]))], []),
        do(sup(this, 'JcSelectionHudPaintable', jm_paint, [l_graphics])),
        local(l_size, alen(fld(this, f_weaponProperties))),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            do(send(l_graphics, jm_drawString, [idx(fld(this, f_weaponProperties), l_index), fld(this, f_textX), bin(i, add, fld(this, f_y), bin(i, mul, bin(i, add, l_index, 1), fld(this, f_fontHeight))), 0]))])]).

    
jmethod('JcRTSLayerHudPaintable', i, jm_setRtsLayer, [l_rtsLayer],
    [nop,
        set(fld(this, f_rtsLayer), l_rtsLayer)]).

    
jmethod('JcRTSLayerHudPaintable', i, jm_getRtsLayer, [],
    [nop,
        ret(fld(this, f_rtsLayer))]).

