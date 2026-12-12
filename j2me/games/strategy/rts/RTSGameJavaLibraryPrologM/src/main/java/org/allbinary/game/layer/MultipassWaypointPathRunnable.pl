% Generated Code Do Not Modify

jclass('JcMultipassWaypointPathRunnable', 'JcWaypointPathRunnableBase', [], [f_logUtil = null, f_basicArrayListUtil = null, f_multipassState = null, f_done = false, f_list = null, f_pathFindingInfo = null, f_FIRST_RUNNABLE = null, f_SECOND_RUNNABLE = null, f_END_RUNNABLE = null, f_ALREADY_ENDED_RUNNABLE = null, f_currentPassRunnable = null], [], 'org.allbinary.game.layer', class).

jclass('JcMultipassWaypointPathRunnable_FirstRunnable', 'JcARunnable', [], [f_multipassWaypointPathRunnable = null], [], 'org.allbinary.game.layer', class).

jmethod('JcMultipassWaypointPathRunnable_FirstRunnable', s, jclinit, [],
    [nop,
        do(scall('JcARunnable', jclinit, []))]).

        
jmethod('JcMultipassWaypointPathRunnable_FirstRunnable', s, jnew, [l_multipassWaypointPathRunnable],
    [ret(alloc('JcMultipassWaypointPathRunnable_FirstRunnable', jinit_JcMultipassWaypointPathRunnable_FirstRunnable, [l_multipassWaypointPathRunnable], true))]).

jmethod('JcMultipassWaypointPathRunnable_FirstRunnable', i, jinit_JcMultipassWaypointPathRunnable_FirstRunnable, [l_multipassWaypointPathRunnable],
    [nop,
        do(nv(this, 'JcARunnable', jinit_JcARunnable, [])),
            set(fld(this, f_multipassWaypointPathRunnable), l_multipassWaypointPathRunnable)]).

        
jmethod('JcMultipassWaypointPathRunnable_FirstRunnable', i, jm_run, [],
    [nop,
            do(send(fld(this, f_multipassWaypointPathRunnable), jm_processFirstRunnable, []))]).

jclass('JcMultipassWaypointPathRunnable_SecondRunnable', 'JcARunnable', [], [f_multipassWaypointPathRunnable = null], [], 'org.allbinary.game.layer', class).

jmethod('JcMultipassWaypointPathRunnable_SecondRunnable', s, jclinit, [],
    [nop,
        do(scall('JcARunnable', jclinit, []))]).

        
jmethod('JcMultipassWaypointPathRunnable_SecondRunnable', s, jnew, [l_multipassWaypointPathRunnable],
    [ret(alloc('JcMultipassWaypointPathRunnable_SecondRunnable', jinit_JcMultipassWaypointPathRunnable_SecondRunnable, [l_multipassWaypointPathRunnable], true))]).

jmethod('JcMultipassWaypointPathRunnable_SecondRunnable', i, jinit_JcMultipassWaypointPathRunnable_SecondRunnable, [l_multipassWaypointPathRunnable],
    [nop,
        do(nv(this, 'JcARunnable', jinit_JcARunnable, [])),
            set(fld(this, f_multipassWaypointPathRunnable), l_multipassWaypointPathRunnable)]).

        
jmethod('JcMultipassWaypointPathRunnable_SecondRunnable', i, jm_run, [],
    [nop,
            do(send(fld(this, f_multipassWaypointPathRunnable), jm_processSecondRunnable, []))]).

jclass('JcMultipassWaypointPathRunnable_EndRunnable', 'JcARunnable', [], [f_multipassWaypointPathRunnable = null], [], 'org.allbinary.game.layer', class).

jmethod('JcMultipassWaypointPathRunnable_EndRunnable', s, jclinit, [],
    [nop,
        do(scall('JcARunnable', jclinit, []))]).

        
