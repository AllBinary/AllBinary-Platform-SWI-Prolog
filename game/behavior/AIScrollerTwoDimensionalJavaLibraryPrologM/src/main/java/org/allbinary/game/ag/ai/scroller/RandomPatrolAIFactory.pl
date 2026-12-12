% Generated Code Do Not Modify

jclass('JcRandomPatrolAIFactory', 'JObject', ['JcArtificialIntelligenceInterfaceFactoryInterface'], [], [], 'org.allbinary.game.ag.ai.scroller', class).

jmethod('JcRandomPatrolAIFactory', s, jclinit, [],
    [nop]).

jmethod('JcRandomPatrolAIFactory', s, jnew, [],
    [ret(alloc('JcRandomPatrolAIFactory', jinit_JcRandomPatrolAIFactory, [], false))]).

jmethod('JcRandomPatrolAIFactory', i, jinit_JcRandomPatrolAIFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcRandomPatrolAIFactory', i, jm_getInstance, [l_hashtable, l_ownerLayerInterface, l_gameInput],
    [nop,
        ret(new('JcRandomPatrolAI', [l_hashtable, l_ownerLayerInterface, l_gameInput]))]).

