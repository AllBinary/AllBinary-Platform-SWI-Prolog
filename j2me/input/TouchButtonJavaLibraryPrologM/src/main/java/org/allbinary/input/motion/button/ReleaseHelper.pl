% Generated Code Do Not Modify

jclass('JcReleaseHelper', 'JObject', [], [f_touchButtonRecognizer = null], [], 'org.allbinary.input.motion.button', class).

jmethod('JcReleaseHelper', s, jclinit, [],
    [nop]).

    
jmethod('JcReleaseHelper', s, jnew, [l_touchButtonRecognizer],
    [ret(alloc('JcReleaseHelper', jinit_JcReleaseHelper, [l_touchButtonRecognizer], false))]).

jmethod('JcReleaseHelper', i, jinit_JcReleaseHelper, [l_touchButtonRecognizer],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_touchButtonRecognizer), l_touchButtonRecognizer)]).

    
jmethod('JcReleaseHelper', i, jm_release, [l_touchButtonInput, l_deviceId],
    [nop,
        local(l_nextTouchButtonInput, null),
        local(l_gameKeyEvent, null),
        for([local(l_index, bin(i, sub, send(fld(fld(this, f_touchButtonRecognizer), f_currentlyPressedTouchButtonSingleton), jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            set(l_nextTouchButtonInput, send(fld(fld(this, f_touchButtonRecognizer), f_currentlyPressedTouchButtonSingleton), jm_get, [l_index])),
            set(l_gameKeyEvent, send(l_nextTouchButtonInput, jm_getGameKeyEvent, [])),
            do(send(fld(fld(this, f_touchButtonRecognizer), f_upGameKeyEventHandler), jm_fireEvent, [l_gameKeyEvent])),
            do(send(send(fld(fld(this, f_touchButtonRecognizer), f_upGameKeyEventHandler), jm_getInstanceForDevice, [l_deviceId]), jm_fireEvent, [l_gameKeyEvent])),
            do(send(fld(fld(this, f_touchButtonRecognizer), f_currentlyPressedTouchButtonSingleton), jm_removeAt, [l_index]))])]).

