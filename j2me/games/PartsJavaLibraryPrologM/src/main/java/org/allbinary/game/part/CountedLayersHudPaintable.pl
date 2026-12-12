% Generated Code Do Not Modify

jclass('JcCountedLayersHudPaintable', 'JObject', ['JcPaintableInterface', 'JcUpdateMyFontInterface'], [f_displayInfoSingleton = null, f_partInterfaceArray = null, f_countedTotalStringColor = 0, f_countedPartsBorder = 0, f_startIndex = 0, f_dropSize = 0, f_myFontProcessor = null, f_height = 0], ['XXStringWidth' = 0], 'org.allbinary.game.part', class).

jmethod('JcCountedLayersHudPaintable', s, jclinit, [],
    [nop,
        set(sf('JcCountedLayersHudPaintable', 'XXStringWidth'), 0)]).

    
jmethod('JcCountedLayersHudPaintable', s, jnew, [l_partInterfaceArray, l_dropSize, l_startIndex, l_countedTotalStringColor, l_countedPartsBorder],
    [ret(alloc('JcCountedLayersHudPaintable', jinit_JcCountedLayersHudPaintable, [l_partInterfaceArray, l_dropSize, l_startIndex, l_countedTotalStringColor, l_countedPartsBorder], false))]).

jmethod('JcCountedLayersHudPaintable', i, jinit_JcCountedLayersHudPaintable, [l_partInterfaceArray, l_dropSize, l_startIndex, l_countedTotalStringColor, l_countedPartsBorder],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_displayInfoSingleton), scall('JcDisplayInfoSingleton', jm_getInstance, [])),
        set(fld(this, f_myFontProcessor), new('JcUpdateMyFontProcessor', [this])),
        set(fld(this, f_partInterfaceArray), l_partInterfaceArray),
        set(fld(this, f_startIndex), l_startIndex),
        set(fld(this, f_countedTotalStringColor), l_countedTotalStringColor),
        set(fld(this, f_countedPartsBorder), l_countedPartsBorder),
        set(fld(this, f_dropSize), l_dropSize)]).

    
jmethod('JcCountedLayersHudPaintable', i, jm_updateMeasurement, [l_graphics],
    [nop,
        local(l_font, send(l_graphics, jm_getFont, [])),
        set(fld(this, f_height), send(l_font, jm_getHeight, [])),
        if(cmp(gt, fld(this, f_dropSize), send(l_font, jm_getHeight, [])), [
            set(fld(this, f_height), fld(this, f_dropSize))], []),
        if(eq(sf('JcCountedLayersHudPaintable', 'XXStringWidth'), 0), [
            local(l_XXString, "XX"),
            set(sf('JcCountedLayersHudPaintable', 'XXStringWidth'), send(l_font, jm_stringWidth, [l_XXString]))], []),
        set(fld(this, f_myFontProcessor), scall('JcMyFontProcessor', jm_getInstance, []))]).

    
jmethod('JcCountedLayersHudPaintable', i, jm_paint, [l_graphics],
    [nop,
        do(send(fld(this, f_myFontProcessor), jm_process, [l_graphics])),
        local(l_lastWidth, send(fld(this, f_displayInfoSingleton), jm_getLastWidth, [])),
        local(l_widthEdge, bin(i, sub, l_lastWidth, fld(this, f_dropSize))),
        local(l_size, alen(fld(this, f_partInterfaceArray))),
        local(l_count, 0),
        local(l_y, 0),
        local(l_countedLayerInterfaceFactory, null),
        local(l_pickedUpLayerInterfaceFactoryInterface, null),
        local(l_layerInterface, null),
        local(l_charArray, null),
        for([local(l_index, fld(this, f_startIndex))], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_countedLayerInterfaceFactory, idx(fld(this, f_partInterfaceArray), l_index)),
            if(cmp(gt, send(l_countedLayerInterfaceFactory, jm_getTotal, []), 0), [
                set(l_pickedUpLayerInterfaceFactoryInterface, send(l_countedLayerInterfaceFactory, jm_getCountedPickedUpLayerInterfaceFactory, [])),
                set(l_layerInterface, send(l_pickedUpLayerInterfaceFactoryInterface, jm_getIconLayer, [])),
                set(l_y, bin(i, add, 40, bin(i, mul, l_count, fld(this, f_height)))),
                do(send(l_layerInterface, jm_setPosition, [l_widthEdge, l_y, send(l_layerInterface, jm_getZP, [])])),
                do(send(l_layerInterface, jm_paint, [l_graphics])),
                do(send(l_graphics, jm_setColor, [fld(this, f_countedTotalStringColor)])),
                do(send(l_countedLayerInterfaceFactory, jm_paint, [l_graphics])),
                set(l_charArray, send(l_countedLayerInterfaceFactory, jm_getTotalString, [])),
                do(send(l_graphics, jm_drawChars, [l_charArray, 0, alen(l_charArray), bin(i, sub, l_widthEdge, send(l_countedLayerInterfaceFactory, jm_getXOffset, [])), l_y, 0])),
                do(pre(l_count, i, 1))], [])]),
        if(cmp(gt, l_count, 0), [
            do(send(l_graphics, jm_setColor, [fld(this, f_countedPartsBorder)])),
            do(send(l_graphics, jm_drawRect, [bin(i, sub, l_lastWidth, bin(i, add, sf('JcCountedLayersHudPaintable', 'XXStringWidth'), fld(this, f_dropSize))), 40, bin(i, add, sf('JcCountedLayersHudPaintable', 'XXStringWidth'), fld(this, f_dropSize)), bin(i, add, bin(i, mul, l_count, fld(this, f_height)), 3)]))], [])]).

    
jmethod('JcCountedLayersHudPaintable', i, jm_paintThreed, [l_graphics],
    [nop]).

