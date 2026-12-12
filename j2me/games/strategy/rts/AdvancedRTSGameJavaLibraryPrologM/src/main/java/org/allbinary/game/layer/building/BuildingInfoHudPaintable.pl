% Generated Code Do Not Modify

jclass('JcBuildingInfoHudPaintable', 'JcSelectionHudPaintable', [], [f_logUtil = null, f_HEALTH = null, f_productivityHud = null, f_efficiencyHud = null, f_healthHud = null, f_maxHealthHud = null, f_rtsLayer = null, f_currentHealth = 0], ['instance' = null], 'org.allbinary.game.layer.building', class).

jclass('JcBuildingInfoHudPaintable_BuildingNumberHud', 'JcNumberStringHud', [], [f_baseTextX = 0, f_baseY = 0, f_row = 0, f_prefixLength = 0, f_positionBeforeMeasurement = false], [], 'org.allbinary.game.layer.building', class).

jmethod('JcBuildingInfoHudPaintable_BuildingNumberHud', s, jclinit, [],
    [nop,
        do(scall('JcNumberStringHud', jclinit, []))]).

        
jmethod('JcBuildingInfoHudPaintable_BuildingNumberHud', s, jnew, [l_label, l_maximum, l_basicHudFactory, l_basicColor, l_baseTextX, l_baseY, l_row, l_prefixLength, l_positionBeforeMeasurement],
    [ret(alloc('JcBuildingInfoHudPaintable_BuildingNumberHud', jinit_JcBuildingInfoHudPaintable_BuildingNumberHud, [l_label, l_maximum, l_basicHudFactory, l_basicColor, l_baseTextX, l_baseY, l_row, l_prefixLength, l_positionBeforeMeasurement], false))]).

jmethod('JcBuildingInfoHudPaintable_BuildingNumberHud', i, jinit_JcBuildingInfoHudPaintable_BuildingNumberHud, [l_label, l_maximum, l_basicHudFactory, l_basicColor, l_baseTextX, l_baseY, l_row, l_prefixLength, l_positionBeforeMeasurement],
    [nop,
            do(nv(this, 'JcNumberStringHud', jinit_JcNumberStringHud, [l_label, l_maximum, fld(l_basicHudFactory, f_ABSOLUTE), fld(l_basicHudFactory, f_HORIZONTAL), 0, l_basicColor])),
            set(fld(this, f_baseTextX), l_baseTextX),
            set(fld(this, f_baseY), l_baseY),
            set(fld(this, f_row), l_row),
            set(fld(this, f_prefixLength), l_prefixLength),
            set(fld(this, f_positionBeforeMeasurement), l_positionBeforeMeasurement)]).

        
jmethod('JcBuildingInfoHudPaintable_BuildingNumberHud', i, jm_updateMeasurement, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcNumberStringHud', jm_updateMeasurement, [l_graphics]))], []),
            if(not(fld(this, f_positionBeforeMeasurement)), [
                do(sup(this, 'JcNumberStringHud', jm_updateMeasurement, [l_graphics]))], []),
            local(l_font, send(l_graphics, jm_getFont, [])),
            set(fld(this, f_updateMaxWidth), bin(i, add, fld(this, f_baseTextX), bin(i, mul, fld(this, f_prefixLength), send(l_font, jm_getHeight, [])))),
            set(fld(this, f_updateMaxHeight), bin(i, add, fld(this, f_baseY), bin(i, mul, fld(this, f_row), send(l_font, jm_getHeight, [])))),
            if(fld(this, f_positionBeforeMeasurement), [
                do(sup(this, 'JcNumberStringHud', jm_updateMeasurement, [l_graphics]))], [])]).

jmethod('JcBuildingInfoHudPaintable', s, jclinit, [],
    [nop,
        do(scall('JcSelectionHudPaintable', jclinit, [])),
        set(sf('JcBuildingInfoHudPaintable', 'instance'), new('JcBuildingInfoHudPaintable', []))]).

    
jmethod('JcBuildingInfoHudPaintable', s, jm_getInstance, [],
    [nop,
        ret(sf('JcBuildingInfoHudPaintable', 'instance'))]).

    
jmethod('JcBuildingInfoHudPaintable', s, jnew, [],
    [ret(alloc('JcBuildingInfoHudPaintable', jinit_JcBuildingInfoHudPaintable, [], false))]).

