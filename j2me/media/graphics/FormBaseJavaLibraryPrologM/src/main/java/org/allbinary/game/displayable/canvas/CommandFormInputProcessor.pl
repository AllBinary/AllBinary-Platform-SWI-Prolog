% Generated Code Do Not Modify

jclass('JcCommandFormInputProcessor', 'JcBasicMenuInputProcessor', [], [f_MOTION_GESTURE_SOURCE_ID = 0, f_CLICK_DELAY = 0, f_clickTimeHelper = null, f_DOUBLE_CLICK_DELAY = 0, f_doubleClickTimeHelper = null, f_isSingleKeyProcessing = false, f_form = null, f_hasPressed = false, f_PROCESS_COMMAND = null, f_NAME_LABEL = null], [], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcCommandFormInputProcessor', s, jclinit, [],
    [nop,
        do(scall('JcBasicMenuInputProcessor', jclinit, []))]).

    
jmethod('JcCommandFormInputProcessor', s, jnew, [l_gameKeyEventList, l_playerInputId, l_gameCanvas, l_form],
    [ret(alloc('JcCommandFormInputProcessor', jinit_JcCommandFormInputProcessor, [l_gameKeyEventList, l_playerInputId, l_gameCanvas, l_form], false))]).

jmethod('JcCommandFormInputProcessor', i, jinit_JcCommandFormInputProcessor, [l_gameKeyEventList, l_playerInputId, l_gameCanvas, l_form],
    [nop,
        do(nv(this, 'JcBasicMenuInputProcessor', jinit_JcBasicMenuInputProcessor, [l_gameKeyEventList, l_playerInputId, l_gameCanvas])),
        set(fld(this, f_MOTION_GESTURE_SOURCE_ID), fld(scall('JcGameKeyEventFactory', jm_getInstance, []), f_MOTION_GESTURE_SOURCE_ID)),
        set(fld(this, f_CLICK_DELAY), 150),
        set(fld(this, f_clickTimeHelper), new('JcTimeDelayHelper', [fld(this, f_CLICK_DELAY)])),
        set(fld(this, f_DOUBLE_CLICK_DELAY), 1200),
        set(fld(this, f_doubleClickTimeHelper), new('JcTimeDelayHelper', [fld(this, f_DOUBLE_CLICK_DELAY)])),
        set(fld(this, f_isSingleKeyProcessing), send(scall('JcInputFeatureFactory', jm_getInstance, []), jm_isSingleKeyProcessing, [])),
        set(fld(this, f_hasPressed), false),
        set(fld(this, f_PROCESS_COMMAND), "processCommand"),
        set(fld(this, f_NAME_LABEL), " ScrollSelectionForm: "),
        set(fld(this, f_form), l_form)]).

    
jmethod('JcCommandFormInputProcessor', i, jm_processInput, [l_key],
    [nop,
        if(or(or(or(eq(l_key, sf('JcCanvas', 'LEFT')), eq(l_key, sf('JcCanvas', 'RIGHT'))), eq(l_key, sf('JcCanvas', 'UP'))), eq(l_key, sf('JcCanvas', 'DOWN'))), [
            do(send(scall('JcPrimaryPlayerQueueFactory', jm_getInstance, []), jm_add, [scall('JcSelectSound', jm_getInstance, [])])),
            do(send(fld(this, f_form), jm_processInputKey, [l_key])),
            ret(1)], [
            if(eq(l_key, sf('JcCanvas', 'FIRE')), [
            do(send(scall('JcPrimaryPlayerQueueFactory', jm_getInstance, []), jm_add, [scall('JcSelectSound', jm_getInstance, [])])),
            ret(send(this, jm_processCommand, []))], [])]),
        ret(0)]).

    
jmethod('JcCommandFormInputProcessor', i, jm_processCommand, [],
    [nop,
        local(l_commandCurrentSelectionForm, fld(this, f_form)),
        local(l_command, send(l_commandCurrentSelectionForm, jm_getSelectedCommand, [])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_command, jm_toString, []), this, fld(this, f_PROCESS_COMMAND)])),
        local(l_features, scall('JcFeatures', jm_getInstance, [])),
        local(l_openGLFeatureFactory, scall('JcOpenGLFeatureFactory', jm_getInstance, [])),
        if(and(and(sf('JcSWTUtil', 'isSWT'), send(l_features, jm_isFeature, [fld(l_openGLFeatureFactory, f_OPENGL)])), ne(l_command, fld(scall('JcGameCommandsFactory', jm_getInstance, []), f_EXIT_COMMAND))), [
            do(send(new('JcCommandRunnable', [this, l_command]), jm_run, []))], [
            do(send(scall('JcPrimaryThreadPool', jm_getInstance, []), jm_runTask, [new('JcCommandRunnable', [this, l_command])]))]),
        if(eq(l_command, fld(scall('JcGameCommandsFactory', jm_getInstance, []), f_QUIT_COMMAND)), [
            ret(neg(i, 1))], [
            ret(1)])]).

    
