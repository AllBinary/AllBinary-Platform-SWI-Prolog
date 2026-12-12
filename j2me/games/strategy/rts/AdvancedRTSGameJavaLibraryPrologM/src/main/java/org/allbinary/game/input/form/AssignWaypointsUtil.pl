% Generated Code Do Not Modify

jclass('JcAssignWaypointsUtil', 'JObject', [], [f_logUtil = null, f_WAYPOINT_EVENT = null], ['instance' = null], 'org.allbinary.game.input.form', class).

jmethod('JcAssignWaypointsUtil', s, jclinit, [],
    [nop,
        set(sf('JcAssignWaypointsUtil', 'instance'), new('JcAssignWaypointsUtil', []))]).

jmethod('JcAssignWaypointsUtil', s, jnew, [],
    [ret(alloc('JcAssignWaypointsUtil', jinit_JcAssignWaypointsUtil, [], false))]).

jmethod('JcAssignWaypointsUtil', i, jinit_JcAssignWaypointsUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_WAYPOINT_EVENT), new('JcRTSLayerEvent', [sf('JcNullPathFindingLayer', 'NULL_PATH_FINDING_LAYER')]))]).

    
jmethod('JcAssignWaypointsUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAssignWaypointsUtil', 'instance'))]).

    
jmethod('JcAssignWaypointsUtil', i, jm_set, [l_unitLayer, l_ownerAdvancedRTSGameLayer],
    [nop,
        try([
            local(l_list, send(send(l_ownerAdvancedRTSGameLayer, jm_getWaypointBehavior, []), jm_getOwnedWaypointList, [])),
            local(l_unitWaypointBehavior, send(l_unitLayer, jm_getWaypointBehavior, [])),
            for([local(l_index, bin(i, sub, send(l_list, jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
                local(l_ownedWaypointLayer, send(l_list, jm_get, [l_index])),
                do(send(fld(this, f_WAYPOINT_EVENT), jm_setRtsLayer, [l_ownedWaypointLayer])),
                do(send(l_unitWaypointBehavior, jm_onWaypointEvent, [fld(this, f_WAYPOINT_EVENT)]))]),
            local(l_waypointLayer, send(scall('JcPrimaryWaypointHelper', jm_getInstance, []), jm_getWaypointLayer, [])),
            if(ne(l_waypointLayer, sf('JcNullPathFindingLayer', 'NULL_PATH_FINDING_LAYER')), [
                do(send(fld(this, f_WAYPOINT_EVENT), jm_setRtsLayer, [l_waypointLayer])),
                do(send(l_unitWaypointBehavior, jm_onWaypointEvent, [fld(this, f_WAYPOINT_EVENT)]))], [])], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, "set", l_e]))])], none)]).

