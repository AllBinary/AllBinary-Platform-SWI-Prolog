% Generated Code Do Not Modify

jclass('JcComboSequenceAI', 'JcSequenceAI', [], [], [], 'org.allbinary.game.ag.ai.sequence', class).

jmethod('JcComboSequenceAI', s, jclinit, [],
    [nop,
        do(scall('JcSequenceAI', jclinit, []))]).

    
jmethod('JcComboSequenceAI', s, jnew, [l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput],
    [ret(alloc('JcComboSequenceAI', jinit_JcComboSequenceAI, [l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput], false))]).

jmethod('JcComboSequenceAI', i, jinit_JcComboSequenceAI, [l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput],
    [nop,
        do(nv(this, 'JcSequenceAI', jinit_JcSequenceAI, [l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput]))]).

    
jmethod('JcComboSequenceAI', i, jm_processAI, [l_allBinaryLayerManager],
    [nop,
        if(any([and(ne(l_allBinaryLayerManager, null), not(inst(l_allBinaryLayerManager, 'JcAllBinaryLayerManager')))]), [ret(sup(this, 'JcSequenceAI', jm_processAI, [l_allBinaryLayerManager]))], []),
        local(l_artificialIntelligenceInterfaceArray, send(this, jm_getArtificialIntelligenceInterface, [])),
        local(l_size, alen(l_artificialIntelligenceInterfaceArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            do(send(this, jm_setIndex, [l_index])),
            do(sup(this, 'JcSequenceAI', jm_processAI, [l_allBinaryLayerManager]))])]).

