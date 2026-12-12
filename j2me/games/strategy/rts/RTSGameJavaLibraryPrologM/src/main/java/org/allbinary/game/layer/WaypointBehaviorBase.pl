% Generated Code Do Not Modify

jclass('JcWaypointBehaviorBase', 'JObject', ['JcTickableInterface'], [f_ownedWaypointList = null, f_waypointOverridesAttacking = false, f_waypoint = null, f_steeringVisitorList = null], [], 'org.allbinary.game.layer', class).

jmethod('JcWaypointBehaviorBase', s, jclinit, [],
    [nop]).

    
jmethod('JcWaypointBehaviorBase', s, jnew, [],
    [ret(alloc('JcWaypointBehaviorBase', jinit_JcWaypointBehaviorBase, [], false))]).

jmethod('JcWaypointBehaviorBase', i, jinit_JcWaypointBehaviorBase, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_waypointOverridesAttacking), true),
        set(fld(this, f_waypoint), sf('JcWaypointBase', 'NULL_WAYPOINT_BASE')),
        set(fld(this, f_steeringVisitorList), new('JcBasicArrayListD', [])),
        set(fld(this, f_ownedWaypointList), new('JcBasicArrayListS', [1]))]).

    
jmethod('JcWaypointBehaviorBase', i, jm_getName, [],
    [nop,
        ret(send(send(this, jm_getClass, []), jm_getName, []))]).

    
jmethod('JcWaypointBehaviorBase', i, jm_isRunning, [],
    [nop,
        ret(false)]).

    
jmethod('JcWaypointBehaviorBase', i, jm_processTick, [l_allBinaryLayerManager],
    [nop]).

    
jmethod('JcWaypointBehaviorBase', i, jm_getOwnedWaypointList, [],
    [nop,
        ret(fld(this, f_ownedWaypointList))]).

    
jmethod('JcWaypointBehaviorBase', i, jm_getWaypoint, [],
    [nop,
        ret(fld(this, f_waypoint))]).

    
jmethod('JcWaypointBehaviorBase', i, jm_setWaypoint, [l_waypoint],
    [nop,
        set(fld(this, f_waypoint), l_waypoint)]).

    
jmethod('JcWaypointBehaviorBase', i, jm_getSteeringVisitorList, [],
    [nop,
        ret(fld(this, f_steeringVisitorList))]).

    
jmethod('JcWaypointBehaviorBase', i, jm_getMovementLogicAsString, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcWaypointBehaviorBase', i, jm_isWaypointListEmptyOrOnlyTargets, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcWaypointBehaviorBase', i, jm_isInSensorRange, [l_layerInterface, l_targetDistance],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcWaypointBehaviorBase', i, jm_getCurrentTargetLayerInterface, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcWaypointBehaviorBase', i, jm_getCurrentTargetingStateString, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcWaypointBehaviorBase', i, jm_isTrackingWaypoint, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcWaypointBehaviorBase', i, jm_getCurrentPathGeographicMapCellPosition, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcWaypointBehaviorBase', i, jm_getCurrentGeographicMapCellHistory, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcWaypointBehaviorBase', i, jm_isWaypointOverridesAttacking, [],
    [nop,
        ret(fld(this, f_waypointOverridesAttacking))]).

    
jmethod('JcWaypointBehaviorBase', i, jm_getNextUnvisitedPathGeographicMapCellPosition, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcWaypointBehaviorBase', i, jm_needToMove, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcWaypointBehaviorBase', i, jm_setWaypointPathsList, [l_waypointPathsList],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcWaypointBehaviorBase', i, jm_getWaypointPathsList, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcWaypointBehaviorBase', i, jm_setTarget, [l_layerInterface],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcWaypointBehaviorBase', i, jm_setTargetWithDistance, [l_layerInterface, l_anotherTargetDistance],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcWaypointBehaviorBase', i, jm_clearTarget, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcWaypointBehaviorBase', i, jm_updatePathOnTargetMove, [l_reason],
    [nop]).

