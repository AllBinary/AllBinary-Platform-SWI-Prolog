% Generated Code Do Not Modify

jclass('JcNumberLayersSequenceAIFactory', 'JObject', [], [], [], 'org.allbinary.game.ag.ai.sequence', class).

jmethod('JcNumberLayersSequenceAIFactory', s, jclinit, [],
    [nop]).

jmethod('JcNumberLayersSequenceAIFactory', s, jnew, [],
    [ret(alloc('JcNumberLayersSequenceAIFactory', jinit_JcNumberLayersSequenceAIFactory, [], false))]).

jmethod('JcNumberLayersSequenceAIFactory', i, jinit_JcNumberLayersSequenceAIFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcNumberLayersSequenceAIFactory', i, jm_getInstance, [l_numberOfEnemiesLeft, l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput],
    [nop,
        ret(new('JcNumberLayersSequenceAI', [l_numberOfEnemiesLeft, l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput]))]).

