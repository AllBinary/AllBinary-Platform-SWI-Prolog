% Generated Code Do Not Modify

jclass('JcUpgradableRTSLayerHudPaintable', 'JcSelectionHudPaintable', [], [f_PERCENT = null, f_rtsLayer = null, f_costY = 0, f_costY1 = 0, f_percentCompleteX2 = 0, f_rtsLayerCompositePaintableLateInit = null, f_charHeight = 0, f_charWidth = 0, f_percentComplete = 0, f_percentCompleteX = 0, f_percentCompleteArray = null, f_currentTotalDigits = 0], ['instance' = null], 'org.allbinary.game.layer', class).

jmethod('JcUpgradableRTSLayerHudPaintable', s, jclinit, [],
    [nop,
        do(scall('JcSelectionHudPaintable', jclinit, [])),
        set(sf('JcUpgradableRTSLayerHudPaintable', 'instance'), new('JcUpgradableRTSLayerHudPaintable', []))]).

    
jmethod('JcUpgradableRTSLayerHudPaintable', s, jm_getInstance, [],
    [nop,
        ret(sf('JcUpgradableRTSLayerHudPaintable', 'instance'))]).

    
jmethod('JcUpgradableRTSLayerHudPaintable', s, jnew, [],
    [ret(alloc('JcUpgradableRTSLayerHudPaintable', jinit_JcUpgradableRTSLayerHudPaintable, [], false))]).

jmethod('JcUpgradableRTSLayerHudPaintable', i, jinit_JcUpgradableRTSLayerHudPaintable, [],
    [nop,
        do(nv(this, 'JcSelectionHudPaintable', jinit_JcSelectionHudPaintable, [])),
        set(fld(this, f_PERCENT), "%"),
        set(fld(this, f_rtsLayer), scall('JcCollidableDestroyableDamageableLayer', jm_getNullInstance, [])),
        set(fld(this, f_percentCompleteArray), send(scall('JcCharArrayFactory', jm_getInstance, []), jm_getZeroCharArray, []))]).

    
jmethod('JcUpgradableRTSLayerHudPaintable', i, jm_updateMeasurement, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcSelectionHudPaintable', jm_updateMeasurement, [l_graphics]))], []),
        do(sup(this, 'JcSelectionHudPaintable', jm_updateMeasurement, [l_graphics])),
        local(l_font, send(l_graphics, jm_getFont, [])),
        set(fld(this, f_charHeight), send(l_font, jm_getHeight, [])),
        set(fld(this, f_charWidth), scall('JcMyFontProcessor', jm_defaultCharWidth, [l_font]))]).

    
jmethod('JcUpgradableRTSLayerHudPaintable', i, jm_update, [],
    [nop,
        do(sup(this, 'JcSelectionHudPaintable', jm_update, [])),
        local(l_commonButtons, scall('JcCommonButtons', jm_getInstance, [])),
        set(fld(this, f_costY), bin(i, add, fld(this, f_y), fld(l_commonButtons, f_STANDARD_BUTTON_SIZE))),
        set(fld(this, f_costY1), bin(i, sub, bin(i, add, fld(this, f_y), fld(l_commonButtons, f_STANDARD_BUTTON_SIZE)), fld(this, f_charHeight))),
        set(fld(this, f_percentCompleteX2), bin(i, sub, bin(i, add, fld(this, f_imageX), fld(l_commonButtons, f_STANDARD_BUTTON_SIZE)), fld(this, f_charWidth))),
        local(l_displayInfoSingleton, scall('JcDisplayInfoSingleton', jm_getInstance, [])),
        if(cmp(gt, send(l_displayInfoSingleton, jm_getLastWidth, []), 320), [
            set(fld(this, f_rtsLayerCompositePaintableLateInit), new('JcUpgradableWideRTSLayerPaintable', [this]))], [
            set(fld(this, f_rtsLayerCompositePaintableLateInit), new('JcRTSLayerCompositePaintable', [this]))])]).

    
jmethod('JcUpgradableRTSLayerHudPaintable', i, jm_updateSelectionInfo, [],
    [nop,
        local(l_rtsLayer, send(this, jm_getRtsLayer, [])),
        do(send(fld(this, f_rtsLayerCompositePaintableLateInit), jm_update, [l_rtsLayer])),
        do(send(this, jm_setAnimationInterface, [send(l_rtsLayer, jm_getVerticleBuildAnimationInterface, [])])),
        do(send(this, jm_setName, [send(l_rtsLayer, jm_getName, [])]))]).

    
jmethod('JcUpgradableRTSLayerHudPaintable', i, jm_updateInfo, [],
    [nop,
        local(l_rtsLayer, send(this, jm_getRtsLayer, [])),
        set(fld(this, f_percentComplete), send(l_rtsLayer, jm_getPercentComplete, [])),
        if(cmp(lt, fld(this, f_percentComplete), 10), [
            set(fld(this, f_percentCompleteX), 32)], [
            if(cmp(lt, fld(this, f_percentComplete), 100), [
            set(fld(this, f_percentCompleteX), 24)], [
            set(fld(this, f_percentCompleteX), 16)])]),
        set(fld(this, f_percentCompleteArray), send(send(this, jm_getPrimitiveLongUtil, []), jm_getCharArray, [fld(this, f_percentComplete)])),
        set(fld(this, f_currentTotalDigits), send(send(this, jm_getPrimitiveLongUtil, []), jm_getCurrentTotalDigits, []))]).

    
jmethod('JcUpgradableRTSLayerHudPaintable', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcSelectionHudPaintable', jm_paint, [l_graphics]))], []),
        do(sup(this, 'JcSelectionHudPaintable', jm_paint, [l_graphics])),
        do(send(fld(this, f_rtsLayerCompositePaintableLateInit), jm_paint, [l_graphics])),
        do(send(l_graphics, jm_drawChars, [fld(this, f_percentCompleteArray), 0, fld(this, f_currentTotalDigits), bin(i, add, fld(this, f_imageX), fld(this, f_percentCompleteX)), fld(this, f_costY), 0])),
        do(send(l_graphics, jm_drawString, [fld(this, f_PERCENT), fld(this, f_percentCompleteX2), fld(this, f_costY), 0])),
        do(send(send(this, jm_getAnimationInterface, []), jm_paintXY, [l_graphics, fld(this, f_imageX), fld(this, f_y)]))]).

    
jmethod('JcUpgradableRTSLayerHudPaintable', i, jm_setRtsLayer, [l_rtsLayer],
    [nop,
        set(fld(this, f_rtsLayer), l_rtsLayer)]).

    
jmethod('JcUpgradableRTSLayerHudPaintable', i, jm_getRtsLayer, [],
    [nop,
        ret(fld(this, f_rtsLayer))]).

