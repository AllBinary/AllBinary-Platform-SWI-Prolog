% Generated Code Do Not Modify

jclass('JcBasicProbabilityAIDataFactory', 'JObject', [], [], [], 'org.allbinary.game.ag.ai', class).

jmethod('JcBasicProbabilityAIDataFactory', s, jclinit, [],
    [nop]).

jmethod('JcBasicProbabilityAIDataFactory', s, jnew, [],
    [ret(alloc('JcBasicProbabilityAIDataFactory', jinit_JcBasicProbabilityAIDataFactory, [], false))]).

jmethod('JcBasicProbabilityAIDataFactory', i, jinit_JcBasicProbabilityAIDataFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcBasicProbabilityAIDataFactory', i, jm_getInstance, [],
    [nop,
        local(l_likelyhoodIntegerArray, newarr([bin(i, add, sf('JcCanvas', 'KEY_NUM9'), 1), 2], null)),
        local(l_smallIntegerSingletonFactory, scall('JcSmallIntegerSingletonFactory', jm_getInstance, [])),
        set(idx(idx(l_likelyhoodIntegerArray, sf('JcCanvas', 'UP')), 0), send(l_smallIntegerSingletonFactory, jm_getAt, [0])),
        set(idx(idx(l_likelyhoodIntegerArray, sf('JcCanvas', 'UP')), 1), send(l_smallIntegerSingletonFactory, jm_getAt, [10])),
        set(idx(idx(l_likelyhoodIntegerArray, sf('JcCanvas', 'DOWN')), 0), send(l_smallIntegerSingletonFactory, jm_getAt, [10])),
        set(idx(idx(l_likelyhoodIntegerArray, sf('JcCanvas', 'DOWN')), 1), send(l_smallIntegerSingletonFactory, jm_getAt, [14])),
        set(idx(idx(l_likelyhoodIntegerArray, sf('JcCanvas', 'LEFT')), 0), send(l_smallIntegerSingletonFactory, jm_getAt, [14])),
        set(idx(idx(l_likelyhoodIntegerArray, sf('JcCanvas', 'LEFT')), 1), send(l_smallIntegerSingletonFactory, jm_getAt, [18])),
        set(idx(idx(l_likelyhoodIntegerArray, sf('JcCanvas', 'RIGHT')), 0), send(l_smallIntegerSingletonFactory, jm_getAt, [18])),
        set(idx(idx(l_likelyhoodIntegerArray, sf('JcCanvas', 'RIGHT')), 1), send(l_smallIntegerSingletonFactory, jm_getAt, [22])),
        set(idx(idx(l_likelyhoodIntegerArray, sf('JcCanvas', 'KEY_NUM7')), 0), send(l_smallIntegerSingletonFactory, jm_getAt, [22])),
        set(idx(idx(l_likelyhoodIntegerArray, sf('JcCanvas', 'KEY_NUM7')), 1), send(l_smallIntegerSingletonFactory, jm_getAt, [26])),
        set(idx(idx(l_likelyhoodIntegerArray, sf('JcCanvas', 'KEY_NUM9')), 0), send(l_smallIntegerSingletonFactory, jm_getAt, [26])),
        set(idx(idx(l_likelyhoodIntegerArray, sf('JcCanvas', 'KEY_NUM9')), 1), send(l_smallIntegerSingletonFactory, jm_getAt, [30])),
        set(idx(idx(l_likelyhoodIntegerArray, sf('JcCanvas', 'KEY_NUM1')), 0), send(l_smallIntegerSingletonFactory, jm_getAt, [30])),
        set(idx(idx(l_likelyhoodIntegerArray, sf('JcCanvas', 'KEY_NUM1')), 1), send(l_smallIntegerSingletonFactory, jm_getAt, [40])),
        local(l_repeatLikelyhoodIntegerArray, newarr([bin(i, add, sf('JcCanvas', 'KEY_NUM9'), 1)], null)),
        set(idx(l_repeatLikelyhoodIntegerArray, sf('JcCanvas', 'UP')), send(l_smallIntegerSingletonFactory, jm_getAt, [0])),
        set(idx(l_repeatLikelyhoodIntegerArray, sf('JcCanvas', 'DOWN')), send(l_smallIntegerSingletonFactory, jm_getAt, [0])),
        set(idx(l_repeatLikelyhoodIntegerArray, sf('JcCanvas', 'LEFT')), send(l_smallIntegerSingletonFactory, jm_getAt, [0])),
        set(idx(l_repeatLikelyhoodIntegerArray, sf('JcCanvas', 'RIGHT')), send(l_smallIntegerSingletonFactory, jm_getAt, [0])),
        set(idx(l_repeatLikelyhoodIntegerArray, sf('JcCanvas', 'KEY_NUM7')), send(l_smallIntegerSingletonFactory, jm_getAt, [0])),
        set(idx(l_repeatLikelyhoodIntegerArray, sf('JcCanvas', 'KEY_NUM9')), send(l_smallIntegerSingletonFactory, jm_getAt, [0])),
        set(idx(l_repeatLikelyhoodIntegerArray, sf('JcCanvas', 'KEY_NUM1')), send(l_smallIntegerSingletonFactory, jm_getAt, [10])),
        local(l_inputProbability, new('JcInputProbability', [l_likelyhoodIntegerArray, l_repeatLikelyhoodIntegerArray, 42, sf('JcNoTimeDelayHelper', 'SINGLETON')])),
        ret(send(l_inputProbability, jm_toHashtable, []))]).

