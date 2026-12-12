% Generated Code Do Not Modify

jclass('JcRandomPatrolFlockingFiringAIFactory', 'JObject', ['JcArtificialIntelligenceInterfaceFactoryInterface'], [], [], 'org.allbinary.game.ag.ai.scroller', class).

jmethod('JcRandomPatrolFlockingFiringAIFactory', s, jclinit, [],
    [nop]).

jmethod('JcRandomPatrolFlockingFiringAIFactory', s, jnew, [],
    [ret(alloc('JcRandomPatrolFlockingFiringAIFactory', jinit_JcRandomPatrolFlockingFiringAIFactory, [], false))]).

jmethod('JcRandomPatrolFlockingFiringAIFactory', i, jinit_JcRandomPatrolFlockingFiringAIFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcRandomPatrolFlockingFiringAIFactory', i, jm_getInstance, [l_hashtable, l_ownerLayerInterface, l_gameInput],
    [nop,
        local(l_artificialIntelligenceInterface, newarr([2], null)),
        set(idx(l_artificialIntelligenceInterface, 0), new('JcRandomPatrolAI', [l_hashtable, l_ownerLayerInterface, l_gameInput])),
        set(idx(l_artificialIntelligenceInterface, 1), new('JcTimedFireAI', [1800, l_ownerLayerInterface, l_gameInput])),
        ret(new('JcArrayAI', [l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput]))]).

