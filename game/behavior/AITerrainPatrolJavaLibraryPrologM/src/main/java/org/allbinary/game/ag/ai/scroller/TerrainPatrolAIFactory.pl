% Generated Code Do Not Modify

jclass('JcTerrainPatrolAIFactory', 'JObject', ['JcArtificialIntelligenceInterfaceFactoryInterface'], [], [], 'org.allbinary.game.ag.ai.scroller', class).

jmethod('JcTerrainPatrolAIFactory', s, jclinit, [],
    [nop]).

jmethod('JcTerrainPatrolAIFactory', s, jnew, [],
    [ret(alloc('JcTerrainPatrolAIFactory', jinit_JcTerrainPatrolAIFactory, [], false))]).

jmethod('JcTerrainPatrolAIFactory', i, jinit_JcTerrainPatrolAIFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcTerrainPatrolAIFactory', i, jm_getInstance, [l_hashtable, l_ownerLayerInterface, l_gameInput],
    [nop,
        do(send(l_hashtable, jm_put, [sf('JcBasePatrolAI', 'MAX_DISTANCE'), send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_getAt, [220])])),
        ret(new('JcTerrainPatrolAI', [l_hashtable, l_ownerLayerInterface, l_gameInput]))]).

