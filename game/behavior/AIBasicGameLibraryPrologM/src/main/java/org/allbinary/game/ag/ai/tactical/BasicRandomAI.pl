% Generated Code Do Not Modify

jclass('JcBasicRandomAI', 'JcBasicAI', [], [f_i_random = 0, f_inputProbability = null, f_visitor = null, f_keyArray = null, f_myRandomFactory = null], [], 'org.allbinary.game.ag.ai.tactical', class).

jmethod('JcBasicRandomAI', s, jclinit, [],
    [nop,
        do(scall('JcBasicAI', jclinit, []))]).

    
jmethod('JcBasicRandomAI', s, jnew, [l_ownerLayerInterface, l_gameInput, l_inputProbability, l_visitor],
    [ret(alloc('JcBasicRandomAI', jinit_JcBasicRandomAI, [l_ownerLayerInterface, l_gameInput, l_inputProbability, l_visitor], false))]).

jmethod('JcBasicRandomAI', i, jinit_JcBasicRandomAI, [l_ownerLayerInterface, l_gameInput, l_inputProbability, l_visitor],
    [nop,
        do(nv(this, 'JcBasicAI', jinit_JcBasicAI, [l_ownerLayerInterface, l_gameInput])),
        set(fld(this, f_i_random), 0),
        set(fld(this, f_keyArray), arr([sf('JcCanvas', 'UP'), sf('JcCanvas', 'DOWN'), sf('JcCanvas', 'LEFT'), sf('JcCanvas', 'RIGHT'), sf('JcCanvas', 'KEY_NUM1'), sf('JcCanvas', 'KEY_NUM7'), sf('JcCanvas', 'KEY_NUM9')])),
        set(fld(this, f_myRandomFactory), scall('JcMyRandomFactory', jm_getInstance, [])),
        set(fld(this, f_inputProbability), l_inputProbability),
        set(fld(this, f_visitor), l_visitor)]).

    
jmethod('JcBasicRandomAI', i, jm_processAI, [l_allBinaryLayerManager],
    [nop,
        if(any([and(ne(l_allBinaryLayerManager, null), not(inst(l_allBinaryLayerManager, 'JcAllBinaryLayerManager')))]), [ret(sup(this, 'JcBasicAI', jm_processAI, [l_allBinaryLayerManager]))], []),
        if(send(send(fld(this, f_inputProbability), jm_getTimeDelayHelper, []), jm_isTime, [fld(scall('JcGameTickTimeDelayHelperFactory', jm_getInstance, []), f_startTime)]), [
            set(fld(this, f_i_random), send(fld(this, f_myRandomFactory), jm_getAbsoluteNextInt, [send(fld(this, f_inputProbability), jm_getMax, [])])),
            local(l_repeat, false),
            local(l_repeatLikelyhoodIntegerArray, send(fld(this, f_inputProbability), jm_getRepeatLikelyhoodIntegerArray, [])),
            if(and(ne(send(this, jm_getLastKey, []), neg(i, 1)), cmp(ge, send(idx(l_repeatLikelyhoodIntegerArray, send(this, jm_getLastKey, [])), jm_intValue, []), fld(this, f_i_random))), [
                set(l_repeat, true)], []),
            if(not(l_repeat), [
                local(l_likelyhoodIntegerArray, send(fld(this, f_inputProbability), jm_getLikelyhoodIntegerArray, [])),
                set(fld(this, f_i_random), send(fld(this, f_myRandomFactory), jm_getAbsoluteNextInt, [send(fld(this, f_inputProbability), jm_getMax, [])])),
                local(l_size, alen(fld(this, f_keyArray))),
                local(l_likelyhoodIntegerKeyArray, null),
                for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                    local(l_key, idx(fld(this, f_keyArray), l_index)),
                    set(l_likelyhoodIntegerKeyArray, idx(l_likelyhoodIntegerArray, l_key)),
                    if(and(cmp(ge, alen(l_likelyhoodIntegerArray), l_key), ne(idx(l_likelyhoodIntegerKeyArray, 0), null)), [
                        if(and(cmp(ge, fld(this, f_i_random), send(idx(l_likelyhoodIntegerKeyArray, 0), jm_intValue, [])), cmp(lt, fld(this, f_i_random), send(idx(l_likelyhoodIntegerKeyArray, 1), jm_intValue, []))), [
                            do(send(this, jm_setLastKey, [l_key])),
                            break], [])], [])])], []),
            do(send(fld(this, f_visitor), jm_visit, [this]))], [])]).

