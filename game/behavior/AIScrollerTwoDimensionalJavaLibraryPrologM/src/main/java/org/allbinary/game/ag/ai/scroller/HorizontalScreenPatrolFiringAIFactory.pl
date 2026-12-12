% Generated Code Do Not Modify

jclass('JcHorizontalScreenPatrolFiringAIFactory', 'JObject', ['JcArtificialIntelligenceInterfaceFactoryInterface'], [], [], 'org.allbinary.game.ag.ai.scroller', class).

jmethod('JcHorizontalScreenPatrolFiringAIFactory', s, jclinit, [],
    [nop]).

jmethod('JcHorizontalScreenPatrolFiringAIFactory', s, jnew, [],
    [ret(alloc('JcHorizontalScreenPatrolFiringAIFactory', jinit_JcHorizontalScreenPatrolFiringAIFactory, [], false))]).

jmethod('JcHorizontalScreenPatrolFiringAIFactory', i, jinit_JcHorizontalScreenPatrolFiringAIFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcHorizontalScreenPatrolFiringAIFactory', i, jm_getInstance, [l_hashtable, l_ownerLayerInterface, l_gameInput],
    [nop,
        ret(new('JcHorizontalScreenPatrolAI', [l_hashtable, l_ownerLayerInterface, l_gameInput]))]).

