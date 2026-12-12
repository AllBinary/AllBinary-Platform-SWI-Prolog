% Generated Code Do Not Modify

jclass('JcNullAI', 'JcArtificialIntelligence', [], [], [], 'org.allbinary.game.ag.ai', class).

jmethod('JcNullAI', s, jclinit, [],
    [nop,
        do(scall('JcArtificialIntelligence', jclinit, []))]).

    
jmethod('JcNullAI', s, jnew, [],
    [ret(alloc('JcNullAI', jinit_JcNullAI, [], false))]).

jmethod('JcNullAI', i, jinit_JcNullAI, [],
    [nop,
        do(nv(this, 'JcArtificialIntelligence', jinit_JcArtificialIntelligence, []))]).

    
jmethod('JcNullAI', i, jm_processAI, [l_allBinaryLayerManager],
    [nop,
        if(any([and(ne(l_allBinaryLayerManager, null), not(inst(l_allBinaryLayerManager, 'JcAllBinaryLayerManager')))]), [ret(sup(this, 'JcArtificialIntelligence', jm_processAI, [l_allBinaryLayerManager]))], [])]).

