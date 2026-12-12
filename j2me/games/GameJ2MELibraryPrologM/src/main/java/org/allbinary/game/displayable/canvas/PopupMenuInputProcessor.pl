% Generated Code Do Not Modify

jclass('JcPopupMenuInputProcessor', 'JcBasicMenuInputProcessor', [], [f_rectangleCollisionUtil = null, f_CLICK_DELAY = 0, f_clickTimeHelper = null, f_rectangle = null], [], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcPopupMenuInputProcessor', s, jclinit, [],
    [nop,
        do(scall('JcBasicMenuInputProcessor', jclinit, []))]).

    
jmethod('JcPopupMenuInputProcessor', s, jnew, [l_gameKeyEventList, l_playerInputId, l_gameCanvas, l_rectangle],
    [ret(alloc('JcPopupMenuInputProcessor', jinit_JcPopupMenuInputProcessor, [l_gameKeyEventList, l_playerInputId, l_gameCanvas, l_rectangle], false))]).

jmethod('JcPopupMenuInputProcessor', i, jinit_JcPopupMenuInputProcessor, [l_gameKeyEventList, l_playerInputId, l_gameCanvas, l_rectangle],
    [nop,
        do(nv(this, 'JcBasicMenuInputProcessor', jinit_JcBasicMenuInputProcessor, [l_gameKeyEventList, l_playerInputId, l_gameCanvas])),
        set(fld(this, f_rectangleCollisionUtil), scall('JcRectangleCollisionUtil', jm_getInstance, [])),
        set(fld(this, f_CLICK_DELAY), 120),
        set(fld(this, f_clickTimeHelper), new('JcTimeDelayHelper', [fld(this, f_CLICK_DELAY)])),
        set(fld(this, f_rectangle), l_rectangle)]).

    
jmethod('JcPopupMenuInputProcessor', i, jm_init, [l_rectangle],
    [nop,
        set(fld(this, f_rectangle), l_rectangle)]).

    
jmethod('JcPopupMenuInputProcessor', i, jm_processInput, [l_key],
    [nop,
        if(eq(l_key, sf('JcCanvas', 'KEY_STAR')), [
            local(l_gameCanvas, send(this, jm_getCanvas, [])),
            do(send(l_gameCanvas, jm_toggleMenu, [])),
            ret(1)], []),
        ret(0)]).

    
jmethod('JcPopupMenuInputProcessor', i, jm_processInputList, [],
    [nop,
        try([
            local(l_motionInputsIndex, send(this, jm_processMotionInputs, [])),
            local(l_list, send(this, jm_getGameKeyEventList, [])),
            local(l_size, send(l_list, jm_size, [])),
            local(l_key, 0),
            local(l_gameKeyEvent, null),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                set(l_gameKeyEvent, idx(fld(l_list, f_objectArray), l_index)),
                if(ne(l_gameKeyEvent, null), [
                    set(l_key, send(l_gameKeyEvent, jm_getKey, [])),
                    if(eq(send(this, jm_processInput, [l_key]), 1), [
                        break], [])], [])]),
            do(send(this, jm_clear, [])),
            if(or(cmp(gt, l_size, 0), cmp(ge, l_motionInputsIndex, 0)), [
                ret(1)], [
                ret(neg(i, 1))])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(scall('JcGameInputStrings', jm_getInstance, []), f_PROCESS_INPUT), l_e])),
            ret(neg(i, 1))])], none)]).

    
jmethod('JcPopupMenuInputProcessor', i, jm_processMotionInputs, [],
    [nop,
        local(l_lastIndex, bin(i, sub, send(fld(this, f_motionGestureEventList), jm_size, []), 1)),
        if(cmp(ge, l_lastIndex, 0), [
            local(l_motionGestureEvent, idx(fld(fld(this, f_motionGestureEventList), f_objectArray), l_lastIndex)),
            do(send(this, jm_processMotionInput, [l_motionGestureEvent]))], []),
        do(send(fld(this, f_motionGestureEventList), jm_clear, [])),
        ret(l_lastIndex)]).

    
jmethod('JcPopupMenuInputProcessor', i, jm_processMotionInput, [l_motionGestureEvent],
    [nop,
        if(eq(l_motionGestureEvent, null), [
            do(send(fld(this, f_logUtil), jm_putF, ["Exception: Bug", this, fld(fld(this, f_gameInputStrings), f_PROCESS_MOTION_INPUT)])),
            ret], []),
        local(l_touchMotionGestureFactory, scall('JcTouchMotionGestureFactory', jm_getInstance, [])),
        local(l_motionGestureInput, send(l_motionGestureEvent, jm_getMotionGesture, [])),
        if(eq(l_motionGestureInput, fld(l_touchMotionGestureFactory, f_RELEASED)), [
            local(l_point, send(l_motionGestureEvent, jm_getCurrentPoint, [])),
            local(l_rectPoint, send(fld(this, f_rectangle), jm_getPoint, [])),
            if(send(fld(this, f_rectangleCollisionUtil), jm_isInside, [send(l_rectPoint, jm_getX, []), send(l_rectPoint, jm_getY, []), bin(i, add, send(fld(this, f_rectangle), jm_getMaxX, []), 20), send(fld(this, f_rectangle), jm_getMaxY, []), send(l_point, jm_getX, []), send(l_point, jm_getY, [])]), [
                if(send(fld(this, f_clickTimeHelper), jm_isTimeTNT, []), [
                    local(l_gameCanvas, send(this, jm_getCanvas, [])),
                    do(send(l_gameCanvas, jm_toggleMenu, []))], [])], [])], [])]).

