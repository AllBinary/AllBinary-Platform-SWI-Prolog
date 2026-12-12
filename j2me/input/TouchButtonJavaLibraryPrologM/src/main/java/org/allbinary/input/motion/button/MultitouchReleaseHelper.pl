% Generated Code Do Not Modify

jclass('JcMultitouchReleaseHelper', 'JcReleaseHelper', [], [], [], 'org.allbinary.input.motion.button', class).

jmethod('JcMultitouchReleaseHelper', s, jclinit, [],
    [nop,
        do(scall('JcReleaseHelper', jclinit, []))]).

    
jmethod('JcMultitouchReleaseHelper', s, jnew, [l_touchButtonRecognizer],
    [ret(alloc('JcMultitouchReleaseHelper', jinit_JcMultitouchReleaseHelper, [l_touchButtonRecognizer], false))]).

jmethod('JcMultitouchReleaseHelper', i, jinit_JcMultitouchReleaseHelper, [l_touchButtonRecognizer],
    [nop,
        do(nv(this, 'JcReleaseHelper', jinit_JcReleaseHelper, [l_touchButtonRecognizer]))]).

    
jmethod('JcMultitouchReleaseHelper', i, jm_release, [l_touchButtonInput, l_deviceId],
    [nop,
        if(any([and(ne(l_touchButtonInput, null), not(inst(l_touchButtonInput, 'JcTouchButtonInput')))]), [ret(sup(this, 'JcReleaseHelper', jm_release, [l_touchButtonInput, l_deviceId]))], []),
        local(l_cancelTouchButtonInput, send(scall('JcCancelTouchButtonInputFactory', jm_getInstance, []), jm_getCancel, [l_touchButtonInput])),
        local(l_nextTouchButtonInput, null),
        local(l_gameKeyEvent, null),
        for([local(l_index, bin(i, sub, send(fld(fld(this, f_touchButtonRecognizer), f_currentlyPressedTouchButtonSingleton), jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            set(l_nextTouchButtonInput, send(fld(fld(this, f_touchButtonRecognizer), f_currentlyPressedTouchButtonSingleton), jm_get, [l_index])),
            if(eq(l_cancelTouchButtonInput, l_nextTouchButtonInput), [
                set(l_gameKeyEvent, send(l_nextTouchButtonInput, jm_getGameKeyEvent, [])),
                do(send(fld(fld(this, f_touchButtonRecognizer), f_upGameKeyEventHandler), jm_fireEvent, [l_gameKeyEvent])),
                do(send(send(fld(fld(this, f_touchButtonRecognizer), f_upGameKeyEventHandler), jm_getInstanceForDevice, [l_deviceId]), jm_fireEvent, [l_gameKeyEvent])),
                do(send(fld(fld(this, f_touchButtonRecognizer), f_currentlyPressedTouchButtonSingleton), jm_removeAt, [l_index]))], [])])]).

