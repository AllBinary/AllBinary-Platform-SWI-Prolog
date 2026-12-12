% Generated Code Do Not Modify

jclass('JcPrimaryWaypointHelper', 'JObject', [], [f_waypointLayer = null], ['instance' = null], 'org.allbinary.game.input.form', class).

jmethod('JcPrimaryWaypointHelper', s, jclinit, [],
    [nop,
        set(sf('JcPrimaryWaypointHelper', 'instance'), new('JcPrimaryWaypointHelper', []))]).

    
jmethod('JcPrimaryWaypointHelper', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPrimaryWaypointHelper', 'instance'))]).

    
jmethod('JcPrimaryWaypointHelper', s, jnew, [],
    [ret(alloc('JcPrimaryWaypointHelper', jinit_JcPrimaryWaypointHelper, [], false))]).

jmethod('JcPrimaryWaypointHelper', i, jinit_JcPrimaryWaypointHelper, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_waypointLayer), sf('JcNullPathFindingLayer', 'NULL_PATH_FINDING_LAYER'))]).

    
jmethod('JcPrimaryWaypointHelper', i, jm_getWaypointLayer, [],
    [nop,
        ret(fld(this, f_waypointLayer))]).

    
jmethod('JcPrimaryWaypointHelper', i, jm_setWaypointLayer, [l_waypointLayer],
    [nop,
        set(fld(this, f_waypointLayer), l_waypointLayer)]).