jmethod('JcCommandFormInputProcessor', i, jm_processInputList, [],
    [nop,
        try([
            local(l_motionInputsIndex, send(this, jm_processMotionInputs, [])),
            local(l_list, send(this, jm_getGameKeyEventList, [])),
            local(l_size, send(l_list, jm_size, [])),
            local(l_key, 0),
            local(l_gameKeyEvent, null),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                set(l_gameKeyEvent, idx(fld(l_list, f_objectArray), l_index)),
                set(l_key, send(l_gameKeyEvent, jm_getKey, [])),
                if(ne(send(l_gameKeyEvent, jm_getSourceId, []), fld(this, f_MOTION_GESTURE_SOURCE_ID)), [
                    if(eq(send(this, jm_processInput, [l_key]), 1), [
                        break], [])], [])]),
            do(send(this, jm_clear, [])),
            if(or(cmp(gt, l_size, 0), cmp(ge, l_motionInputsIndex, 0)), [
                ret(1)], [
                ret(neg(i, 1))])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_gameInputStrings), f_PROCESS_INPUT), l_e])),
            ret(neg(i, 1))])], none)]).

    
jmethod('JcCommandFormInputProcessor', i, jm_processMotionInputs, [],
    [nop,
        local(l_lastIndex, bin(i, sub, send(fld(this, f_motionGestureEventList), jm_size, []), 1)),
        if(cmp(ge, l_lastIndex, 0), [
            local(l_motionGestureEvent, idx(fld(fld(this, f_motionGestureEventList), f_objectArray), l_lastIndex)),
            do(send(this, jm_processMotionInput, [l_motionGestureEvent]))], []),
        do(send(fld(this, f_motionGestureEventList), jm_clear, [])),
        ret(l_lastIndex)]).

    
jmethod('JcCommandFormInputProcessor', i, jm_processMotionInput, [l_motionGestureEvent],
    [nop,
        local(l_touchMotionGestureFactory, scall('JcTouchMotionGestureFactory', jm_getInstance, [])),
        local(l_motionGestureInput, send(l_motionGestureEvent, jm_getMotionGesture, [])),
        if(eq(l_motionGestureInput, fld(l_touchMotionGestureFactory, f_RELEASED)), [
            local(l_point, send(l_motionGestureEvent, jm_getCurrentPoint, [])),
            if(send(fld(this, f_form), jm_isInForm, [l_point]), [
                local(l_index, send(fld(this, f_form), jm_getSelectedIndexForPoint, [l_point])),
                if(ne(l_index, neg(i, 1)), [
                    do(send(scall('JcPrimaryPlayerQueueFactory', jm_getInstance, []), jm_add, [scall('JcSelectSound', jm_getInstance, [])])),
                    if(eq(l_index, send(fld(this, f_form), jm_getSelectedIndex, [])), [
                        if(send(fld(this, f_clickTimeHelper), jm_isTimeTNT, []), [
                            do(send(this, jm_processCommand, []))], [])], [
                        do(send(fld(this, f_form), jm_setSelectedIndex, [l_index]))])], [])], []),
            if(fld(this, f_hasPressed), [
                if(not(send(fld(this, f_doubleClickTimeHelper), jm_isTimeTNT, [])), [
                    do(send(fld(this, f_logUtil), jm_putF, ["Double Press", this, fld(fld(this, f_gameInputStrings), f_PROCESS_MOTION_INPUT)])),
                    do(send(this, jm_processCommand, []))], []),
                set(fld(fld(this, f_doubleClickTimeHelper), f_delay), fld(this, f_DOUBLE_CLICK_DELAY)),
                do(send(fld(this, f_doubleClickTimeHelper), jm_setStartTimeTNT, []))], []),
            set(fld(this, f_hasPressed), false)], [
            if(eq(l_motionGestureInput, fld(l_touchMotionGestureFactory, f_PRESSED)), [
            set(fld(fld(this, f_doubleClickTimeHelper), f_delay), 0),
            set(fld(this, f_hasPressed), true)], [])])]).

    
jmethod('JcCommandFormInputProcessor', i, jm_toString, [],
    [nop,
        ret(send(send(send(send(new('JcStringMaker', []), jm_append, [sup(this, 'JcBasicMenuInputProcessor', jm_toString, [])]), jm_append, [fld(this, f_NAME_LABEL)]), jm_append, [send(fld(this, f_form), jm_toString, [])]), jm_toString, []))]).

