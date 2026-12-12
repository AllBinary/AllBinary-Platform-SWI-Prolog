% Generated Code Do Not Modify

jclass('JcNumberOnOwnGroupSequenceAI', 'JcSequenceAI', [], [f_numberOnSameTeam = null], [], 'org.allbinary.game.ag.ai', class).

jmethod('JcNumberOnOwnGroupSequenceAI', s, jclinit, [],
    [nop,
        do(scall('JcSequenceAI', jclinit, []))]).

    
jmethod('JcNumberOnOwnGroupSequenceAI', s, jnew, [l_numberOnSameTeam, l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput],
    [ret(alloc('JcNumberOnOwnGroupSequenceAI', jinit_JcNumberOnOwnGroupSequenceAI, [l_numberOnSameTeam, l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput], false))]).

jmethod('JcNumberOnOwnGroupSequenceAI', i, jinit_JcNumberOnOwnGroupSequenceAI, [l_numberOnSameTeam, l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput],
    [nop,
        do(nv(this, 'JcSequenceAI', jinit_JcSequenceAI, [l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput])),
        set(fld(this, f_numberOnSameTeam), l_numberOnSameTeam)]).

    
jmethod('JcNumberOnOwnGroupSequenceAI', i, jm_processAI, [l_allBinaryLayerManager],
    [nop,
        if(any([and(ne(l_allBinaryLayerManager, null), not(inst(l_allBinaryLayerManager, 'JcAllBinaryLayerManager')))]), [ret(sup(this, 'JcSequenceAI', jm_processAI, [l_allBinaryLayerManager]))], []),
        local(l_layerInterface, send(this, jm_getOwnerLayerInterface, [])),
        local(l_index, send(this, jm_getIndex, [])),
        if(cmp(gt, alen(fld(this, f_numberOnSameTeam)), l_index), [
            local(l_size, send(scall('JcGroupLayerManagerListener', jm_getInstance, []), jm_getGroupSizeFromInterface, [l_layerInterface])),
            if(cmp(gt, send(idx(fld(this, f_numberOnSameTeam), l_index), jm_intValue, []), l_size), [
                do(send(this, jm_next, []))], [])], []),
        do(sup(this, 'JcSequenceAI', jm_processAI, [l_allBinaryLayerManager]))]).

