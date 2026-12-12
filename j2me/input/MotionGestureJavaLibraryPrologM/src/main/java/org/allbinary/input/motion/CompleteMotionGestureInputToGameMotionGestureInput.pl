% Generated Code Do Not Modify

jclass('JcCompleteMotionGestureInputToGameMotionGestureInput', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.input.motion', class).

jmethod('JcCompleteMotionGestureInputToGameMotionGestureInput', s, jclinit, [],
    [nop,
        set(sf('JcCompleteMotionGestureInputToGameMotionGestureInput', 'instance'), new('JcCompleteMotionGestureInputToGameMotionGestureInput', []))]).

jmethod('JcCompleteMotionGestureInputToGameMotionGestureInput', s, jnew, [],
    [ret(alloc('JcCompleteMotionGestureInputToGameMotionGestureInput', jinit_JcCompleteMotionGestureInputToGameMotionGestureInput, [], false))]).

jmethod('JcCompleteMotionGestureInputToGameMotionGestureInput', i, jinit_JcCompleteMotionGestureInputToGameMotionGestureInput, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcCompleteMotionGestureInputToGameMotionGestureInput', s, jm_getInstance, [],
    [nop,
        ret(sf('JcCompleteMotionGestureInputToGameMotionGestureInput', 'instance'))]).

    
jmethod('JcCompleteMotionGestureInputToGameMotionGestureInput', i, jm_init, [],
    [nop,
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        try([
            do(scall('JcPreLogUtil', jm_put, ["Compound Motion Gestures", this, fld(l_commonStrings, f_INIT)])),
            local(l_motionGestureConfiguration, scall('JcMotionGestureConfigurationFactory', jm_getInstance, [])),
            local(l_touchMotionGestureFactory, scall('JcTouchMotionGestureFactory', jm_getInstance, [])),
            local(l_list, new('JcBasicArrayListD', [])),
            do(send(l_list, jm_add, [fld(l_touchMotionGestureFactory, f_DIAGONAL_DOWN_LEFT)])),
            do(send(l_motionGestureConfiguration, jm_addMotionGestureAction, [l_list, scall('JcDiagonalDownLeftTouchInputToGameKeyEventAction', jm_getInstance, [])])),
            set(l_list, new('JcBasicArrayListD', [])),
            do(send(l_list, jm_add, [fld(l_touchMotionGestureFactory, f_DIAGONAL_DOWN_RIGHT)])),
            do(send(l_motionGestureConfiguration, jm_addMotionGestureAction, [l_list, scall('JcDiagonalDownRightTouchInputToGameKeyEventAction', jm_getInstance, [])])),
            set(l_list, new('JcBasicArrayListD', [])),
            do(send(l_list, jm_add, [fld(l_touchMotionGestureFactory, f_DIAGONAL_UP_LEFT)])),
            do(send(l_motionGestureConfiguration, jm_addMotionGestureAction, [l_list, scall('JcDiagonalUpLeftTouchInputToGameKeyEventAction', jm_getInstance, [])])),
            set(l_list, new('JcBasicArrayListD', [])),
            do(send(l_list, jm_add, [fld(l_touchMotionGestureFactory, f_DIAGONAL_UP_RIGHT)])),
            do(send(l_motionGestureConfiguration, jm_addMotionGestureAction, [l_list, scall('JcDiagonalUpRightTouchInputToGameKeyEventAction', jm_getInstance, [])])),
            set(l_list, new('JcBasicArrayListD', [])),
            do(send(l_list, jm_add, [fld(l_touchMotionGestureFactory, f_LEFT)])),
            do(send(l_motionGestureConfiguration, jm_addMotionGestureAction, [l_list, scall('JcLeftTouchInputToGameKeyEventAction', jm_getInstance, [])])),
            set(l_list, new('JcBasicArrayListD', [])),
            do(send(l_list, jm_add, [fld(l_touchMotionGestureFactory, f_RIGHT)])),
            do(send(l_motionGestureConfiguration, jm_addMotionGestureAction, [l_list, scall('JcRightTouchInputToGameKeyEventAction', jm_getInstance, [])])),
            set(l_list, new('JcBasicArrayListD', [])),
            do(send(l_list, jm_add, [fld(l_touchMotionGestureFactory, f_DOWN)])),
            do(send(l_motionGestureConfiguration, jm_addMotionGestureAction, [l_list, scall('JcDownTouchInputToGameKeyEventAction', jm_getInstance, [])])),
            set(l_list, new('JcBasicArrayListD', [])),
            do(send(l_list, jm_add, [fld(l_touchMotionGestureFactory, f_UP)])),
            do(send(l_motionGestureConfiguration, jm_addMotionGestureAction, [l_list, scall('JcUpTouchInputToGameKeyEventAction', jm_getInstance, [])])),
            set(l_list, new('JcBasicArrayListD', [])),
            do(send(l_list, jm_add, [fld(l_touchMotionGestureFactory, f_RELEASED)])),
            do(send(l_motionGestureConfiguration, jm_addMotionGestureAction, [l_list, scall('JcReleaseTouchInputToGameKeyEventAction', jm_getInstance, [])]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_INIT), l_e]))])], none)]).

