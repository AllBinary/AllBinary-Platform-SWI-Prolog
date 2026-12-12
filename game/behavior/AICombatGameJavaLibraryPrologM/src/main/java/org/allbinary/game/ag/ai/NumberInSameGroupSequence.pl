% Generated Code Do Not Modify

jclass('JcNumberInSameGroupSequence', 'JObject', [], [f_NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO = null, f_NUMBER_ON_SAME_TEAM_SEQUENCE_ONE = null, f_NUMBER_ON_SAME_TEAM_SEQUENCE_TWO = null, f_NUMBER_ON_SAME_TEAM_SEQUENCE_THREE = null, f_NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR = null, f_NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE = null, f_NUMBER_ON_SAME_TEAM_SEQUENCE_SIX = null, f_NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN = null, f_NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT = null, f_NUMBER_ON_SAME_TEAM_SEQUENCE_NINE = null, f_NUMBER_ON_SAME_TEAM_SEQUENCE = null], [], 'org.allbinary.game.ag.ai', class).

jmethod('JcNumberInSameGroupSequence', s, jclinit, [],
    [nop]).

    
jmethod('JcNumberInSameGroupSequence', s, jm_getInstance, [],
    [nop,
        ret(new('JcNumberInSameGroupSequence', []))]).

    
jmethod('JcNumberInSameGroupSequence', s, jnew, [],
    [ret(alloc('JcNumberInSameGroupSequence', jinit_JcNumberInSameGroupSequence, [], false))]).

jmethod('JcNumberInSameGroupSequence', i, jinit_JcNumberInSameGroupSequence, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        local(l_smallIntegerSingletonFactory, scall('JcSmallIntegerSingletonFactory', jm_getInstance, [])),
        set(fld(this, f_NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO), send(l_smallIntegerSingletonFactory, jm_getAt, [100])),
        set(fld(this, f_NUMBER_ON_SAME_TEAM_SEQUENCE_ONE), send(l_smallIntegerSingletonFactory, jm_getAt, [101])),
        set(fld(this, f_NUMBER_ON_SAME_TEAM_SEQUENCE_TWO), send(l_smallIntegerSingletonFactory, jm_getAt, [102])),
        set(fld(this, f_NUMBER_ON_SAME_TEAM_SEQUENCE_THREE), send(l_smallIntegerSingletonFactory, jm_getAt, [103])),
        set(fld(this, f_NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR), send(l_smallIntegerSingletonFactory, jm_getAt, [104])),
        set(fld(this, f_NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE), send(l_smallIntegerSingletonFactory, jm_getAt, [105])),
        set(fld(this, f_NUMBER_ON_SAME_TEAM_SEQUENCE_SIX), send(l_smallIntegerSingletonFactory, jm_getAt, [106])),
        set(fld(this, f_NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN), send(l_smallIntegerSingletonFactory, jm_getAt, [107])),
        set(fld(this, f_NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT), send(l_smallIntegerSingletonFactory, jm_getAt, [108])),
        set(fld(this, f_NUMBER_ON_SAME_TEAM_SEQUENCE_NINE), send(l_smallIntegerSingletonFactory, jm_getAt, [109])),
        set(fld(this, f_NUMBER_ON_SAME_TEAM_SEQUENCE), arr([fld(this, f_NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO), fld(this, f_NUMBER_ON_SAME_TEAM_SEQUENCE_ONE), fld(this, f_NUMBER_ON_SAME_TEAM_SEQUENCE_THREE), fld(this, f_NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR), fld(this, f_NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE), fld(this, f_NUMBER_ON_SAME_TEAM_SEQUENCE_SIX), fld(this, f_NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN), fld(this, f_NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT), fld(this, f_NUMBER_ON_SAME_TEAM_SEQUENCE_NINE)]))]).

