% Generated Code Do Not Modify

jclass('JcSpinnerAIFactory', 'JObject', ['JcArtificialIntelligenceInterfaceFactoryInterface'], [], [], 'org.allbinary.game.ag.ai', class).

jmethod('JcSpinnerAIFactory', s, jclinit, [],
    [nop]).

jmethod('JcSpinnerAIFactory', s, jnew, [],
    [ret(alloc('JcSpinnerAIFactory', jinit_JcSpinnerAIFactory, [], false))]).

jmethod('JcSpinnerAIFactory', i, jinit_JcSpinnerAIFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcSpinnerAIFactory', i, jm_getInstance, [l_hashtable, l_ownerLayerInterface, l_gameInput],
    [nop,
        local(l_direction, arr([sf('JcCanvas', 'LEFT')])),
        ret(new('JcSpinnerAI', [l_direction, l_ownerLayerInterface, l_gameInput]))]).

