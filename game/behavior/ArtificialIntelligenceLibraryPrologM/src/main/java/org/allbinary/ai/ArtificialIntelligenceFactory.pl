% Generated Code Do Not Modify

jclass('JcArtificialIntelligenceFactory', 'JObject', ['JcArtificialIntelligenceFactoryInterface'], [], [], 'org.allbinary.ai', class).

jmethod('JcArtificialIntelligenceFactory', s, jclinit, [],
    [nop]).

jmethod('JcArtificialIntelligenceFactory', s, jnew, [],
    [ret(alloc('JcArtificialIntelligenceFactory', jinit_JcArtificialIntelligenceFactory, [], false))]).

jmethod('JcArtificialIntelligenceFactory', i, jinit_JcArtificialIntelligenceFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcArtificialIntelligenceFactory', i, jm_getInstance, [l_anyType],
    [nop,
        throw(new('JcRuntimeException', []))]).

