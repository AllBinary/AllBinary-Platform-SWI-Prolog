% Generated Code Do Not Modify

jclass('JcSequenceAI', 'JcArrayAI', [], [f_index = 0], ['SEQUENCE_AI' = null], 'org.allbinary.game.ag.ai.sequence', class).

jmethod('JcSequenceAI', s, jclinit, [],
    [nop,
        do(scall('JcArrayAI', jclinit, [])),
        set(sf('JcSequenceAI', 'SEQUENCE_AI'), "Sequence AI")]).

    
jmethod('JcSequenceAI', s, jnew, [l_artificialIntelligenceInterfaceArray, l_ownerLayerInterface, l_gameInput],
    [ret(alloc('JcSequenceAI', jinit_JcSequenceAI, [l_artificialIntelligenceInterfaceArray, l_ownerLayerInterface, l_gameInput], false))]).

jmethod('JcSequenceAI', i, jinit_JcSequenceAI, [l_artificialIntelligenceInterfaceArray, l_ownerLayerInterface, l_gameInput],
    [nop,
        do(nv(this, 'JcArrayAI', jinit_JcArrayAI, [l_artificialIntelligenceInterfaceArray, l_ownerLayerInterface, l_gameInput]))]).

    
jmethod('JcSequenceAI', i, jm_processAI, [l_allBinaryLayerManager],
    [nop,
        if(any([and(ne(l_allBinaryLayerManager, null), not(inst(l_allBinaryLayerManager, 'JcAllBinaryLayerManager')))]), [ret(sup(this, 'JcArrayAI', jm_processAI, [l_allBinaryLayerManager]))], []),
        do(send(idx(send(this, jm_getArtificialIntelligenceInterface, []), fld(this, f_index)), jm_processAI, [l_allBinaryLayerManager]))]).

    
jmethod('JcSequenceAI', i, jm_next, [],
    [nop,
        do(pre(fld(this, f_index), i, 1)),
        local(l_artificialIntelligenceInterface, send(this, jm_getSelectedArtificialIntelligenceInterface, [])),
        if(eq(send(l_artificialIntelligenceInterface, jm_getId, []), sf('JcArtificialIntelligence', 'AI_ID')), [
            local(l_artificialIntelligenceTransitionInterface, l_artificialIntelligenceInterface),
            do(send(l_artificialIntelligenceTransitionInterface, jm_transition, []))], [])]).

    
jmethod('JcSequenceAI', i, jm_getIndex, [],
    [nop,
        ret(fld(this, f_index))]).

    
jmethod('JcSequenceAI', i, jm_setIndex, [l_index],
    [nop,
        set(fld(this, f_index), l_index)]).

    
jmethod('JcSequenceAI', i, jm_getSelectedArtificialIntelligenceInterface, [],
    [nop,
        ret(idx(send(this, jm_getArtificialIntelligenceInterface, []), fld(this, f_index)))]).

    
jmethod('JcSequenceAI', i, jm_getName, [],
    [nop,
        ret(sf('JcSequenceAI', 'SEQUENCE_AI'))]).

    
jmethod('JcSequenceAI', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [sup(this, 'JcArrayAI', jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [" Selected AI: "])),
        do(send(l_stringBuffer, jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [send(this, jm_getSelectedArtificialIntelligenceInterface, [])])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