jmethod('JcMultipassWaypointPathRunnable_EndRunnable', s, jnew, [l_multipassWaypointPathRunnable],
    [ret(alloc('JcMultipassWaypointPathRunnable_EndRunnable', jinit_JcMultipassWaypointPathRunnable_EndRunnable, [l_multipassWaypointPathRunnable], true))]).

jmethod('JcMultipassWaypointPathRunnable_EndRunnable', i, jinit_JcMultipassWaypointPathRunnable_EndRunnable, [l_multipassWaypointPathRunnable],
    [nop,
        do(nv(this, 'JcARunnable', jinit_JcARunnable, [])),
            set(fld(this, f_multipassWaypointPathRunnable), l_multipassWaypointPathRunnable)]).

        
jmethod('JcMultipassWaypointPathRunnable_EndRunnable', i, jm_run, [],
    [nop,
            do(send(fld(this, f_multipassWaypointPathRunnable), jm_processEndRunnable, []))]).

jmethod('JcMultipassWaypointPathRunnable', s, jclinit, [],
    [nop,
        do(scall('JcWaypointPathRunnableBase', jclinit, []))]).

    
jmethod('JcMultipassWaypointPathRunnable', s, jnew, [],
    [ret(alloc('JcMultipassWaypointPathRunnable', jinit_JcMultipassWaypointPathRunnable, [], false))]).

jmethod('JcMultipassWaypointPathRunnable', i, jinit_JcMultipassWaypointPathRunnable, [],
    [nop,
        do(nv(this, 'JcWaypointPathRunnableBase', jinit_JcWaypointPathRunnableBase, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_basicArrayListUtil), scall('JcBasicArrayListUtil', jm_getInstance, [])),
        set(fld(this, f_multipassState), new('JcMultipassState', [])),
        set(fld(this, f_done), false),
        set(fld(this, f_list), send(fld(this, f_basicArrayListUtil), jm_getImmutableInstance, [])),
        set(fld(this, f_pathFindingInfo), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)),
        set(fld(this, f_FIRST_RUNNABLE), newouter(this, 'JcMultipassWaypointPathRunnable_FirstRunnable', [this])),
        set(fld(this, f_SECOND_RUNNABLE), newouter(this, 'JcMultipassWaypointPathRunnable_SecondRunnable', [this])),
        set(fld(this, f_END_RUNNABLE), newouter(this, 'JcMultipassWaypointPathRunnable_EndRunnable', [this])),
        set(fld(this, f_ALREADY_ENDED_RUNNABLE), anon(1, 'JcAnon_org_allbinary_game_layer_MultipassWaypointPathRunnable_1', 'JcARunnable', [], [m(jm_run, [], [nop,
            throw(new('JcRuntimeException', []))])], [])),
        set(fld(this, f_currentPassRunnable), fld(this, f_FIRST_RUNNABLE))]).

    
jmethod('JcMultipassWaypointPathRunnable', i, jm_setRunning, [l_isRunning],
    [nop,
        set(fld(this, f_runningP), l_isRunning),
        if(fld(this, f_runningP), [
            do(send(this, jm_reset, [])),
            set(fld(this, f_done), false)], [])]).

    
jmethod('JcMultipassWaypointPathRunnable', i, jm_run, [],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        try([
            do(send(fld(this, f_currentPassRunnable), jm_run, []))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_RUN), l_e])),
            do(send(this, jm_setRunning, [false]))])], none)]).

    
