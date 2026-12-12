% Generated Code Do Not Modify

jclass('JcRTSLayer2SelectedLogHelper', 'JcRTSLayer2LogHelper', [], [f_logUtil = null, f_TRACK_TO_FIRE_OR_MOVE = null, f_BUILDING_CHASE = null], ['instanceC' = null], 'org.allbinary.game.layer', class).

jmethod('JcRTSLayer2SelectedLogHelper', s, jclinit, [],
    [nop,
        do(scall('JcRTSLayer2LogHelper', jclinit, [])),
        set(sf('JcRTSLayer2SelectedLogHelper', 'instanceC'), new('JcRTSLayer2SelectedLogHelper', []))]).

jmethod('JcRTSLayer2SelectedLogHelper', s, jnew, [],
    [ret(alloc('JcRTSLayer2SelectedLogHelper', jinit_JcRTSLayer2SelectedLogHelper, [], false))]).

jmethod('JcRTSLayer2SelectedLogHelper', i, jinit_JcRTSLayer2SelectedLogHelper, [],
    [do(nv(this, 'JcRTSLayer2LogHelper', jinit_JcRTSLayer2LogHelper, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_TRACK_TO_FIRE_OR_MOVE), "trackTo:fireOrMove"),
        set(fld(this, f_BUILDING_CHASE), "buildingChase")]).

    
jmethod('JcRTSLayer2SelectedLogHelper', s, jm_getInstance, [],
    [nop,
        ret(sf('JcRTSLayer2SelectedLogHelper', 'instanceC'))]).

    
jmethod('JcRTSLayer2SelectedLogHelper', i, jm_steeringUp, [l_pathFindingLayerInterface],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [send(l_pathFindingLayerInterface, jm_getName, [])]), jm_append, [" steering - Up"]), jm_toString, []), this, fld(this, f_TRACK_TO_FIRE_OR_MOVE)]))]).

    
jmethod('JcRTSLayer2SelectedLogHelper', i, jm_steeringFireOrStop, [l_pathFindingLayerInterface],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [send(l_pathFindingLayerInterface, jm_getName, [])]), jm_append, [" steering - Fire/All Stop"]), jm_toString, []), this, fld(this, f_TRACK_TO_FIRE_OR_MOVE)]))]).

    
jmethod('JcRTSLayer2SelectedLogHelper', i, jm_buildingAbove, [l_pathFindingLayerInterface],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [send(l_pathFindingLayerInterface, jm_getName, [])]), jm_append, [" Building Above"]), jm_toString, []), this, fld(this, f_BUILDING_CHASE)]))]).

    
jmethod('JcRTSLayer2SelectedLogHelper', i, jm_buildingChaseLeft, [l_pathFindingLayerInterface, l_angle],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(new('JcStringMaker', []), jm_append, [send(l_pathFindingLayerInterface, jm_getName, [])]), jm_append, [" steering - Going Left: "]), jm_appendint, [l_angle]), jm_toString, []), this, fld(this, f_BUILDING_CHASE)]))]).

    
jmethod('JcRTSLayer2SelectedLogHelper', i, jm_buildingChaseRight, [l_pathFindingLayerInterface, l_angle],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(new('JcStringMaker', []), jm_append, [send(l_pathFindingLayerInterface, jm_getName, [])]), jm_append, [" steering - Going Right: "]), jm_appendint, [l_angle]), jm_toString, []), this, fld(this, f_BUILDING_CHASE)]))]).

    
jmethod('JcRTSLayer2SelectedLogHelper', i, jm_buildingDown, [l_pathFindingLayerInterface],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [send(l_pathFindingLayerInterface, jm_getName, [])]), jm_append, [" Building Below"]), jm_toString, []), this, fld(this, f_BUILDING_CHASE)]))]).

    
jmethod('JcRTSLayer2SelectedLogHelper', i, jm_buildingChaseDown, [l_pathFindingLayerInterface, l_angle],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(new('JcStringMaker', []), jm_append, [send(l_pathFindingLayerInterface, jm_getName, [])]), jm_append, [" steering - Going Down: "]), jm_appendint, [l_angle]), jm_toString, []), this, fld(this, f_BUILDING_CHASE)]))]).

    
jmethod('JcRTSLayer2SelectedLogHelper', i, jm_buildingChaseUp, [l_pathFindingLayerInterface, l_angle],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(new('JcStringMaker', []), jm_append, [send(l_pathFindingLayerInterface, jm_getName, [])]), jm_append, [" steering - Going Up: "]), jm_appendint, [l_angle]), jm_toString, []), this, fld(this, f_BUILDING_CHASE)]))]).

    
jmethod('JcRTSLayer2SelectedLogHelper', i, jm_buildingLeft, [l_pathFindingLayerInterface],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [send(l_pathFindingLayerInterface, jm_getName, [])]), jm_append, [" Building Left"]), jm_toString, []), this, fld(this, f_BUILDING_CHASE)]))]).

    
jmethod('JcRTSLayer2SelectedLogHelper', i, jm_buildingRight, [l_pathFindingLayerInterface],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [send(l_pathFindingLayerInterface, jm_getName, [])]), jm_append, [" Building Right"]), jm_toString, []), this, fld(this, f_BUILDING_CHASE)]))]).

