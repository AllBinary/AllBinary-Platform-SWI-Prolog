% Generated Code Do Not Modify

jclass('JcAnimationDamageFloaters', 'JcDamageFloaters', [], [f_logUtil = null, f_layerInterface = null, f_animationInterfaceArray = null, f_circularIndexUtil = null, f_dx = 0, f_dy = 0], [], 'org.allbinary.game.combat.damage', class).

jmethod('JcAnimationDamageFloaters', s, jclinit, [],
    [nop,
        do(scall('JcDamageFloaters', jclinit, []))]).

    
jmethod('JcAnimationDamageFloaters', s, jnew, [l_layerInterface, l_animationInterfaceArray, l_dx, l_dy],
    [ret(alloc('JcAnimationDamageFloaters', jinit_JcAnimationDamageFloaters, [l_layerInterface, l_animationInterfaceArray, l_dx, l_dy], false))]).

jmethod('JcAnimationDamageFloaters', i, jinit_JcAnimationDamageFloaters, [l_layerInterface, l_animationInterfaceArray, l_dx, l_dy],
    [nop,
        do(nv(this, 'JcDamageFloaters', jinit_JcDamageFloaters, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_animationInterfaceArray), l_animationInterfaceArray),
        for([local(l_index, bin(i, sub, alen(fld(this, f_animationInterfaceArray)), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            do(send(idx(fld(this, f_animationInterfaceArray), l_index), jm_setFrame, [bin(i, sub, send(idx(fld(this, f_animationInterfaceArray), l_index), jm_getSize, []), 1)]))]),
        set(fld(this, f_layerInterface), l_layerInterface),
        set(fld(this, f_circularIndexUtil), scall('JcCircularIndexUtil', jm_createInstance, [alen(fld(this, f_animationInterfaceArray))])),
        set(fld(this, f_dx), l_dx),
        set(fld(this, f_dy), l_dy)]).

    
jmethod('JcAnimationDamageFloaters', i, jm_add, [l_damage],
    [nop,
        local(l_i, send(fld(this, f_circularIndexUtil), jm_getIndex, [])),
        do(send(idx(fld(this, f_animationInterfaceArray), l_i), jm_setFrame, [0])),
        do(send(fld(this, f_circularIndexUtil), jm_next, []))]).

    
jmethod('JcAnimationDamageFloaters', i, jm_paint, [l_graphics],
    [nop,
        try([
            local(l_viewPosition, send(fld(this, f_layerInterface), jm_getViewPosition, [])),
            local(l_x, send(l_viewPosition, jm_getX, [])),
            local(l_y, send(l_viewPosition, jm_getY, [])),
            for([local(l_index, 0)], cmp(lt, l_index, alen(fld(this, f_animationInterfaceArray))), [do(pre(l_index, i, 1))], [
                local(l_animationInterface, idx(fld(this, f_animationInterfaceArray), l_index)),
                if(cmp(lt, send(l_animationInterface, jm_getFrame, []), bin(i, sub, send(l_animationInterface, jm_getAnimationSize, []), 1)), [
                    local(l_delta, bin(i, mul, send(l_animationInterface, jm_getFrame, []), 20)),
                    do(send(l_animationInterface, jm_paintXY, [l_graphics, bin(i, add, l_x, fld(this, f_dx)), bin(i, add, bin(i, sub, l_y, l_delta), fld(this, f_dy))])),
                    do(send(l_animationInterface, jm_nextFrame, []))], [])])], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            local(l_canvasStrings, scall('JcCanvasStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_canvasStrings, f_PAINT), l_e]))])], none)]).