jmethod('JcMultipassWaypointPathRunnable', i, jm_reset2, [],
    [nop,
        set(fld(fld(this, f_multipassState), f_step), 0),
        set(fld(fld(this, f_multipassState), f_iteration), 0),
        set(fld(fld(this, f_multipassState), f_iteration2), 0),
        set(fld(this, f_pathFindingInfo), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcMultipassWaypointPathRunnable', i, jm_finish, [],
    [nop,
        do(send(this, jm_reset2, [])),
        set(fld(this, f_currentPassRunnable), fld(this, f_ALREADY_ENDED_RUNNABLE)),
        set(fld(this, f_done), true)]).

    
jmethod('JcMultipassWaypointPathRunnable', i, jm_isDone, [],
    [nop,
        ret(fld(this, f_done))]).

    
jmethod('JcMultipassWaypointPathRunnable', i, jm_reset, [],
    [nop,
        do(send(this, jm_reset2, [])),
        set(fld(this, f_currentPassRunnable), fld(this, f_FIRST_RUNNABLE)),
        set(fld(this, f_done), false)]).

    
jmethod('JcMultipassWaypointPathRunnable', i, jm_processFirstRunnable, [],
    [nop,
        try([
            do(send(send(fld(this, f_pathFindingLayer), jm_getWaypointRunnableLogHelper, []), jm_start, [fld(this, f_pathFindingLayer)])),
            do(send(this, jm_reset2, [])),
            local(l_geographicMapCellPosition, send(fld(this, f_pathFindingLayer), jm_getCurrentGeographicMapCellPosition, [])),
            if(eq(l_geographicMapCellPosition, null), [
                throw(new('JcException', ["Should never be running here"]))], []),
            set(fld(this, f_pathFindingInfo), send(send(send(fld(this, f_targetPathFindingLayer), jm_getWaypointBehavior, []), jm_getWaypoint, []), jm_getPathFindingInfo, [l_geographicMapCellPosition])),
            local(l_localPathFindingInfo, fld(this, f_pathFindingInfo)),
            set(fld(this, f_list), send(send(send(fld(this, f_targetPathFindingLayer), jm_getWaypointBehavior, []), jm_getWaypoint, []), jm_getPathsList, [l_geographicMapCellPosition, l_localPathFindingInfo, fld(this, f_multipassState)])),
            if(ne(fld(this, f_list), send(fld(this, f_basicArrayListUtil), jm_getImmutableInstance, [])), [
                do(send(fld(this, f_END_RUNNABLE), jm_run, []))], [
                set(fld(this, f_currentPassRunnable), fld(this, f_SECOND_RUNNABLE))])], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_RUN), l_e])),
            do(send(this, jm_setRunning, [false])),
            do(send(this, jm_finish, []))])], none)]).

    
jmethod('JcMultipassWaypointPathRunnable', i, jm_processSecondRunnable, [],
    [nop,
        try([
            local(l_geographicMapCellPosition, send(fld(this, f_pathFindingLayer), jm_getCurrentGeographicMapCellPosition, [])),
            local(l_localPathFindingInfo, fld(this, f_pathFindingInfo)),
            set(fld(this, f_list), send(send(send(fld(this, f_targetPathFindingLayer), jm_getWaypointBehavior, []), jm_getWaypoint, []), jm_getPathsList, [l_geographicMapCellPosition, l_localPathFindingInfo, fld(this, f_multipassState)])),
            if(ne(fld(this, f_list), send(fld(this, f_basicArrayListUtil), jm_getImmutableInstance, [])), [
                do(send(fld(this, f_END_RUNNABLE), jm_run, []))], [])], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_RUN), l_e])),
            do(send(this, jm_setRunning, [false])),
            do(send(this, jm_finish, []))])], none)]).

    
jmethod('JcMultipassWaypointPathRunnable', i, jm_processEndRunnable, [],
    [nop,
        try([
            local(l_waypointBehavior, send(fld(this, f_pathFindingLayer), jm_getWaypointBehavior, [])),
            do(send(l_waypointBehavior, jm_setWaypointPathsList, [fld(this, f_list)])),
            do(send(send(fld(this, f_pathFindingLayer), jm_getWaypointRunnableLogHelper, []), jm_end, [fld(this, f_pathFindingLayer)]))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_RUN), l_e])),
            do(send(this, jm_setRunning, [false]))])], none),
        do(send(this, jm_finish, []))]).

jclass('JcAnon_org_allbinary_game_layer_MultipassWaypointPathRunnable_1', 'JcARunnable', [], [jcap = []], [], 'org.allbinary.game.layer', anonymous).

