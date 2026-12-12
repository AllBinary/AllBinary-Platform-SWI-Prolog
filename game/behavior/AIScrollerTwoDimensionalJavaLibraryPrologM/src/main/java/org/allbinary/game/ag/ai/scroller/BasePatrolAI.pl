% Generated Code Do Not Modify

jclass('JcBasePatrolAI', 'JcBasicAI', [], [f_maxDistance = null, f_currentDistance = 0, f_xTotalDistance = 0, f_lastKeyDirection = 0, f_keyDirection = 0], ['MAX_DISTANCE' = null, 'DIRECTION_ARRAY' = null, 'FIRING_DISTANCE' = null, 'SPEED' = null], 'org.allbinary.game.ag.ai.scroller', class).

jmethod('JcBasePatrolAI', s, jclinit, [],
    [nop,
        do(scall('JcBasicAI', jclinit, [])),
        set(sf('JcBasePatrolAI', 'MAX_DISTANCE'), send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_getAt, [2])),
        set(sf('JcBasePatrolAI', 'DIRECTION_ARRAY'), send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_getAt, [3])),
        set(sf('JcBasePatrolAI', 'FIRING_DISTANCE'), send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_getAt, [4])),
        set(sf('JcBasePatrolAI', 'SPEED'), send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_getAt, [5]))]).

    
jmethod('JcBasePatrolAI', s, jnew, [l_hashtable, l_ownerLayerInterface, l_gameInput],
    [ret(alloc('JcBasePatrolAI', jinit_JcBasePatrolAI, [l_hashtable, l_ownerLayerInterface, l_gameInput], false))]).

jmethod('JcBasePatrolAI', i, jinit_JcBasePatrolAI, [l_hashtable, l_ownerLayerInterface, l_gameInput],
    [nop,
        do(nv(this, 'JcBasicAI', jinit_JcBasicAI, [l_ownerLayerInterface, l_gameInput])),
        set(fld(this, f_lastKeyDirection), sf('JcCanvas', 'RIGHT')),
        set(fld(this, f_keyDirection), sf('JcCanvas', 'RIGHT')),
        set(fld(this, f_maxDistance), send(l_hashtable, jm_get, [sf('JcBasePatrolAI', 'MAX_DISTANCE')])),
        set(fld(this, f_currentDistance), send(fld(this, f_maxDistance), jm_intValue, []))]).

    
jmethod('JcBasePatrolAI', i, jm_update, [],
    [nop,
        do(send(this, jm_updateTotalDistance, [])),
        do(send(this, jm_changeDirectionIfReachedPacingAreaMax, []))]).

    
jmethod('JcBasePatrolAI', i, jm_updateTotalDistance, [],
    [nop,
        local(l_velocityInterfaceCompositeInterface, send(this, jm_getOwnerLayerInterface, [])),
        local(l_velocityProperties, send(l_velocityInterfaceCompositeInterface, jm_getVelocityProperties, [])),
        set(fld(this, f_xTotalDistance), bin(i, add, fld(this, f_xTotalDistance), send(send(l_velocityProperties, jm_getVelocityXBasicDecimalP, []), jm_getScaled, [])))]).

    
jmethod('JcBasePatrolAI', i, jm_changeDirectionIfReachedPacingAreaMax, [],
    [nop,
        local(l_mathUtil, scall('JcMathUtil', jm_getInstance, [])),
        local(l_totalDistance, send(l_mathUtil, jm_abs, [fld(this, f_xTotalDistance)])),
        if(cmp(gt, l_totalDistance, fld(this, f_currentDistance)), [
            do(send(this, jm_nextDirection, []))], [])]).

    
jmethod('JcBasePatrolAI', i, jm_nextDirection, [],
    [nop,
        if(eq(fld(this, f_lastKeyDirection), sf('JcCanvas', 'LEFT')), [
            set(fld(this, f_keyDirection), sf('JcCanvas', 'RIGHT')),
            set(fld(this, f_lastKeyDirection), fld(this, f_keyDirection)),
            set(fld(this, f_xTotalDistance), 0)], [
            if(eq(fld(this, f_lastKeyDirection), sf('JcCanvas', 'RIGHT')), [
            set(fld(this, f_keyDirection), sf('JcCanvas', 'LEFT')),
            set(fld(this, f_lastKeyDirection), fld(this, f_keyDirection)),
            set(fld(this, f_xTotalDistance), 0)], [])])]).

    
jmethod('JcBasePatrolAI', i, jm_disable, [],
    [nop]).

