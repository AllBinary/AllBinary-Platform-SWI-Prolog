% Generated Code Do Not Modify

jclass('JcHorizontalRotationManeuverAIFactory', 'JObject', ['JcArtificialIntelligenceInterfaceFactoryInterface'], [], [], 'org.allbinary.game.ag.ai', class).

jmethod('JcHorizontalRotationManeuverAIFactory', s, jclinit, [],
    [nop]).

jmethod('JcHorizontalRotationManeuverAIFactory', s, jnew, [],
    [ret(alloc('JcHorizontalRotationManeuverAIFactory', jinit_JcHorizontalRotationManeuverAIFactory, [], false))]).

jmethod('JcHorizontalRotationManeuverAIFactory', i, jinit_JcHorizontalRotationManeuverAIFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcHorizontalRotationManeuverAIFactory', i, jm_getInstance, [l_hashtable, l_ownerLayerInterface, l_gameInput],
    [nop,
        ret(new('JcHorizontaRotationManeuverAI', [l_ownerLayerInterface, l_gameInput]))]).

