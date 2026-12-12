% Generated Code Do Not Modify

jclass('JcWaypointRunnableSelectedLogHelper', 'JcWaypointRunnableLogHelper', [], [f_logUtil = null, f_commonStrings = null], ['instanceC' = null], 'org.allbinary.game.layer.waypoint', class).

jmethod('JcWaypointRunnableSelectedLogHelper', s, jclinit, [],
    [nop,
        do(scall('JcWaypointRunnableLogHelper', jclinit, [])),
        set(sf('JcWaypointRunnableSelectedLogHelper', 'instanceC'), new('JcWaypointRunnableSelectedLogHelper', []))]).

jmethod('JcWaypointRunnableSelectedLogHelper', s, jnew, [],
    [ret(alloc('JcWaypointRunnableSelectedLogHelper', jinit_JcWaypointRunnableSelectedLogHelper, [], false))]).

jmethod('JcWaypointRunnableSelectedLogHelper', i, jinit_JcWaypointRunnableSelectedLogHelper, [],
    [do(nv(this, 'JcWaypointRunnableLogHelper', jinit_JcWaypointRunnableLogHelper, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, []))]).

    
jmethod('JcWaypointRunnableSelectedLogHelper', s, jm_getInstance, [],
    [nop,
        ret(sf('JcWaypointRunnableSelectedLogHelper', 'instanceC'))]).

    
jmethod('JcWaypointRunnableSelectedLogHelper', i, jm_start, [l_pathFindingLayerInterface],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [send(l_pathFindingLayerInterface, jm_getName, [])]), jm_append, [fld(fld(this, f_commonStrings), f_START_RUNNABLE)]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_RUN)]))]).

    
jmethod('JcWaypointRunnableSelectedLogHelper', i, jm_end, [l_pathFindingLayerInterface],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [send(l_pathFindingLayerInterface, jm_getName, [])]), jm_append, [fld(fld(this, f_commonStrings), f_END_RUNNABLE)]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_RUN)]))]).

