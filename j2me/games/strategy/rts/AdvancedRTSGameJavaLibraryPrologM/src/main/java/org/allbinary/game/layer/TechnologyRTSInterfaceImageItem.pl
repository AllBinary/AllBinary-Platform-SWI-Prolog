% Generated Code Do Not Modify

jclass('JcTechnologyRTSInterfaceImageItem', 'JcABCustomImageItem', ['JcUpdateMyFontInterface'], [f_rtsInterface = null, f_primitiveLongUtil = null, f_LEVEL = null, f_COST = null, f_DOLLAR = null, f_myFontProcessor = null, f_costString = null, f_costLength = 0, f_levelString = null, f_levelLength = 0, f_adjustedCostLabelY = 0, f_adjustedCostX = 0, f_adjustedCostY = 0, f_adjustedLevelX = 0, f_adjustedLevelY = 0], [], 'org.allbinary.game.layer', class).

jmethod('JcTechnologyRTSInterfaceImageItem', s, jclinit, [],
    [nop,
        do(scall('JcABCustomImageItem', jclinit, []))]).

    
jmethod('JcTechnologyRTSInterfaceImageItem', s, jnew, [l_label, l_img, l_layout, l_altText, l_basicColor, l_rtsInterface],
    [ret(alloc('JcTechnologyRTSInterfaceImageItem', jinit_JcTechnologyRTSInterfaceImageItem, [l_label, l_img, l_layout, l_altText, l_basicColor, l_rtsInterface], false))]).

jmethod('JcTechnologyRTSInterfaceImageItem', i, jinit_JcTechnologyRTSInterfaceImageItem, [l_label, l_img, l_layout, l_altText, l_basicColor, l_rtsInterface],
    [nop,
        do(nv(this, 'JcABCustomImageItem', jinit_JcABCustomImageItem, [l_label, l_img, l_layout, l_altText, l_basicColor, 0])),
        set(fld(this, f_primitiveLongUtil), scall('JcPrimitiveLongUtil', jm_createPowerOfTen, [10000])),
        set(fld(this, f_LEVEL), "Level"),
        set(fld(this, f_COST), "Cost"),
        set(fld(this, f_DOLLAR), "$"),
        set(fld(this, f_myFontProcessor), new('JcUpdateMyFontProcessor', [this])),
        set(fld(this, f_costString), send(scall('JcCharArrayFactory', jm_getInstance, []), jm_getZeroCharArray, [])),
        set(fld(this, f_levelString), send(scall('JcCharArrayFactory', jm_getInstance, []), jm_getZeroCharArray, [])),
        set(fld(this, f_rtsInterface), l_rtsInterface),
        do(send(this, jm_update, []))]).

    
jmethod('JcTechnologyRTSInterfaceImageItem', i, jm_updateMeasurement, [l_graphics],
    [nop,
        local(l_font, send(l_graphics, jm_getFont, [])),
        local(l_fontHeight, send(l_font, jm_getHeight, [])),
        local(l_imageHeight, 0),
        local(l_image, send(this, jm_getImage, [])),
        if(ne(l_image, sf('JcNullImage', 'NULL_IMAGE')), [
            set(l_imageHeight, send(l_image, jm_getHeight, []))], []),
        set(fld(this, f_adjustedCostLabelY), bin(i, sub, bin(i, add, neg(i, fld(this, f_yOffset)), l_imageHeight), bin(i, mul, 3, l_fontHeight))),
        set(fld(this, f_adjustedCostY), bin(i, sub, bin(i, add, neg(i, fld(this, f_yOffset)), l_imageHeight), bin(i, mul, 2, l_fontHeight))),
        set(fld(this, f_adjustedCostX), bin(i, add, 2, bin(i, mul, send(fld(this, f_DOLLAR), jm_length, []), bin(i, sub, l_fontHeight, 1)))),
        set(fld(this, f_adjustedLevelY), bin(i, sub, bin(i, add, neg(i, fld(this, f_yOffset)), l_imageHeight), l_fontHeight)),
        set(fld(this, f_adjustedLevelX), bin(i, add, 2, bin(i, mul, send(fld(this, f_LEVEL), jm_length, []), bin(i, sub, l_fontHeight, 1)))),
        set(fld(this, f_myFontProcessor), scall('JcMyFontProcessor', jm_getInstance, []))]).

    
jmethod('JcTechnologyRTSInterfaceImageItem', i, jm_getRtsInterface, [],
    [nop,
        ret(fld(this, f_rtsInterface))]).

    
jmethod('JcTechnologyRTSInterfaceImageItem', i, jm_update, [],
    [nop,
        set(fld(this, f_costString), send(fld(this, f_primitiveLongUtil), jm_getCharArray, [send(send(this, jm_getRtsInterface, []), jm_getUpgradeCost, [])])),
        set(fld(this, f_levelString), send(fld(this, f_primitiveLongUtil), jm_getCharArray, [send(send(this, jm_getRtsInterface, []), jm_getLevel, [])]))]).

    
jmethod('JcTechnologyRTSInterfaceImageItem', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        do(send(fld(this, f_myFontProcessor), jm_process, [l_graphics])),
        do(sup(this, 'JcABCustomImageItem', jm_paintXY, [l_graphics, l_x, l_y])),
        local(l_xa, bin(i, add, l_x, 2)),
        do(send(l_graphics, jm_drawString, [fld(this, f_COST), l_xa, bin(i, add, l_y, fld(this, f_adjustedCostLabelY)), 0])),
        do(send(l_graphics, jm_drawString, [fld(this, f_DOLLAR), l_xa, bin(i, add, l_y, fld(this, f_adjustedCostY)), 0])),
        do(send(l_graphics, jm_drawChars, [fld(this, f_costString), 0, fld(this, f_costLength), bin(i, add, l_x, fld(this, f_adjustedCostX)), bin(i, add, l_y, fld(this, f_adjustedCostY)), 0])),
        do(send(l_graphics, jm_drawString, [fld(this, f_LEVEL), l_xa, bin(i, add, l_y, fld(this, f_adjustedLevelY)), 0])),
        do(send(l_graphics, jm_drawChars, [fld(this, f_levelString), 0, fld(this, f_levelLength), bin(i, add, l_x, fld(this, f_adjustedLevelX)), bin(i, add, l_y, fld(this, f_adjustedLevelY)), 0]))]).

