% Generated Code Do Not Modify

jclass('JcMultiKeyPressesAI', 'JcKeyPressesAI', [], [f_toggleTimeHelper = null, f_gameTickTimeDelayHelper = null], [], 'org.allbinary.game.ag.ai', class).

jmethod('JcMultiKeyPressesAI', s, jclinit, [],
    [nop,
        do(scall('JcKeyPressesAI', jclinit, []))]).

    
jmethod('JcMultiKeyPressesAI', s, jnew, [l_hashtable, l_ownerLayerInterface, l_gameInput],
    [ret(alloc('JcMultiKeyPressesAI', jinit_JcMultiKeyPressesAI, [l_hashtable, l_ownerLayerInterface, l_gameInput], false))]).

jmethod('JcMultiKeyPressesAI', i, jinit_JcMultiKeyPressesAI, [l_hashtable, l_ownerLayerInterface, l_gameInput],
    [nop,
        do(nv(this, 'JcKeyPressesAI', jinit_JcKeyPressesAI, [l_hashtable, l_ownerLayerInterface, l_gameInput])),
        set(fld(this, f_toggleTimeHelper), new('JcTimeDelayHelper', [600])),
        set(fld(this, f_gameTickTimeDelayHelper), scall('JcGameTickTimeDelayHelperFactory', jm_getInstance, [])),
        do(send(this, jm_update, []))]).

    
jmethod('JcMultiKeyPressesAI', i, jm_processAI, [l_allBinaryLayerManager],
    [nop,
        if(any([and(ne(l_allBinaryLayerManager, null), not(inst(l_allBinaryLayerManager, 'JcAllBinaryLayerManager')))]), [ret(sup(this, 'JcKeyPressesAI', jm_processAI, [l_allBinaryLayerManager]))], [])]).

    
jmethod('JcMultiKeyPressesAI', i, jm_update, [],
    [nop,
        local(l_gameInput, send(this, jm_getGameInput, [])),
        local(l_keys, fld(this, f_keys)),
        local(l_size, alen(l_keys)),
        if(send(this, jm_isOn, []), [
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_key, send(idx(l_keys, l_index), jm_intValue, [])),
                if(ne(l_key, neg(i, 1)), [
                    do(send(l_gameInput, jm_add, [send(fld(this, f_gameKeyEventFactory), jm_getInstanceForKey, [this, l_key])]))], [])])], [
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_key, send(idx(l_keys, l_index), jm_intValue, [])),
                if(ne(l_key, neg(i, 1)), [
                    do(send(l_gameInput, jm_addForRemoval, [send(fld(this, f_gameKeyEventFactory), jm_getInstanceForKey, [this, l_key])]))], [])])])]).

    
jmethod('JcMultiKeyPressesAI', i, jm_toggle, [],
    [nop,
        if(send(fld(this, f_toggleTimeHelper), jm_isTime, [fld(fld(this, f_gameTickTimeDelayHelper), f_startTime)]), [
            do(sup(this, 'JcKeyPressesAI', jm_toggle, [])),
            do(send(this, jm_update, []))], [])]).

    
jmethod('JcMultiKeyPressesAI', i, jm_disable, [],
    [nop,
        if(send(fld(this, f_toggleTimeHelper), jm_isTime, [fld(fld(this, f_gameTickTimeDelayHelper), f_startTime)]), [
            do(sup(this, 'JcKeyPressesAI', jm_disable, [])),
            do(send(this, jm_update, []))], [])]).

    
jmethod('JcMultiKeyPressesAI', i, jm_enable, [],
    [nop,
        if(send(fld(this, f_toggleTimeHelper), jm_isTime, [fld(fld(this, f_gameTickTimeDelayHelper), f_startTime)]), [
            do(sup(this, 'JcKeyPressesAI', jm_enable, [])),
            do(send(this, jm_update, []))], [])]).

