% Generated Code Do Not Modify

jclass('JcInputProbability', 'JObject', [], [f_likelyhoodIntegerArray = null, f_repeatLikelyhoodIntegerArray = null, f_max = 0, f_timeDelayHelper = null], ['INPUT_PROBABILITY' = null], 'org.allbinary.game.ag.ai', class).

jmethod('JcInputProbability', s, jclinit, [],
    [nop,
        set(sf('JcInputProbability', 'INPUT_PROBABILITY'), send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_getAt, [0]))]).

    
jmethod('JcInputProbability', s, jnew, [l_likelyhoodIntegerArray, l_repeatLikelyhoodIntegerArray, l_max, l_timeDelayHelper],
    [ret(alloc('JcInputProbability', jinit_JcInputProbability, [l_likelyhoodIntegerArray, l_repeatLikelyhoodIntegerArray, l_max, l_timeDelayHelper], false))]).

jmethod('JcInputProbability', i, jinit_JcInputProbability, [l_likelyhoodIntegerArray, l_repeatLikelyhoodIntegerArray, l_max, l_timeDelayHelper],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_likelyhoodIntegerArray), l_likelyhoodIntegerArray),
        set(fld(this, f_repeatLikelyhoodIntegerArray), l_repeatLikelyhoodIntegerArray),
        set(fld(this, f_max), l_max),
        set(fld(this, f_timeDelayHelper), l_timeDelayHelper)]).

    
jmethod('JcInputProbability', i, jm_getLikelyhoodIntegerArray, [],
    [nop,
        ret(fld(this, f_likelyhoodIntegerArray))]).

    
jmethod('JcInputProbability', i, jm_getRepeatLikelyhoodIntegerArray, [],
    [nop,
        ret(fld(this, f_repeatLikelyhoodIntegerArray))]).

    
jmethod('JcInputProbability', i, jm_getMax, [],
    [nop,
        ret(fld(this, f_max))]).

    
jmethod('JcInputProbability', i, jm_getTimeDelayHelper, [],
    [nop,
        ret(fld(this, f_timeDelayHelper))]).

    
jmethod('JcInputProbability', i, jm_toHashtable, [],
    [nop,
        local(l_hashtable, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashtable, [])),
        do(send(l_hashtable, jm_put, [sf('JcInputProbability', 'INPUT_PROBABILITY'), this])),
        ret(l_hashtable)]).

