% Generated Code Do Not Modify

jclass('JcKeyPressesAI', 'JcBasicAI', [], [f_on = false, f_keys = null], [], 'org.allbinary.game.ag.ai', class).

jmethod('JcKeyPressesAI', s, jclinit, [],
    [nop,
        do(scall('JcBasicAI', jclinit, []))]).

    
jmethod('JcKeyPressesAI', s, jnew, [l_hashtable, l_ownerLayerInterface, l_gameInput],
    [ret(alloc('JcKeyPressesAI', jinit_JcKeyPressesAI, [l_hashtable, l_ownerLayerInterface, l_gameInput], false))]).

jmethod('JcKeyPressesAI', i, jinit_JcKeyPressesAI, [l_hashtable, l_ownerLayerInterface, l_gameInput],
    [nop,
        do(nv(this, 'JcBasicAI', jinit_JcBasicAI, [l_ownerLayerInterface, l_gameInput])),
        set(fld(this, f_on), true),
        set(fld(this, f_keys), newarr([send(l_hashtable, jm_size, [])], null)),
        local(l_objectArray, send(scall('JcHashtableUtil', jm_getInstance, []), jm_getKeysAsArray, [l_hashtable])),
        local(l_size, alen(l_objectArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(idx(fld(this, f_keys), l_index), send(l_hashtable, jm_get, [idx(l_objectArray, l_index)]))])]).

    
jmethod('JcKeyPressesAI', i, jm_processAI, [l_allBinaryLayerManager],
    [nop,
        if(any([and(ne(l_allBinaryLayerManager, null), not(inst(l_allBinaryLayerManager, 'JcAllBinaryLayerManager')))]), [ret(sup(this, 'JcBasicAI', jm_processAI, [l_allBinaryLayerManager]))], []),
        if(fld(this, f_on), [
            for([local(l_index, 0)], cmp(lt, l_index, alen(fld(this, f_keys))), [do(pre(l_index, i, 1))], [
                do(sup(this, 'JcBasicAI', jm_processKeyAI, [send(idx(fld(this, f_keys), l_index), jm_intValue, [])]))])], [])]).

    
jmethod('JcKeyPressesAI', i, jm_toggle, [],
    [nop,
        if(send(this, jm_isOn, []), [
            do(send(this, jm_setOn, [false]))], [
            do(send(this, jm_setOn, [true]))])]).

    
jmethod('JcKeyPressesAI', i, jm_disable, [],
    [nop,
        do(send(this, jm_setOn, [false]))]).

    
jmethod('JcKeyPressesAI', i, jm_enable, [],
    [nop,
        do(send(this, jm_setOn, [true]))]).

    
jmethod('JcKeyPressesAI', i, jm_setOn, [l_on],
    [nop,
        set(fld(this, f_on), l_on)]).

    
jmethod('JcKeyPressesAI', i, jm_isOn, [],
    [nop,
        ret(fld(this, f_on))]).

