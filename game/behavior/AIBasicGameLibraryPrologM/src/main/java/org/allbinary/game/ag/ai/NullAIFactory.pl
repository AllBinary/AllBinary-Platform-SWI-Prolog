% Generated Code Do Not Modify

jclass('JcNullAIFactory', 'JObject', ['JcArtificialIntelligenceInterfaceFactoryInterface'], [], ['NULL_AI' = null], 'org.allbinary.game.ag.ai', class).

jmethod('JcNullAIFactory', s, jclinit, [],
    [nop,
        set(sf('JcNullAIFactory', 'NULL_AI'), new('JcNullAI', []))]).

jmethod('JcNullAIFactory', s, jnew, [],
    [ret(alloc('JcNullAIFactory', jinit_JcNullAIFactory, [], false))]).

jmethod('JcNullAIFactory', i, jinit_JcNullAIFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcNullAIFactory', i, jm_getInstance, [l_hashtable, l_ownerLayerInterface, l_gameInput],
    [nop,
        ret(sf('JcNullAIFactory', 'NULL_AI'))]).

    
jmethod('JcNullAIFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcNullAIFactory', 'NULL_AI'))]).

