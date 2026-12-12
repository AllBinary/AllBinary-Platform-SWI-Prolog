% Generated Code Do Not Modify

jclass('JcFullTouchButton', 'JcTouchButton', [], [], [], 'org.allbinary.input.motion.button', class).

jmethod('JcFullTouchButton', s, jclinit, [],
    [nop,
        do(scall('JcTouchButton', jclinit, []))]).

    
jmethod('JcFullTouchButton', s, jm_createButton, [l_touchButtonInput, l_touchButtonResource, l_rawRectangle, l_cellPosition, l_xBorder, l_yBorder],
    [nop,
        ret(new('JcFullTouchButton', [l_touchButtonInput, send(send(scall('JcFeaturedAnimationInterfaceFactoryInterfaceFactory', jm_getInstance, []), jm_get, [fld(l_touchButtonResource, f_RESOURCE)]), jm_getInstance, [0]), send(send(scall('JcFeaturedAnimationInterfaceFactoryInterfaceFactory', jm_getInstance, []), jm_get, [fld(l_touchButtonResource, f_HINT)]), jm_getInstance, [0]), l_rawRectangle, l_cellPosition, l_xBorder, l_yBorder]))]).

    
jmethod('JcFullTouchButton', s, jnew, [l_touchButtonInput, l_animationInterface, l_hintAnimationInterface, l_rawRectangle, l_cellPosition, l_xBorder, l_yBorder],
    [ret(alloc('JcFullTouchButton', jinit_JcFullTouchButton, [l_touchButtonInput, l_animationInterface, l_hintAnimationInterface, l_rawRectangle, l_cellPosition, l_xBorder, l_yBorder], false))]).

jmethod('JcFullTouchButton', i, jinit_JcFullTouchButton, [l_touchButtonInput, l_animationInterface, l_hintAnimationInterface, l_rawRectangle, l_cellPosition, l_xBorder, l_yBorder],
    [nop,
        do(nv(this, 'JcTouchButton', jinit_JcTouchButton, [l_touchButtonInput, l_animationInterface, l_hintAnimationInterface, l_rawRectangle, l_cellPosition, l_xBorder, l_yBorder]))]).

    
jmethod('JcFullTouchButton', i, jm_updateRectangle, [],
    [nop,
        try([
            local(l_pointFactory, scall('JcPointFactory', jm_getInstance, [])),
            local(l_x, bin(i, mul, send(fld(this, f_rawRectangle), jm_getWidth, []), send(fld(this, f_cellPositionP), jm_getColumn, []))),
            local(l_y, bin(i, mul, send(fld(this, f_rawRectangle), jm_getHeight, []), send(fld(this, f_cellPositionP), jm_getRow, []))),
            set(fld(this, f_rectangleP), new('JcRectangle', [send(l_pointFactory, jm_createXY, [l_x, l_y]), bin(i, add, send(fld(this, f_rawRectangle), jm_getWidth, []), bin(i, mul, 2, fld(this, f_xBorder))), bin(i, add, send(fld(this, f_rawRectangle), jm_getHeight, []), bin(i, mul, 2, fld(this, f_yBorder)))])),
            local(l_point, send(fld(this, f_rectangleP), jm_getPoint, [])),
            set(fld(this, f_animationX), bin(i, add, send(l_point, jm_getX, []), fld(this, f_xBorder))),
            set(fld(this, f_animationY), bin(i, add, send(l_point, jm_getY, []), fld(this, f_yBorder))),
            set(fld(this, f_hintAnimationY), bin(i, shr, bin(i, sub, fld(this, f_animationY), send(fld(this, f_rectangleP), jm_getHeight, [])), 1))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "updateRectangle", l_e]))])], none)]).

