% Generated Code Do Not Modify

jclass('JcTouchButtonRecognizer', 'JObject', [], [f_logUtil = null, f_rectangleCollisionUtil = null, f_upGameKeyEventHandler = null, f_downGameKeyEventHandler = null, f_lastPressedTouchButtonInput = null, f_currentlyPressedTouchButtonSingleton = null, f_releaseHelper = null], [], 'org.allbinary.input.motion.button', class).

jmethod('JcTouchButtonRecognizer', s, jclinit, [],
    [nop]).

    
jmethod('JcTouchButtonRecognizer', s, jnew, [],
    [ret(alloc('JcTouchButtonRecognizer', jinit_JcTouchButtonRecognizer, [], false))]).

jmethod('JcTouchButtonRecognizer', i, jinit_JcTouchButtonRecognizer, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_rectangleCollisionUtil), scall('JcRectangleCollisionUtil', jm_getInstance, [])),
        set(fld(this, f_upGameKeyEventHandler), scall('JcUpGameKeyEventHandler', jm_getInstance, [])),
        set(fld(this, f_downGameKeyEventHandler), scall('JcDownGameKeyEventHandler', jm_getInstance, [])),
        set(fld(this, f_lastPressedTouchButtonInput), fld(scall('JcBasicTouchInputFactory', jm_getInstance, []), f_NONE)),
        set(fld(this, f_currentlyPressedTouchButtonSingleton), scall('JcCurrentlyPressedTouchButtonSingleton', jm_getInstance, [])),
        if(send(scall('JcTouchScreenFactory', jm_getInstance, []), jm_isMultiTouch, []), [
            set(fld(this, f_releaseHelper), new('JcMultitouchReleaseHelper', [this]))], [
            set(fld(this, f_releaseHelper), new('JcReleaseHelper', [this]))])]).

    
jmethod('JcTouchButtonRecognizer', i, jm_processRelease, [l_touchButtonInput, l_deviceId],
    [nop,
        do(send(fld(this, f_releaseHelper), jm_release, [l_touchButtonInput, l_deviceId])),
        local(l_gameKeyEvent, send(l_touchButtonInput, jm_getGameKeyEvent, [])),
        do(send(fld(this, f_upGameKeyEventHandler), jm_fireEvent, [l_gameKeyEvent])),
        do(send(send(fld(this, f_upGameKeyEventHandler), jm_getInstanceForDevice, [l_deviceId]), jm_fireEvent, [l_gameKeyEvent])),
        do(send(fld(this, f_currentlyPressedTouchButtonSingleton), jm_remove, [l_touchButtonInput]))]).

    
jmethod('JcTouchButtonRecognizer', i, jm_releaseTouchButtonInput, [l_x, l_y, l_deviceId],
    [nop,
        local(l_touchButtonInput, fld(this, f_lastPressedTouchButtonInput)),
        if(send(fld(this, f_currentlyPressedTouchButtonSingleton), jm_contains, [l_touchButtonInput]), [
            set(fld(this, f_lastPressedTouchButtonInput), fld(scall('JcBasicTouchInputFactory', jm_getInstance, []), f_NONE)),
            do(send(this, jm_processRelease, [l_touchButtonInput, l_deviceId])),
            ret(true)], [
            local(l_list, send(scall('JcTouchButtonFactory', jm_getInstance, []), jm_getList, [])),
            local(l_rectangle, null),
            local(l_point, null),
            local(l_touchButton, null),
            for([local(l_index, bin(i, sub, send(l_list, jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
                set(l_touchButton, idx(fld(l_list, f_objectArray), l_index)),
                set(l_rectangle, send(l_touchButton, jm_getRectangle, [])),
                set(l_point, send(l_rectangle, jm_getPoint, [])),
                if(send(fld(this, f_rectangleCollisionUtil), jm_isInside, [send(l_point, jm_getX, []), send(l_point, jm_getY, []), send(l_rectangle, jm_getMaxX, []), send(l_rectangle, jm_getMaxY, []), l_x, l_y]), [
                    set(l_touchButtonInput, send(l_touchButton, jm_getTouchButtonInput, [])),
                    do(send(this, jm_processRelease, [l_touchButtonInput, l_deviceId])),
                    ret(true)], [])])]),
        ret(false)]).

    
jmethod('JcTouchButtonRecognizer', i, jm_pressTouchButtonInput, [l_x, l_y, l_deviceId],
    [nop,
        local(l_list, send(scall('JcTouchButtonFactory', jm_getInstance, []), jm_getList, [])),
        local(l_rectangle, null),
        local(l_point, null),
        local(l_touchButton, null),
        local(l_touchButtonInput, null),
        local(l_gameKeyEvent, null),
        for([local(l_index, bin(i, sub, send(l_list, jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            set(l_touchButton, idx(fld(l_list, f_objectArray), l_index)),
            set(l_rectangle, send(l_touchButton, jm_getRectangle, [])),
            set(l_point, send(l_rectangle, jm_getPoint, [])),
            if(send(fld(this, f_rectangleCollisionUtil), jm_isInside, [send(l_point, jm_getX, []), send(l_point, jm_getY, []), send(l_rectangle, jm_getMaxX, []), send(l_rectangle, jm_getMaxY, []), l_x, l_y]), [
                set(l_touchButtonInput, send(l_touchButton, jm_getTouchButtonInput, [])),
                if(not(send(fld(this, f_currentlyPressedTouchButtonSingleton), jm_contains, [l_touchButtonInput])), [
                    do(send(fld(this, f_releaseHelper), jm_release, [l_touchButtonInput, l_deviceId])),
                    set(fld(this, f_lastPressedTouchButtonInput), l_touchButtonInput),
                    do(send(fld(this, f_currentlyPressedTouchButtonSingleton), jm_add, [l_touchButtonInput])),
                    set(l_gameKeyEvent, send(l_touchButtonInput, jm_getGameKeyEvent, [])),
                    do(send(fld(this, f_downGameKeyEventHandler), jm_fireEvent, [l_gameKeyEvent])),
                    do(send(send(fld(this, f_downGameKeyEventHandler), jm_getInstanceForDevice, [l_deviceId]), jm_fireEvent, [l_gameKeyEvent]))], []),
                ret(true)], [])]),
        ret(false)]).

