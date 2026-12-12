% Generated Code Do Not Modify

jclass('JcWaypointPathRunnable', 'JcWaypointPathRunnableBase', [], [f_logUtil = null], [], 'org.allbinary.game.layer', class).

jmethod('JcWaypointPathRunnable', s, jclinit, [],
    [nop,
        do(scall('JcWaypointPathRunnableBase', jclinit, []))]).

    
jmethod('JcWaypointPathRunnable', s, jnew, [],
    [ret(alloc('JcWaypointPathRunnable', jinit_JcWaypointPathRunnable, [], false))]).

jmethod('JcWaypointPathRunnable', i, jinit_JcWaypointPathRunnable, [],
    [nop,
        do(nv(this, 'JcWaypointPathRunnableBase', jinit_JcWaypointPathRunnableBase, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcWaypointPathRunnable', i, jm_run, [],
    [nop,
        try([
            do(send(send(fld(this, f_pathFindingLayer), jm_getWaypointRunnableLogHelper, []), jm_start, [fld(this, f_pathFindingLayer)])),
            local(l_waypointBehavior, send(fld(this, f_pathFindingLayer), jm_getWaypointBehavior, [])),
            local(l_geographicMapCellPosition, send(fld(this, f_pathFindingLayer), jm_getCurrentGeographicMapCellPosition, [])),
            if(eq(l_geographicMapCellPosition, null), [
                throw(new('JcException', ["Should never be running here"]))], []),
            do(send(l_waypointBehavior, jm_setWaypointPathsList, [send(send(send(fld(this, f_targetPathFindingLayer), jm_getWaypointBehavior, []), jm_getWaypoint, []), jm_getPathsListRunnable, [l_geographicMapCellPosition])])),
            do(send(send(fld(this, f_pathFindingLayer), jm_getWaypointRunnableLogHelper, []), jm_end, [fld(this, f_pathFindingLayer)])),
            do(scall('JcThread', jm_sleep, [bin(l, add, 15, bin(i, mul, fld(this, f_priorityP), 2))]))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_RUN), l_e])),
            do(send(this, jm_setRunning, [false]))])], none)]).

    
jmethod('JcWaypointPathRunnable', i, jm_isDone, [],
    [nop,
        ret(true)]).

