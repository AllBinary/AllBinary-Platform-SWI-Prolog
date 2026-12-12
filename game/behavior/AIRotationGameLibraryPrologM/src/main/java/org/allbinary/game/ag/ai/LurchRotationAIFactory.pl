% Generated Code Do Not Modify

jclass('JcLurchRotationAIFactory', 'JObject', ['JcArtificialIntelligenceInterfaceFactoryInterface'], [], [], 'org.allbinary.game.ag.ai', class).

jmethod('JcLurchRotationAIFactory', s, jclinit, [],
    [nop]).

jmethod('JcLurchRotationAIFactory', s, jnew, [],
    [ret(alloc('JcLurchRotationAIFactory', jinit_JcLurchRotationAIFactory, [], false))]).

jmethod('JcLurchRotationAIFactory', i, jinit_JcLurchRotationAIFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcLurchRotationAIFactory', i, jm_getInstance, [l_hashtable, l_ownerLayerInterface, l_gameInput],
    [nop,
        ret(new('JcLurchRotationAI', [l_ownerLayerInterface, l_gameInput]))]).