jmethod('JcBuildingInfoHudPaintable', i, jinit_JcBuildingInfoHudPaintable, [],
    [nop,
        do(nv(this, 'JcSelectionHudPaintable', jinit_JcSelectionHudPaintable, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_HEALTH), "Health:"),
        set(fld(this, f_rtsLayer), sf('JcNullPathFindingLayer', 'NULL_PATH_FINDING_LAYER')),
        set(fld(this, f_currentHealth), 0),
        local(l_numberStringHudFactory, scall('JcNumberStringHudFactory', jm_getInstance, [])),
        local(l_productivityHud, fld(l_numberStringHudFactory, f_NULL_NUMBER_STRING_HUD)),
        local(l_efficiencyHud, fld(l_numberStringHudFactory, f_NULL_NUMBER_STRING_HUD)),
        local(l_healthHud, fld(l_numberStringHudFactory, f_NULL_NUMBER_STRING_HUD)),
        local(l_maxHealthHud, fld(l_numberStringHudFactory, f_NULL_NUMBER_STRING_HUD)),
        try([
            local(l_basicHudFactory, scall('JcBasicHudFactory', jm_getInstance, [])),
            local(l_basicColor, send(this, jm_getBasicColorP, [])),
            local(l_textX, fld(this, f_textX)),
            local(l_y, fld(this, f_y)),
            set(l_productivityHud, new('JcBuildingInfoHudPaintable_BuildingNumberHud', ["Productivity:", 999, l_basicHudFactory, l_basicColor, l_textX, l_y, 1, 0, true])),
            set(l_efficiencyHud, new('JcBuildingInfoHudPaintable_BuildingNumberHud', ["Efficiency:", 999, l_basicHudFactory, l_basicColor, l_textX, l_y, 2, 0, false])),
            set(l_healthHud, new('JcBuildingInfoHudPaintable_BuildingNumberHud', [fld(this, f_HEALTH), 99999, l_basicHudFactory, l_basicColor, l_textX, l_y, 3, 0, true])),
            set(l_maxHealthHud, new('JcBuildingInfoHudPaintable_BuildingNumberHud', ["/ ", 99999, l_basicHudFactory, l_basicColor, l_textX, l_y, 3, bin(i, add, send(fld(this, f_HEALTH), jm_length, []), 1), false]))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_CONSTRUCTOR), l_e]))])], none),
        set(fld(this, f_productivityHud), l_productivityHud),
        set(fld(this, f_efficiencyHud), l_efficiencyHud),
        set(fld(this, f_healthHud), l_healthHud),
        set(fld(this, f_maxHealthHud), l_maxHealthHud)]).

    
jmethod('JcBuildingInfoHudPaintable', i, jm_updateMeasurement, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcSelectionHudPaintable', jm_updateMeasurement, [l_graphics]))], []),
        local(l_font, send(l_graphics, jm_getFont, [])),
        local(l_totalLength, bin(i, add, send(fld(this, f_HEALTH), jm_length, []), send(scall('JcMathUtil', jm_getInstance, []), jm_getTotalDigits, [fld(this, f_currentHealth)]))),
        do(send(fld(this, f_maxHealthHud), jm_setX, [bin(i, add, fld(this, f_textX), scall('JcMyFontProcessor', jm_defaultStringWidth, [l_font, l_totalLength]))])),
        set(fld(this, f_myFontProcessor), scall('JcMyFontProcessor', jm_getInstance, []))]).

    
jmethod('JcBuildingInfoHudPaintable', i, jm_setBasicColorP, [l_basicColor],
    [nop,
        if(any([and(ne(l_basicColor, null), not(inst(l_basicColor, 'JcBasicColor')))]), [ret(sup(this, 'JcSelectionHudPaintable', jm_setBasicColorP, [l_basicColor]))], []),
        do(sup(this, 'JcSelectionHudPaintable', jm_setBasicColorP, [l_basicColor])),
        do(send(fld(this, f_productivityHud), jm_setBasicColorP, [l_basicColor])),
        do(send(fld(this, f_efficiencyHud), jm_setBasicColorP, [l_basicColor])),
        do(send(fld(this, f_healthHud), jm_setBasicColorP, [l_basicColor])),
        do(send(fld(this, f_maxHealthHud), jm_setBasicColorP, [l_basicColor]))]).

    
jmethod('JcBuildingInfoHudPaintable', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcSelectionHudPaintable', jm_paint, [l_graphics]))], []),
        do(sup(this, 'JcSelectionHudPaintable', jm_paint, [l_graphics])),
        do(send(fld(this, f_myFontProcessor), jm_process, [l_graphics])),
        do(send(fld(this, f_productivityHud), jm_paint, [l_graphics])),
        do(send(fld(this, f_efficiencyHud), jm_paint, [l_graphics])),
        do(send(fld(this, f_healthHud), jm_paint, [l_graphics])),
        do(send(fld(this, f_maxHealthHud), jm_paint, [l_graphics])),
        do(send(send(this, jm_getAnimationInterface, []), jm_paintXY, [l_graphics, fld(this, f_imageX), fld(this, f_y)]))]).

    
jmethod('JcBuildingInfoHudPaintable', i, jm_updateSelectionInfo, [],
    [nop,
        local(l_buildingLayer, fld(this, f_rtsLayer)),
        do(send(this, jm_setName, [send(l_buildingLayer, jm_getName, [])])),
        do(send(this, jm_setAnimationInterface, [send(l_buildingLayer, jm_getVerticleBuildAnimationInterface, [])])),
        do(send(fld(this, f_productivityHud), jm_set, [send(l_buildingLayer, jm_getProductivity, [])])),
        do(send(fld(this, f_efficiencyHud), jm_set, [bin(i, div, send(l_buildingLayer, jm_getEfficiency, []), 100)])),
        set(fld(this, f_currentHealth), send(send(l_buildingLayer, jm_getHealthInterface, []), jm_getHealth, [])),
        do(send(fld(this, f_healthHud), jm_set, [fld(this, f_currentHealth)])),
        set(fld(this, f_myFontProcessor), fld(this, f_updateMyFontProcessor)),
        do(send(fld(this, f_maxHealthHud), jm_set, [send(send(l_buildingLayer, jm_getHealthInterface, []), jm_getMaxHealth, [])]))]).

    
jmethod('JcBuildingInfoHudPaintable', i, jm_setRtsLayer, [l_rtsLayer],
    [nop,
        set(fld(this, f_rtsLayer), l_rtsLayer)]).

