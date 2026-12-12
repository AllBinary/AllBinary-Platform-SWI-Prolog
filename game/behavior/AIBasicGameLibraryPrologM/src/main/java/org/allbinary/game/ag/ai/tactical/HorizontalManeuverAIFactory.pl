% Generated Code Do Not Modify

jclass('JcHorizontalManeuverAIFactory', 'JObject', ['JcArtificialIntelligenceInterfaceFactoryInterface'], [], [], 'org.allbinary.game.ag.ai.tactical', class).

jmethod('JcHorizontalManeuverAIFactory', s, jclinit, [],
    [nop]).

jmethod('JcHorizontalManeuverAIFactory', s, jnew, [],
    [ret(alloc('JcHorizontalManeuverAIFactory', jinit_JcHorizontalManeuverAIFactory, [], false))]).

jmethod('JcHorizontalManeuverAIFactory', i, jinit_JcHorizontalManeuverAIFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcHorizontalManeuverAIFactory', i, jm_getInstance, [l_hashtable, l_ownerLayerInterface, l_gameInput],
    [nop,
        ret(new('JcHorizontalManeuverAI', [l_ownerLayerInterface, l_gameInput]))]).

