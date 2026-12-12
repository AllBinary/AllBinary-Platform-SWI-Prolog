% Generated Code Do Not Modify

jclass('JcDiveAndDirectionalTrackingAIFactory', 'JObject', ['JcArtificialIntelligenceInterfaceFactoryInterface'], [], [], 'org.allbinary.game.ag.ai', class).

jmethod('JcDiveAndDirectionalTrackingAIFactory', s, jclinit, [],
    [nop]).

jmethod('JcDiveAndDirectionalTrackingAIFactory', s, jnew, [],
    [ret(alloc('JcDiveAndDirectionalTrackingAIFactory', jinit_JcDiveAndDirectionalTrackingAIFactory, [], false))]).

jmethod('JcDiveAndDirectionalTrackingAIFactory', i, jinit_JcDiveAndDirectionalTrackingAIFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcDiveAndDirectionalTrackingAIFactory', i, jm_getInstance, [l_hashtable, l_ownerLayerInterface, l_gameInput],
    [nop,
        local(l_visitorCanBeNull, send(l_hashtable, jm_get, [sf('JcBasicAI', 'AI_VISITOR')])),
        if(eq(l_visitorCanBeNull, null), [
            set(l_visitorCanBeNull, scall('JcThrustAIVisitorFactory', jm_getInstance, []))], []),
        local(l_hashtable2, send(new('JcBasicProbabilityAIDataFactory', []), jm_getInstance, [])),
        do(send(l_hashtable2, jm_put, [sf('JcBasicAI', 'AI_VISITOR'), scall('JcLastKeyAIVisitorFactory', jm_getInstance, [])])),
        local(l_artificialIntelligenceInterface, send(new('JcBasicRandomAIFactory', []), jm_getInstance, [l_hashtable2, l_ownerLayerInterface, l_gameInput])),
        ret(new('JcDiveAndDirectionalTrackingAI', [l_ownerLayerInterface, l_artificialIntelligenceInterface, l_gameInput, l_visitorCanBeNull]))]).

