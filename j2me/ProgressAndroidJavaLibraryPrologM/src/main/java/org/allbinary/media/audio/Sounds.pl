% Generated Code Do Not Modify

jclass('JcSounds', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_soundStrings = null, f_soundsFactoryInterface = null], [], 'org.allbinary.media.audio', class).

jmethod('JcSounds', s, jclinit, [],
    [nop]).

    
jmethod('JcSounds', s, jnew, [l_soundsFactoryInterface],
    [ret(alloc('JcSounds', jinit_JcSounds, [l_soundsFactoryInterface], false))]).

jmethod('JcSounds', i, jinit_JcSounds, [l_soundsFactoryInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_soundStrings), scall('JcSoundStrings', jm_getInstance, [])),
        set(fld(this, f_soundsFactoryInterface), l_soundsFactoryInterface)]).

    
jmethod('JcSounds', i, jm_init, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_INIT)])),
        local(l_commonLabels, scall('JcCommonLabels', jm_getInstance, [])),
        local(l_progressCanvas, scall('JcProgressCanvasFactory', jm_getInstance, [])),
        do(send(fld(this, f_soundsFactoryInterface), jm_init, [])),
        local(l_soundInterfaceArray, send(fld(this, f_soundsFactoryInterface), jm_getSoundInterfaceArray, [])),
        local(l_smallIntegerSingletonFactory, scall('JcSmallIntegerSingletonFactory', jm_getInstance, [])),
        local(l_indexInteger, null),
        local(l_indexString, null),
        local(l_stringBuffer, new('JcStringMaker', [])),
        for([local(l_i, 0)], cmp(lt, l_i, alen(l_soundInterfaceArray)), [do(pre(l_i, i, 1))], [
            local(l_soundInterfaceCanBeNull, idx(l_soundInterfaceArray, l_i)),
            if(ne(l_soundInterfaceCanBeNull, null), [
                set(l_indexInteger, send(l_smallIntegerSingletonFactory, jm_getAt, [l_i])),
                set(l_indexString, send(l_indexInteger, jm_toString, [])),
                do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
                do(send(l_stringBuffer, jm_append, [fld(l_commonLabels, f_INDEX_LABEL)])),
                do(send(l_stringBuffer, jm_append, [l_indexString])),
                do(send(l_stringBuffer, jm_append, [fld(fld(this, f_soundStrings), f_SOUND)])),
                do(send(l_stringBuffer, jm_append, [send(send(l_soundInterfaceCanBeNull, jm_getClass, []), jm_getName, [])])),
                do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(fld(this, f_commonStrings), f_INIT)])),
                do(send(l_soundInterfaceCanBeNull, jm_init, [])),
                do(send(l_progressCanvas, jm_addNormalPortion, [100, send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_soundStrings), f_INIT_SOUND)]), jm_append, [l_indexString]), jm_toString, [])]))], [])]),
        do(send(fld(this, f_soundsFactoryInterface), jm_setInitialized, [true])),
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_END), this, fld(fld(this, f_commonStrings), f_INIT)]))]).

    
jmethod('JcSounds', i, jm_stopAll, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_soundStrings), f_STOP_ALL)])),
        local(l_soundInterfaceArray, send(fld(this, f_soundsFactoryInterface), jm_getSoundInterfaceArray, [])),
        local(l_progressCanvas, scall('JcProgressCanvasFactory', jm_getInstance, [])),
        local(l_player, null),
        for([local(l_index, 0)], cmp(lt, l_index, alen(l_soundInterfaceArray)), [do(pre(l_index, i, 1))], [
            if(ne(idx(l_soundInterfaceArray, l_index), null), [
                set(l_player, send(idx(l_soundInterfaceArray, l_index), jm_getPlayerP, [])),
                if(ne(l_player, null), [
                    do(send(l_player, jm_stop, [])),
                    do(send(l_progressCanvas, jm_addPortion, [100, fld(fld(this, f_soundStrings), f_STOPPING_SOUND), l_index]))], [])], [])])]).

    
jmethod('JcSounds', i, jm_closeAll, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_soundStrings), f_CLOSE_ALL)])),
        local(l_soundInterfaceArray, send(fld(this, f_soundsFactoryInterface), jm_getSoundInterfaceArray, [])),
        local(l_progressCanvas, scall('JcProgressCanvasFactory', jm_getInstance, [])),
        local(l_player, null),
        for([local(l_index, 0)], cmp(lt, l_index, alen(l_soundInterfaceArray)), [do(pre(l_index, i, 1))], [
            if(ne(idx(l_soundInterfaceArray, l_index), null), [
                set(l_player, send(idx(l_soundInterfaceArray, l_index), jm_getPlayerP, [])),
                if(ne(l_player, null), [
                    do(send(l_player, jm_close, [])),
                    do(send(l_progressCanvas, jm_addPortion, [100, fld(fld(this, f_soundStrings), f_CLOSING_SOUND), l_index]))], [])], [])])]).

