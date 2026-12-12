% Generated Code Do Not Modify

jclass('JcWaypointPathRunnableBase', 'JObject', ['JcRunnableInterface', 'JcPriorityRunnable'], [f_layerDistanceUtil = null, f_pathFindingLayer = null, f_targetPathFindingLayer = null, f_priorityP = 0, f_runningP = false], [], 'org.allbinary.game.layer', class).

jmethod('JcWaypointPathRunnableBase', s, jclinit, [],
    [nop]).

jmethod('JcWaypointPathRunnableBase', s, jnew, [],
    [ret(alloc('JcWaypointPathRunnableBase', jinit_JcWaypointPathRunnableBase, [], false))]).

jmethod('JcWaypointPathRunnableBase', i, jinit_JcWaypointPathRunnableBase, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_layerDistanceUtil), scall('JcLayerDistanceUtil', jm_getInstance, [])),
        set(fld(this, f_pathFindingLayer), sf('JcNullPathFindingLayer', 'NULL_PATH_FINDING_LAYER')),
        set(fld(this, f_targetPathFindingLayer), sf('JcNullPathFindingLayer', 'NULL_PATH_FINDING_LAYER')),
        set(fld(this, f_priorityP), sf('JcInteger', 'MAX_VALUE'))]).

    
jmethod('JcWaypointPathRunnableBase', i, jm_isRunning, [],
    [nop,
        ret(fld(this, f_runningP))]).

    
jmethod('JcWaypointPathRunnableBase', i, jm_setRunning, [l_isRunning],
    [nop,
        set(fld(this, f_runningP), l_isRunning)]).

    
jmethod('JcWaypointPathRunnableBase', i, jm_setThread, [l_thread],
    [nop]).

    
jmethod('JcWaypointPathRunnableBase', i, jm_setTargetLayer, [l_waypointLayer],
    [nop,
        set(fld(this, f_targetPathFindingLayer), l_waypointLayer),
        do(send(this, jm_setPriority, []))]).

    
jmethod('JcWaypointPathRunnableBase', i, jm_setPriority, [],
    [nop,
        local(l_pathFindingLayer, fld(this, f_pathFindingLayer)),
        local(l_targetLayer, fld(this, f_targetPathFindingLayer)),
        if(ne(l_targetLayer, null), [
            local(l_distance, send(fld(this, f_layerDistanceUtil), jm_getDistance, [l_targetLayer, l_pathFindingLayer])),
            local(l_distanceCategory, bin(i, div, l_distance, 70)),
            set(fld(this, f_priorityP), l_distanceCategory)], [])]).

    
jmethod('JcWaypointPathRunnableBase', i, jm_getTargetLayer, [],
    [nop,
        ret(fld(this, f_targetPathFindingLayer))]).

    
jmethod('JcWaypointPathRunnableBase', i, jm_setUnitLayer, [l_unitLayer],
    [nop,
        set(fld(this, f_pathFindingLayer), l_unitLayer)]).

    
jmethod('JcWaypointPathRunnableBase', i, jm_getPriority, [],
    [nop,
        ret(fld(this, f_priorityP))]).

    
jmethod('JcWaypointPathRunnableBase', i, jm_isDone, [],
    [nop,
        ret(true)]).

    
jmethod('JcWaypointPathRunnableBase', i, jm_run, [],
    [nop]).

    
jmethod('JcWaypointPathRunnableBase', i, jm_reset, [],
    [nop]).

