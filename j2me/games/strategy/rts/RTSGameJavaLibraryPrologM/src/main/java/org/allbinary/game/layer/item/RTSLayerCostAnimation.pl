% Generated Code Do Not Modify

jclass('JcRTSLayerCostAnimation', 'JcAnimation', ['JcTechEventListenerInterface', 'JcUpdateMyFontInterface'], [f_logUtil = null, f_primitiveLongUtil = null, f_DOLLAR = null, f_image = null, f_layerInterfaceFactoryInterface = null, f_myFontProcessor = null, f_costString = null, f_len = 0, f_adjustedCostX = 0, f_fontHeight = 0], [], 'org.allbinary.game.layer.item', class).

jmethod('JcRTSLayerCostAnimation', s, jclinit, [],
    [nop,
        do(scall('JcAnimation', jclinit, []))]).

    
jmethod('JcRTSLayerCostAnimation', s, jnew, [l_image, l_layerInterfaceFactoryInterface],
    [ret(alloc('JcRTSLayerCostAnimation', jinit_JcRTSLayerCostAnimation, [l_image, l_layerInterfaceFactoryInterface], false))]).

jmethod('JcRTSLayerCostAnimation', i, jinit_JcRTSLayerCostAnimation, [l_image, l_layerInterfaceFactoryInterface],
    [nop,
        do(nv(this, 'JcAnimation', jinit_JcAnimation, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_primitiveLongUtil), scall('JcPrimitiveLongUtil', jm_createPowerOfTen, [10000])),
        set(fld(this, f_DOLLAR), "$"),
        set(fld(this, f_myFontProcessor), new('JcUpdateMyFontProcessor', [this])),
        set(fld(this, f_costString), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_CHAR_ARRAY)),
        set(fld(this, f_fontHeight), 0),
        set(fld(this, f_image), l_image),
        set(fld(this, f_layerInterfaceFactoryInterface), l_layerInterfaceFactoryInterface),
        do(send(this, jm_update, []))]).

    
jmethod('JcRTSLayerCostAnimation', i, jm_updateMeasurement, [l_graphics],
    [nop,
        local(l_font, send(l_graphics, jm_getFont, [])),
        set(fld(this, f_fontHeight), send(l_font, jm_getHeight, [])),
        set(fld(this, f_adjustedCostX), send(l_font, jm_stringWidth, [fld(this, f_DOLLAR)])),
        set(fld(this, f_myFontProcessor), scall('JcMyFontProcessor', jm_getInstance, []))]).

    
jmethod('JcRTSLayerCostAnimation', i, jm_onEvent, [l_event],
    [nop,
        do(scall('JcForcedLogUtil', jm_log, [fld(scall('JcEventStrings', jm_getInstance, []), f_PERFORMANCE_MESSAGE), this]))]).

    
jmethod('JcRTSLayerCostAnimation', i, jm_onTechEvent, [l_event],
    [nop,
        try([
            do(send(this, jm_update, []))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, "onTechEvent", l_e]))])], none)]).

    
jmethod('JcRTSLayerCostAnimation', i, jm_update, [],
    [nop,
        set(fld(this, f_len), 0),
        set(fld(this, f_costString), send(fld(this, f_primitiveLongUtil), jm_getCharArray, [send(fld(this, f_layerInterfaceFactoryInterface), jm_getCost, [])])),
        set(fld(this, f_len), send(fld(this, f_primitiveLongUtil), jm_getCurrentTotalDigits, []))]).

    
jmethod('JcRTSLayerCostAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcAnimation', jm_paintXY, [l_graphics, l_x, l_y]))], []),
        do(send(fld(this, f_myFontProcessor), jm_process, [l_graphics])),
        do(sup(this, 'JcAnimation', jm_paintXY, [l_graphics, l_x, l_y])),
        local(l_adjustedCostY, bin(i, sub, send(fld(this, f_image), jm_getHeight, []), fld(this, f_fontHeight))),
        local(l_xa, bin(i, add, l_x, 2)),
        do(send(l_graphics, jm_drawString, [fld(this, f_DOLLAR), l_xa, bin(i, add, l_y, l_adjustedCostY), 0])),
        do(send(l_graphics, jm_drawChars, [fld(this, f_costString), 0, fld(this, f_len), bin(i, add, l_x, fld(this, f_adjustedCostX)), bin(i, add, l_y, l_adjustedCostY), 0]))]).

