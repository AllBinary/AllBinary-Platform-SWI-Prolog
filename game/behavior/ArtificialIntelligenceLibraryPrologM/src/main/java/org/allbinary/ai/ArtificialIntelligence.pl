% Generated Code Do Not Modify

jclass('JcArtificialIntelligence', 'JObject', ['JcArtificialIntelligenceInterface'], [], ['AI_ID' = 0, 'instance' = null], 'org.allbinary.ai', class).

jmethod('JcArtificialIntelligence', s, jclinit, [],
    [nop,
        set(sf('JcArtificialIntelligence', 'AI_ID'), 2),
        set(sf('JcArtificialIntelligence', 'instance'), new('JcArtificialIntelligence', []))]).

    
jmethod('JcArtificialIntelligence', s, jm_getInstance, [],
    [nop,
        ret(sf('JcArtificialIntelligence', 'instance'))]).

    
jmethod('JcArtificialIntelligence', s, jnew, [],
    [ret(alloc('JcArtificialIntelligence', jinit_JcArtificialIntelligence, [], false))]).

jmethod('JcArtificialIntelligence', i, jinit_JcArtificialIntelligence, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcArtificialIntelligence', i, jm_processAI, [l_layerManager],
    [nop]).

    
jmethod('JcArtificialIntelligence', i, jm_getId, [],
    [nop,
        ret(1)]).

