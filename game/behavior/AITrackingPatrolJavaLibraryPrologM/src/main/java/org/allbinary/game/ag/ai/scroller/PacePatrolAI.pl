% Generated Code Do Not Modify

jclass('JcPacePatrolAI', 'JcBasePatrolAI', ['JcTrackingEventListenerInterface'], [f_trackingList = null, f_firingDistance = 0, f_isFollowLimitedByTerrain = false], [], 'org.allbinary.game.ag.ai.scroller', class).

jmethod('JcPacePatrolAI', s, jclinit, [],
    [nop,
        do(scall('JcBasePatrolAI', jclinit, []))]).

    
jmethod('JcPacePatrolAI', s, jnew, [l_hashtable, l_ownerLayerInterface, l_gameInput],
    [ret(alloc('JcPacePatrolAI', jinit_JcPacePatrolAI, [l_hashtable, l_ownerLayerInterface, l_gameInput], false))]).

jmethod('JcPacePatrolAI', i, jinit_JcPacePatrolAI, [l_hashtable, l_ownerLayerInterface, l_gameInput],
    [nop,
        do(nv(this, 'JcBasePatrolAI', jinit_JcBasePatrolAI, [l_hashtable, l_ownerLayerInterface, l_gameInput])),
        set(fld(this, f_isFollowLimitedByTerrain), false),
        do(send(scall('JcTrackingEventHandler', jm_getInstance, []), jm_addListenerInterface, [this])),
        set(fld(this, f_trackingList), new('JcBasicArrayListD', []))]).

    
jmethod('JcPacePatrolAI', i, jm_processAI, [l_allBinaryLayerManager],
    [nop,
        do(send(this, jm_update, [])),
        local(l_direction, send(this, jm_setFiringDirectionForTargetIfInRange, [])),
        local(l_directionFactory, scall('JcDirectionFactory', jm_getInstance, [])),
        if(eq(l_direction, fld(l_directionFactory, f_LEFT)), [
            if(or(ne(fld(this, f_lastKeyDirection), fld(this, f_keyDirection)), not(fld(this, f_isFollowLimitedByTerrain))), [
                do(sup(this, 'JcBasePatrolAI', jm_processKeyAI, [sf('JcCanvas', 'LEFT')]))], []),
            set(fld(this, f_keyDirection), sf('JcCanvas', 'LEFT')),
            set(fld(this, f_lastKeyDirection), fld(this, f_keyDirection)),
            set(fld(this, f_xTotalDistance), 0),
            do(sup(this, 'JcBasePatrolAI', jm_processKeyAI, [sf('JcCanvas', 'KEY_NUM1')]))], [
            if(eq(l_direction, fld(l_directionFactory, f_RIGHT)), [
            if(or(ne(fld(this, f_lastKeyDirection), fld(this, f_keyDirection)), not(fld(this, f_isFollowLimitedByTerrain))), [
                do(sup(this, 'JcBasePatrolAI', jm_processKeyAI, [sf('JcCanvas', 'RIGHT')]))], []),
            set(fld(this, f_keyDirection), sf('JcCanvas', 'RIGHT')),
            set(fld(this, f_lastKeyDirection), fld(this, f_keyDirection)),
            set(fld(this, f_xTotalDistance), 0),
            do(sup(this, 'JcBasePatrolAI', jm_processKeyAI, [sf('JcCanvas', 'KEY_NUM1')]))], [
            do(sup(this, 'JcBasePatrolAI', jm_processKeyAI, [fld(this, f_keyDirection)]))])])]).

    
jmethod('JcPacePatrolAI', i, jm_setFiringDirectionForTargetIfInRange, [],
    [nop,
        local(l_directionFactory, scall('JcDirectionFactory', jm_getInstance, [])),
        local(l_ownerLayerInterface, send(this, jm_getOwnerLayerInterface, [])),
        local(l_direction, fld(l_directionFactory, f_NOT_BORDERED_WITH)),
        local(l_lastTrackingEvent, null),
        local(l_lastTrackingLayerInterface, null),
        local(l_directionCompositeInterface, null),
        local(l_size, send(fld(this, f_trackingList), jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_lastTrackingEvent, send(fld(this, f_trackingList), jm_get, [0])),
            set(l_lastTrackingLayerInterface, send(l_lastTrackingEvent, jm_getLayerInterface, [])),
            local(l_x, send(l_lastTrackingLayerInterface, jm_getXP, [])),
            local(l_y, send(l_lastTrackingLayerInterface, jm_getYP, [])),
            local(l_yDistance, bin(i, sub, bin(i, sub, send(l_ownerLayerInterface, jm_getYP, []), l_y), send(l_ownerLayerInterface, jm_getHeight, []))),
            local(l_xDistance, bin(i, sub, bin(i, sub, send(l_ownerLayerInterface, jm_getXP, []), l_x), send(l_ownerLayerInterface, jm_getWidth, []))),
            local(l_absXDistance, rt(math_abs, [l_xDistance])),
            local(l_absYDistance, rt(math_abs, [l_yDistance])),
            if(cmp(le, l_absYDistance, 100), [
                if(cmp(lt, l_absXDistance, bin(i, div, send(this, jm_getFiringDistance, []), 2)), [
                    set(l_directionCompositeInterface, send(this, jm_getOwnerLayerInterface, [])),
                    if(and(cmp(lt, l_xDistance, 0), eq(send(l_directionCompositeInterface, jm_getDirection, []), fld(l_directionFactory, f_RIGHT))), [
                        set(l_direction, fld(l_directionFactory, f_RIGHT))], [
                        if(and(cmp(gt, l_xDistance, 0), eq(send(l_directionCompositeInterface, jm_getDirection, []), fld(l_directionFactory, f_LEFT))), [
                        set(l_direction, fld(l_directionFactory, f_LEFT))], [])])], [])], [])]),
        ret(l_direction)]).

    
jmethod('JcPacePatrolAI', i, jm_disable, [],
    [nop]).

    
jmethod('JcPacePatrolAI', i, jm_onEvent, [l_eventObject],
    [nop,
        do(scall('JcForcedLogUtil', jm_log, [fld(scall('JcEventStrings', jm_getInstance, []), f_PERFORMANCE_MESSAGE), this]))]).

    
jmethod('JcPacePatrolAI', i, jm_onMovement, [l_trackingEvent],
    [nop,
        do(send(fld(this, f_trackingList), jm_clear, [])),
        do(send(fld(this, f_trackingList), jm_add, [l_trackingEvent]))]).

    
jmethod('JcPacePatrolAI', i, jm_getFiringDistance, [],
    [nop,
        ret(fld(this, f_firingDistance))]).

    
jmethod('JcPacePatrolAI', i, jm_setFiringDistance, [l_firingDistance],
    [nop,
        set(fld(this, f_firingDistance), l_firingDistance)]).

