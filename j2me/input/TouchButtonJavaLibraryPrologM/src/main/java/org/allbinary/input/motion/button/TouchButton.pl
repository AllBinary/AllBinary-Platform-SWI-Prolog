% Generated Code Do Not Modify

jclass('JcTouchButton', 'JcPaintable', [], [f_logUtil = null, f_commonStrings = null, f_touchButtonInput = null, f_animationInterface = null, f_hintAnimationInterface = null, f_rawRectangle = null, f_xBorder = 0, f_yBorder = 0, f_rectangleP = null, f_cellPositionP = null, f_animationX = 0, f_animationY = 0, f_hintAnimationY = 0], [], 'org.allbinary.input.motion.button', class).

jmethod('JcTouchButton', s, jclinit, [],
    [nop,
        do(scall('JcPaintable', jclinit, []))]).

    
jmethod('JcTouchButton', s, jm_createButton, [l_touchButtonInput, l_touchButtonResource, l_rawRectangle, l_cellPosition, l_xBorder, l_yBorder],
    [nop,
        ret(new('JcTouchButton', [l_touchButtonInput, send(send(scall('JcFeaturedAnimationInterfaceFactoryInterfaceFactory', jm_getInstance, []), jm_get, [fld(l_touchButtonResource, f_RESOURCE)]), jm_getInstance, [0]), send(send(scall('JcFeaturedAnimationInterfaceFactoryInterfaceFactory', jm_getInstance, []), jm_get, [fld(l_touchButtonResource, f_HINT)]), jm_getInstance, [0]), l_rawRectangle, l_cellPosition, l_xBorder, l_yBorder]))]).

    
jmethod('JcTouchButton', s, jnew, [l_touchButtonInput, l_animationInterface, l_hintAnimationInterface, l_rawRectangle, l_cellPosition, l_xBorder, l_yBorder],
    [ret(alloc('JcTouchButton', jinit_JcTouchButton, [l_touchButtonInput, l_animationInterface, l_hintAnimationInterface, l_rawRectangle, l_cellPosition, l_xBorder, l_yBorder], false))]).

jmethod('JcTouchButton', i, jinit_JcTouchButton, [l_touchButtonInput, l_animationInterface, l_hintAnimationInterface, l_rawRectangle, l_cellPosition, l_xBorder, l_yBorder],
    [nop,
        do(nv(this, 'JcPaintable', jinit_JcPaintable, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_rectangleP), sf('JcRectangleFactory', 'SINGLETON')),
        set(fld(this, f_touchButtonInput), l_touchButtonInput),
        set(fld(this, f_animationInterface), l_animationInterface),
        set(fld(this, f_hintAnimationInterface), l_hintAnimationInterface),
        set(fld(this, f_rawRectangle), l_rawRectangle),
        set(fld(this, f_cellPositionP), l_cellPosition),
        set(fld(this, f_xBorder), l_xBorder),
        set(fld(this, f_yBorder), l_yBorder),
        do(send(this, jm_updateRectangle, [])),
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["Created: "]), jm_append, [send(this, jm_toString, [])]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))]).

    
jmethod('JcTouchButton', i, jm_paintHint, [l_graphics],
    [nop,
        do(send(fld(this, f_hintAnimationInterface), jm_paintXY, [l_graphics, fld(this, f_animationX), fld(this, f_hintAnimationY)]))]).

    
jmethod('JcTouchButton', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcPaintable', jm_paint, [l_graphics]))], []),
        do(send(fld(this, f_animationInterface), jm_paintXY, [l_graphics, fld(this, f_animationX), fld(this, f_animationY)]))]).

    
jmethod('JcTouchButton', i, jm_updateRectangle, [],
    [nop,
        try([
            local(l_pointFactory, scall('JcPointFactory', jm_getInstance, [])),
            local(l_x, bin(i, mul, send(fld(this, f_rawRectangle), jm_getWidth, []), send(fld(this, f_cellPositionP), jm_getColumn, []))),
            local(l_y, bin(i, mul, send(fld(this, f_rawRectangle), jm_getHeight, []), send(fld(this, f_cellPositionP), jm_getRow, []))),
            set(fld(this, f_rectangleP), new('JcRectangle', [send(l_pointFactory, jm_createXY, [bin(i, add, l_x, fld(this, f_xBorder)), bin(i, add, l_y, fld(this, f_yBorder))]), send(fld(this, f_rawRectangle), jm_getWidth, []), send(fld(this, f_rawRectangle), jm_getHeight, [])])),
            local(l_point, send(fld(this, f_rectangleP), jm_getPoint, [])),
            set(fld(this, f_animationX), send(l_point, jm_getX, [])),
            set(fld(this, f_animationY), send(l_point, jm_getY, [])),
            set(fld(this, f_hintAnimationY), bin(i, sub, fld(this, f_animationY), 32))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "updateRectangle", l_e]))])], none)]).

    
jmethod('JcTouchButton', i, jm_getCellPosition, [],
    [nop,
        ret(fld(this, f_cellPositionP))]).

    
jmethod('JcTouchButton', i, jm_getRectangle, [],
    [nop,
        ret(fld(this, f_rectangleP))]).

    
jmethod('JcTouchButton', i, jm_getTouchButtonInput, [],
    [nop,
        ret(fld(this, f_touchButtonInput))]).

    
jmethod('JcTouchButton', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
        do(send(l_stringBuffer, jm_append, ["TouchButton: "])),
        do(send(l_stringBuffer, jm_append, [send(l_stringUtil, jm_toString, [send(this, jm_getRectangle, [])])])),
        do(send(l_stringBuffer, jm_append, [" CellPosition: "])),
        do(send(l_stringBuffer, jm_append, [send(l_stringUtil, jm_toString, [fld(this, f_cellPositionP)])])),
        do(send(l_stringBuffer, jm_append, [" xBorder: "])),
        do(send(l_stringBuffer, jm_appendint, [fld(this, f_xBorder)])),
        do(send(l_stringBuffer, jm_append, [" yBorder: "])),
        do(send(l_stringBuffer, jm_appendint, [fld(this, f_yBorder)])),
        ret(send(l_stringBuffer, jm_toString, []))]).

