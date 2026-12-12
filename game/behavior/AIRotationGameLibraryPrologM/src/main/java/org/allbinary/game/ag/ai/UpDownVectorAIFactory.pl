% Generated Code Do Not Modify

jclass('JcUpDownVectorAIFactory', 'JObject', ['JcArtificialIntelligenceInterfaceFactoryInterface'], [], [], 'org.allbinary.game.ag.ai', class).

jmethod('JcUpDownVectorAIFactory', s, jclinit, [],
    [nop]).

jmethod('JcUpDownVectorAIFactory', s, jnew, [],
    [ret(alloc('JcUpDownVectorAIFactory', jinit_JcUpDownVectorAIFactory, [], false))]).

jmethod('JcUpDownVectorAIFactory', i, jinit_JcUpDownVectorAIFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcUpDownVectorAIFactory', i, jm_getInstance, [l_hashtable, l_ownerLayerInterface, l_gameInput],
    [nop,
        ret(new('JcUpDownVectorAI', [l_ownerLayerInterface, l_gameInput]))]).

