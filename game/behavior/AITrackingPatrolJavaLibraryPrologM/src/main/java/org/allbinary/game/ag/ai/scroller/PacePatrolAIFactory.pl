% Generated Code Do Not Modify

jclass('JcPacePatrolAIFactory', 'JObject', ['JcArtificialIntelligenceInterfaceFactoryInterface'], [], [], 'org.allbinary.game.ag.ai.scroller', class).

jmethod('JcPacePatrolAIFactory', s, jclinit, [],
    [nop]).

jmethod('JcPacePatrolAIFactory', s, jnew, [],
    [ret(alloc('JcPacePatrolAIFactory', jinit_JcPacePatrolAIFactory, [], false))]).

jmethod('JcPacePatrolAIFactory', i, jinit_JcPacePatrolAIFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcPacePatrolAIFactory', i, jm_getInstance, [l_hashtable, l_ownerLayerInterface, l_gameInput],
    [nop,
        do(send(l_hashtable, jm_put, [sf('JcBasePatrolAI', 'MAX_DISTANCE'), send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_getAt, [220])])),
        ret(new('JcPacePatrolAI', [l_hashtable, l_ownerLayerInterface, l_gameInput]))]).

