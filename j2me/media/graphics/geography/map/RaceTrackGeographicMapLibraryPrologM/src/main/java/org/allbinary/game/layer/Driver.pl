% Generated Code Do Not Modify

jclass('JcDriver', 'JObject', [], [f_turnSpeed = null, f_trackPathSelectionSkill = null, f_aggression = null], ['NULL_DRIVER' = null], 'org.allbinary.game.layer', class).

jmethod('JcDriver', s, jclinit, [],
    [nop,
        set(sf('JcDriver', 'NULL_DRIVER'), new('JcDriver', [send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_getAt, [0]), send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_getAt, [0]), new('JcAggression', [send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_getAt, [0]), send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_getAt, [0]), send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_getAt, [0])])]))]).

    
jmethod('JcDriver', s, jnew, [l_turnSpeed, l_trackPathSelectionSkill, l_aggression],
    [ret(alloc('JcDriver', jinit_JcDriver, [l_turnSpeed, l_trackPathSelectionSkill, l_aggression], false))]).

jmethod('JcDriver', i, jinit_JcDriver, [l_turnSpeed, l_trackPathSelectionSkill, l_aggression],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_turnSpeed), send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_getAt, [0])),
        set(fld(this, f_trackPathSelectionSkill), send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_getAt, [0])),
        do(send(this, jm_setTurnSpeed, [l_turnSpeed])),
        do(send(this, jm_setTrackPathSelectionSkill, [l_trackPathSelectionSkill])),
        set(fld(this, f_aggression), l_aggression)]).

    
jmethod('JcDriver', i, jm_getTurnSpeed, [],
    [nop,
        ret(fld(this, f_turnSpeed))]).

    
jmethod('JcDriver', i, jm_setTurnSpeed, [l_turnSpeed],
    [nop,
        set(fld(this, f_turnSpeed), l_turnSpeed)]).

    
jmethod('JcDriver', i, jm_getTrackPathSelectionSkill, [],
    [nop,
        ret(fld(this, f_trackPathSelectionSkill))]).

    
jmethod('JcDriver', i, jm_setTrackPathSelectionSkill, [l_trackPathSelectionSkill],
    [nop,
        set(fld(this, f_trackPathSelectionSkill), l_trackPathSelectionSkill)]).

    
jmethod('JcDriver', i, jm_getAggression, [],
    [nop,
        ret(fld(this, f_aggression))]).

    
jmethod('JcDriver', i, jm_setAggression, [l_aggression],
    [nop,
        set(fld(this, f_aggression), l_aggression)]).

