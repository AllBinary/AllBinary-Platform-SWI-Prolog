% Generated Code Do Not Modify

jclass('JcImmediateCommandFormInputProcessor', 'JcCommandFormInputProcessor', [], [f_timeHelper = null, f_gameCommandCanvas = null], [], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcImmediateCommandFormInputProcessor', s, jclinit, [],
    [nop,
        do(scall('JcCommandFormInputProcessor', jclinit, []))]).

    
jmethod('JcImmediateCommandFormInputProcessor', s, jnew, [l_gameKeyEventList, l_playerInputId, l_gameCommandCanvas, l_form],
    [ret(alloc('JcImmediateCommandFormInputProcessor', jinit_JcImmediateCommandFormInputProcessor, [l_gameKeyEventList, l_playerInputId, l_gameCommandCanvas, l_form], false))]).

jmethod('JcImmediateCommandFormInputProcessor', i, jinit_JcImmediateCommandFormInputProcessor, [l_gameKeyEventList, l_playerInputId, l_gameCommandCanvas, l_form],
    [nop,
        do(nv(this, 'JcCommandFormInputProcessor', jinit_JcCommandFormInputProcessor, [l_gameKeyEventList, l_playerInputId, l_gameCommandCanvas, l_form])),
        set(fld(this, f_timeHelper), new('JcTimeDelayHelper', [25])),
        set(fld(this, f_gameCommandCanvas), l_gameCommandCanvas)]).

    
jmethod('JcImmediateCommandFormInputProcessor', i, jm_onPressGameKeyEvent, [l_gameKeyEvent],
    [nop,
        try([
            do(sup(this, 'JcCommandFormInputProcessor', jm_onPressGameKeyEvent, [l_gameKeyEvent])),
            if(send(fld(this, f_timeHelper), jm_isTimeTNT, []), [
                do(send(this, jm_processInputList, [])),
                do(send(fld(fld(this, f_gameCommandCanvas), f_repaintBehavior), jm_onChangeRepaint, [send(this, jm_getCanvas, [])]))], [])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_gameInputStrings), f_ON_PRESS_GAME_KEY), l_e]))])], none)]).

    
jmethod('JcImmediateCommandFormInputProcessor', i, jm_onDownGameKeyEvent, [l_gameKeyEvent],
    [nop,
        try([
            do(sup(this, 'JcCommandFormInputProcessor', jm_onDownGameKeyEvent, [l_gameKeyEvent])),
            if(send(fld(this, f_timeHelper), jm_isTimeTNT, []), [
                do(send(this, jm_processInputList, [])),
                do(send(fld(fld(this, f_gameCommandCanvas), f_repaintBehavior), jm_onChangeRepaint, [send(this, jm_getCanvas, [])]))], [])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_gameInputStrings), f_ON_DOWN_GAME_KEY), l_e]))])], none)]).

    
jmethod('JcImmediateCommandFormInputProcessor', i, jm_onUpGameKeyEvent, [l_gameKeyEvent],
    [nop,
        try([
            do(sup(this, 'JcCommandFormInputProcessor', jm_onUpGameKeyEvent, [l_gameKeyEvent])),
            if(send(fld(this, f_timeHelper), jm_isTimeTNT, []), [
                do(send(this, jm_processInputList, [])),
                do(send(fld(fld(this, f_gameCommandCanvas), f_repaintBehavior), jm_onChangeRepaint, [send(this, jm_getCanvas, [])]))], [])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_gameInputStrings), f_ON_UP_GAME_KEY), l_e]))])], none)]).

    
jmethod('JcImmediateCommandFormInputProcessor', i, jm_onMotionGestureEvent, [l_motionGestureEvent],
    [nop,
        try([
            do(sup(this, 'JcCommandFormInputProcessor', jm_onMotionGestureEvent, [l_motionGestureEvent])),
            if(send(fld(this, f_timeHelper), jm_isTimeTNT, []), [
                do(send(this, jm_processInputList, [])),
                do(send(fld(fld(this, f_gameCommandCanvas), f_repaintBehavior), jm_onChangeRepaint, [send(this, jm_getCanvas, [])]))], [])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "onMotionGestureEvent", l_e]))])], none)]).

