% Generated Code Do Not Modify

jclass('JcSelectionHudPaintable', 'JcInitUpdatePaintable', ['JcUpdateMyFontInterface'], [f_y = 0, f_primitiveLongUtil = null, f_updateMyFontProcessor = null, f_myFontProcessor = null, f_x = 0, f_textX = 0, f_imageX = 0, f_basicColor = null, f_color = 0, f_width = 0, f_height = 0, f_name = null, f_animationInterface = null, f_backgroundColor = 0], [], 'org.allbinary.game.layer', class).

jmethod('JcSelectionHudPaintable', s, jclinit, [],
    [nop,
        do(scall('JcInitUpdatePaintable', jclinit, []))]).

    
jmethod('JcSelectionHudPaintable', s, jnew, [],
    [ret(alloc('JcSelectionHudPaintable', jinit_JcSelectionHudPaintable, [], false))]).

jmethod('JcSelectionHudPaintable', i, jinit_JcSelectionHudPaintable, [],
    [nop,
        do(nv(this, 'JcInitUpdatePaintable', jinit_JcInitUpdatePaintable, [])),
        set(fld(this, f_y), bin(i, add, fld(scall('JcCommonButtons', jm_getInstance, []), f_STANDARD_BUTTON_SIZE), 17)),
        set(fld(this, f_updateMyFontProcessor), new('JcUpdateMyFontProcessor', [this])),
        set(fld(this, f_myFontProcessor), fld(this, f_updateMyFontProcessor)),
        set(fld(this, f_basicColor), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_BLACK)),
        set(fld(this, f_name), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_animationInterface), send(scall('JcNullAnimationFactory', jm_getFactoryInstance, []), jm_getInstance, [0])),
        set(fld(this, f_backgroundColor), send(fld(scall('JcBasicColorFactory', jm_getInstance, []), f_GREY), jm_intValue, [])),
        do(send(this, jm_update, [])),
        set(fld(this, f_primitiveLongUtil), scall('JcPrimitiveLongUtil', jm_createPowerOfTen, [10000]))]).

    
jmethod('JcSelectionHudPaintable', i, jm_updateMeasurement, [l_graphics],
    [nop,
        local(l_commonButtons, scall('JcCommonButtons', jm_getInstance, [])),
        local(l_font, send(l_graphics, jm_getFont, [])),
        do(send(this, jm_setHeight, [bin(i, add, fld(l_commonButtons, f_STANDARD_BUTTON_SIZE), send(l_font, jm_getHeight, []))])),
        set(fld(this, f_myFontProcessor), scall('JcMyFontProcessor', jm_getInstance, []))]).

    
jmethod('JcSelectionHudPaintable', i, jm_update, [],
    [nop,
        local(l_commonButtons, scall('JcCommonButtons', jm_getInstance, [])),
        local(l_touchButtonLocationHelper, new('JcTouchButtonLocationHelper', [])),
        local(l_displayInfoSingleton, scall('JcDisplayInfoSingleton', jm_getInstance, [])),
        set(fld(this, f_x), bin(i, add, fld(l_commonButtons, f_STANDARD_BUTTON_SIZE), send(l_touchButtonLocationHelper, jm_getColumnsRemainderHalf, []))),
        set(fld(this, f_textX), bin(i, add, send(this, jm_getX, []), 4)),
        set(fld(this, f_width), bin(i, sub, send(l_displayInfoSingleton, jm_getLastWidth, []), bin(i, mul, send(this, jm_getX, []), 2))),
        set(fld(this, f_imageX), bin(i, sub, bin(i, add, send(this, jm_getWidth, []), send(l_touchButtonLocationHelper, jm_getColumnsRemainderHalf, [])), 10)),
        set(fld(this, f_myFontProcessor), fld(this, f_updateMyFontProcessor))]).

    
jmethod('JcSelectionHudPaintable', i, jm_updateSelectionInfo, [],
    [nop]).

    
jmethod('JcSelectionHudPaintable', i, jm_updateInfo, [],
    [nop]).

    
jmethod('JcSelectionHudPaintable', i, jm_getPrimitiveLongUtil, [],
    [nop,
        ret(fld(this, f_primitiveLongUtil))]).

    
jmethod('JcSelectionHudPaintable', i, jm_setAnimationInterface, [l_animationInterface],
    [nop,
        set(fld(this, f_animationInterface), l_animationInterface)]).

    
jmethod('JcSelectionHudPaintable', i, jm_getAnimationInterface, [],
    [nop,
        ret(fld(this, f_animationInterface))]).

    
jmethod('JcSelectionHudPaintable', i, jm_setName, [l_name],
    [nop,
        set(fld(this, f_name), l_name)]).

    
jmethod('JcSelectionHudPaintable', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcSelectionHudPaintable', i, jm_setBasicColorP, [l_basicColor],
    [nop,
        set(fld(this, f_basicColor), l_basicColor),
        do(send(this, jm_setColor, [send(l_basicColor, jm_intValue, [])]))]).

    
jmethod('JcSelectionHudPaintable', i, jm_getBasicColorP, [],
    [nop,
        ret(fld(this, f_basicColor))]).

    
jmethod('JcSelectionHudPaintable', i, jm_setColor, [l_color],
    [nop,
        set(fld(this, f_color), l_color)]).

    
jmethod('JcSelectionHudPaintable', i, jm_getColor, [],
    [nop,
        ret(fld(this, f_color))]).

    
jmethod('JcSelectionHudPaintable', i, jm_getWidth, [],
    [nop,
        ret(fld(this, f_width))]).

    
jmethod('JcSelectionHudPaintable', i, jm_setHeight, [l_height],
    [nop,
        set(fld(this, f_height), l_height)]).

    
jmethod('JcSelectionHudPaintable', i, jm_getHeight, [],
    [nop,
        ret(fld(this, f_height))]).

    
jmethod('JcSelectionHudPaintable', i, jm_getX, [],
    [nop,
        ret(fld(this, f_x))]).

    
jmethod('JcSelectionHudPaintable', i, jm_paint, [l_graphics],
    [nop,
        do(send(fld(this, f_myFontProcessor), jm_process, [l_graphics])),
        do(send(l_graphics, jm_setColor, [fld(this, f_backgroundColor)])),
        do(send(l_graphics, jm_drawRect, [send(this, jm_getX, []), fld(this, f_y), send(this, jm_getWidth, []), send(this, jm_getHeight, [])])),
        do(send(l_graphics, jm_setColor, [send(this, jm_getColor, [])])),
        do(send(l_graphics, jm_drawString, [send(this, jm_getName, []), fld(this, f_textX), fld(this, f_y), 0]))]).

