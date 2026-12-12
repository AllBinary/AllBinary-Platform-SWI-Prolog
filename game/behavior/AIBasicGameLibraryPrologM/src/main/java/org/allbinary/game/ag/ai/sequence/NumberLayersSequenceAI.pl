% Generated Code Do Not Modify

jclass('JcNumberLayersSequenceAI', 'JcSequenceAI', [], [f_numberOfLayersLeft = 0], [], 'org.allbinary.game.ag.ai.sequence', class).

jmethod('JcNumberLayersSequenceAI', s, jclinit, [],
    [nop,
        do(scall('JcSequenceAI', jclinit, []))]).

    
jmethod('JcNumberLayersSequenceAI', s, jnew, [l_numberOfEnemiesLeft, l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput],
    [ret(alloc('JcNumberLayersSequenceAI', jinit_JcNumberLayersSequenceAI, [l_numberOfEnemiesLeft, l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput], false))]).

jmethod('JcNumberLayersSequenceAI', i, jinit_JcNumberLayersSequenceAI, [l_numberOfEnemiesLeft, l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput],
    [nop,
        do(nv(this, 'JcSequenceAI', jinit_JcSequenceAI, [l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput])),
        set(fld(this, f_numberOfLayersLeft), l_numberOfEnemiesLeft)]).

    
jmethod('JcNumberLayersSequenceAI', i, jm_processAI, [l_allBinaryLayerManager],
    [nop,
        if(any([and(ne(l_allBinaryLayerManager, null), not(inst(l_allBinaryLayerManager, 'JcAllBinaryLayerManager')))]), [ret(sup(this, 'JcSequenceAI', jm_processAI, [l_allBinaryLayerManager]))], []),
        if(eq(send(this, jm_getIndex, []), 0), [
            if(cmp(lt, send(l_allBinaryLayerManager, jm_getSize, []), fld(this, f_numberOfLayersLeft)), [
                do(send(this, jm_setIndex, [1]))], [])], []),
        do(sup(this, 'JcSequenceAI', jm_processAI, [l_allBinaryLayerManager]))]).

