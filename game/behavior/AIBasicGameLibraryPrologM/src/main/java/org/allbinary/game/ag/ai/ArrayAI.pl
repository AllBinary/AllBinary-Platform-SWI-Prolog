% Generated Code Do Not Modify

jclass('JcArrayAI', 'JcBasicAI', [], [f_artificialIntelligenceInterfaceArray = null], [], 'org.allbinary.game.ag.ai', class).

jmethod('JcArrayAI', s, jclinit, [],
    [nop,
        do(scall('JcBasicAI', jclinit, []))]).

    
jmethod('JcArrayAI', s, jnew, [l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput],
    [ret(alloc('JcArrayAI', jinit_JcArrayAI, [l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput], false))]).

jmethod('JcArrayAI', i, jinit_JcArrayAI, [l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput],
    [nop,
        do(nv(this, 'JcBasicAI', jinit_JcBasicAI, [l_ownerLayerInterface, l_gameInput])),
        set(fld(this, f_artificialIntelligenceInterfaceArray), l_artificialIntelligenceInterface)]).

    
jmethod('JcArrayAI', i, jm_processAI, [l_allBinaryLayerManager],
    [nop,
        if(any([and(ne(l_allBinaryLayerManager, null), not(inst(l_allBinaryLayerManager, 'JcAllBinaryLayerManager')))]), [ret(sup(this, 'JcBasicAI', jm_processAI, [l_allBinaryLayerManager]))], []),
        local(l_size, alen(fld(this, f_artificialIntelligenceInterfaceArray))),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            do(send(idx(fld(this, f_artificialIntelligenceInterfaceArray), l_index), jm_processAI, [l_allBinaryLayerManager]))])]).

    
jmethod('JcArrayAI', i, jm_getArtificialIntelligenceInterface, [],
    [nop,
        ret(fld(this, f_artificialIntelligenceInterfaceArray))]).

