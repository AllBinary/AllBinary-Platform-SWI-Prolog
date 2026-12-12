% Generated Code Do Not Modify

jclass('JcBasicRandomAIFactory', 'JObject', ['JcArtificialIntelligenceInterfaceFactoryInterface'], [], [], 'org.allbinary.game.ag.ai.tactical', class).

jmethod('JcBasicRandomAIFactory', s, jclinit, [],
    [nop]).

jmethod('JcBasicRandomAIFactory', s, jnew, [],
    [ret(alloc('JcBasicRandomAIFactory', jinit_JcBasicRandomAIFactory, [], false))]).

jmethod('JcBasicRandomAIFactory', i, jinit_JcBasicRandomAIFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcBasicRandomAIFactory', i, jm_getInstance, [l_hashtable, l_ownerLayerInterface, l_gameInput],
    [nop,
        local(l_visitor, send(l_hashtable, jm_get, [sf('JcBasicAI', 'AI_VISITOR')])),
        if(eq(l_visitor, null), [
            throw(new('JcException', ["No Visitor Provided"]))], []),
        local(l_inputProbability, send(l_hashtable, jm_get, [sf('JcInputProbability', 'INPUT_PROBABILITY')])),
        ret(new('JcBasicRandomAI', [l_ownerLayerInterface, l_gameInput, l_inputProbability, l_visitor]))]).

