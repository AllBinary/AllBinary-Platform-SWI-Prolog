% Generated Code Do Not Modify

jclass('JcGameInput', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_gameKeyEventList = null, f_removalGameKeyEventList = null, f_isRemoveDuplicateKeyPresses = false], [], 'org.allbinary.game.input', class).

jmethod('JcGameInput', s, jclinit, [],
    [nop]).

    
jmethod('JcGameInput', s, jnew, [l_gameKeyEventList, l_removalGameKeyEventList],
    [ret(alloc('JcGameInput', jinit_JcGameInput, [l_gameKeyEventList, l_removalGameKeyEventList], false))]).

jmethod('JcGameInput', i, jinit_JcGameInput, [l_gameKeyEventList, l_removalGameKeyEventList],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_gameKeyEventList), l_gameKeyEventList),
        set(fld(this, f_removalGameKeyEventList), l_removalGameKeyEventList),
        set(fld(this, f_isRemoveDuplicateKeyPresses), send(scall('JcFeatures', jm_getInstance, []), jm_isFeature, [fld(scall('JcInputFeatureFactory', jm_getInstance, []), f_REMOVE_DUPLICATE_KEY_PRESSES)]))]).

    
jmethod('JcGameInput', i, jm_add, [l_gameKeyEvent],
    [nop,
        if(and(fld(this, f_isRemoveDuplicateKeyPresses), send(fld(this, f_gameKeyEventList), jm_contains, [l_gameKeyEvent])), [
            ret], []),
        if(ne(l_gameKeyEvent, null), [
            do(send(fld(this, f_gameKeyEventList), jm_add, [l_gameKeyEvent]))], [
            do(send(fld(this, f_logUtil), jm_putF, ["Danger Passed Null GameKeyEvent", this, fld(fld(this, f_commonStrings), f_ADD)]))])]).

    
jmethod('JcGameInput', i, jm_addForRemoval, [l_gameKeyEvent],
    [nop,
        do(send(fld(this, f_removalGameKeyEventList), jm_add, [l_gameKeyEvent]))]).

    
jmethod('JcGameInput', i, jm_isForRemoval, [l_gameKeyEvent],
    [nop,
        ret(send(fld(this, f_removalGameKeyEventList), jm_contains, [l_gameKeyEvent]))]).

    
jmethod('JcGameInput', i, jm_clear, [],
    [nop,
        do(send(fld(this, f_gameKeyEventList), jm_clear, []))]).

    
jmethod('JcGameInput', i, jm_removeNonAIInputGameKeyEvents, [],
    [nop,
        local(l_list, fld(this, f_gameKeyEventList)),
        local(l_gameKeyEvent, null),
        for([local(l_index, send(l_list, jm_size, []))], cmp(ge, pre(l_index, i, -1), 0), [], [
            set(l_gameKeyEvent, idx(fld(l_list, f_objectArray), l_index)),
            if(ne(send(l_gameKeyEvent, jm_getSourceId, []), 1), [
                do(send(l_list, jm_removeAt, [l_index]))], [])])]).

    
jmethod('JcGameInput', i, jm_update, [],
    [nop,
        local(l_removeList, fld(this, f_removalGameKeyEventList)),
        local(l_list, fld(this, f_gameKeyEventList)),
        local(l_size, send(l_removeList, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_anyType, idx(fld(l_removeList, f_objectArray), l_index)),
            for([local(l_index2, send(l_list, jm_size, []))], cmp(ge, pre(l_index2, i, -1), 0), [], [
                if(eq(idx(fld(l_list, f_objectArray), l_index2), l_anyType), [
                    do(send(l_list, jm_removeAt, [l_index2]))], [])])]),
        do(send(l_removeList, jm_clear, []))]).

    
jmethod('JcGameInput', i, jm_getRemovalGameKeyEventList, [],
    [nop,
        ret(fld(this, f_removalGameKeyEventList))]).

    
jmethod('JcGameInput', i, jm_getGameKeyEventList, [],
    [nop,
        ret(fld(this, f_gameKeyEventList))]).

