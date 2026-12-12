% Generated Code Do Not Modify

jclass('JcSpinnerAI', 'JcBasicAI', [], [f_isEven = false, f_direction = null], [], 'org.allbinary.game.ag.ai', class).

jmethod('JcSpinnerAI', s, jclinit, [],
    [nop,
        do(scall('JcBasicAI', jclinit, []))]).

    
jmethod('JcSpinnerAI', s, jnew, [l_direction, l_ownerLayerInterface, l_gameInput],
    [ret(alloc('JcSpinnerAI', jinit_JcSpinnerAI, [l_direction, l_ownerLayerInterface, l_gameInput], false))]).

jmethod('JcSpinnerAI', i, jinit_JcSpinnerAI, [l_direction, l_ownerLayerInterface, l_gameInput],
    [nop,
        do(nv(this, 'JcBasicAI', jinit_JcBasicAI, [l_ownerLayerInterface, l_gameInput])),
        set(fld(this, f_direction), l_direction)]).

    
jmethod('JcSpinnerAI', i, jm_processAI, [l_allBinaryLayerManager],
    [nop,
        if(any([and(ne(l_allBinaryLayerManager, null), not(inst(l_allBinaryLayerManager, 'JcAllBinaryLayerManager')))]), [ret(sup(this, 'JcBasicAI', jm_processAI, [l_allBinaryLayerManager]))], []),
        if(fld(this, f_isEven), [
            do(sup(this, 'JcBasicAI', jm_processKeyAI, [idx(fld(this, f_direction), 0)])),
            set(fld(this, f_isEven), false)], [
            do(sup(this, 'JcBasicAI', jm_processKeyAI, [sf('JcCanvas', 'KEY_NUM1')])),
            set(fld(this, f_isEven), true)])]).

