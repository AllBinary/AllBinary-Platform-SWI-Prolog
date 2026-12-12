% Generated Code Do Not Modify

jclass('JcKeyPressesAIFactory', 'JObject', ['JcArtificialIntelligenceInterfaceFactoryInterface'], [], [], 'org.allbinary.game.ag.ai', class).

jmethod('JcKeyPressesAIFactory', s, jclinit, [],
    [nop]).

jmethod('JcKeyPressesAIFactory', s, jnew, [],
    [ret(alloc('JcKeyPressesAIFactory', jinit_JcKeyPressesAIFactory, [], false))]).

jmethod('JcKeyPressesAIFactory', i, jinit_JcKeyPressesAIFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcKeyPressesAIFactory', i, jm_getInstance, [l_hashtable, l_ownerLayerInterface, l_gameInput],
    [nop,
        local(l_isSingleKeyProcessing, send(scall('JcInputFeatureFactory', jm_getInstance, []), jm_isSingleKeyProcessing, [])),
        if(l_isSingleKeyProcessing, [
            ret(new('JcKeyPressesAI', [l_hashtable, l_ownerLayerInterface, l_gameInput]))], [
            ret(new('JcMultiKeyPressesAI', [l_hashtable, l_ownerLayerInterface, l_gameInput]))])]).

