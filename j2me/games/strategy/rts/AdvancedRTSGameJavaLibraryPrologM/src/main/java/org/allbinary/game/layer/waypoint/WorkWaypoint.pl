% Generated Code Do Not Modify

jclass('JcWorkWaypoint', 'JcWaypoint', [], [], ['ID' = null], 'org.allbinary.game.layer.waypoint', class).

jmethod('JcWorkWaypoint', s, jclinit, [],
    [nop,
        do(scall('JcWaypoint', jclinit, [])),
        set(sf('JcWorkWaypoint', 'ID'), send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_getAt, [25]))]).

    
jmethod('JcWorkWaypoint', s, jnew, [l_ownerLayer],
    [ret(alloc('JcWorkWaypoint', jinit_JcWorkWaypoint, [l_ownerLayer], false))]).

jmethod('JcWorkWaypoint', i, jinit_JcWorkWaypoint, [l_ownerLayer],
    [nop,
        do(nv(this, 'JcWaypoint', jinit_JcWaypoint, [l_ownerLayer, scall('JcWorkSound', jm_getInstance, [])]))]).

    
jmethod('JcWorkWaypoint', i, jm_visit, [l_unitLayer],
    [nop,
        if(any([and(ne(l_unitLayer, null), not(inst(l_unitLayer, 'JcUnitLayer')))]), [ret(sup(this, 'JcWaypoint', jm_visit, [l_unitLayer]))], []),
        if(ne(idx(send(l_unitLayer, jm_getGroupInterface, []), 0), idx(send(fld(this, f_ownerLayer), jm_getGroupInterface, []), 0)), [
            ret], []),
        local(l_size, send(send(this, jm_getConnectedWaypointList, []), jm_size, [])),
        if(cmp(gt, l_size, 0), [
            local(l_occupyList, send(send(fld(this, f_ownerLayer), jm_getGeographicMapCellPositionArea, []), jm_getOccupyingGeographicMapCellPositionList, [])),
            local(l_outOfResources, true),
            local(l_geologicalGeographicMapCellPosition, null),
            local(l_geologicalResource, null),
            for([local(l_index, send(l_occupyList, jm_size, []))], cmp(ge, pre(l_index, i, -1), 0), [], [
                set(l_geologicalGeographicMapCellPosition, send(l_occupyList, jm_get, [l_index])),
                set(l_geologicalResource, send(l_geologicalGeographicMapCellPosition, jm_getGeologicalResource, [])),
                if(cmp(ge, send(l_geologicalResource, jm_getTotal, []), 1), [
                    set(l_outOfResources, false),
                    local(l_maxResourceLoad, conv(i, send(l_unitLayer, jm_getMaxResourceLoad, []))),
                    do(send(l_geologicalResource, jm_remove, [l_maxResourceLoad])),
                    do(send(l_unitLayer, jm_setLoad, [l_maxResourceLoad]))], [])]),
            local(l_waypointInfoHudPaintable, send(fld(this, f_ownerLayer), jm_getHudPaintable, [])),
            if(eq(fld(this, f_ownerLayer), send(l_waypointInfoHudPaintable, jm_getRtsLayer, [])), [
                do(send(l_waypointInfoHudPaintable, jm_updateSelectionInfo, []))], []),
            if(not(l_outOfResources), [
                local(l_unitWaypointBehavior, send(l_unitLayer, jm_getWaypointBehavior, [])),
                local(l_rtsLayer, null),
                while(cmp(gt, send(send(this, jm_getConnectedWaypointList, []), jm_size, []), 0), [
                    set(l_rtsLayer, send(send(this, jm_getConnectedWaypointList, []), jm_get, [0])),
                    if(send(l_rtsLayer, jm_isDestroyed, []), [
                        do(send(send(this, jm_getConnectedWaypointList, []), jm_remove, [l_rtsLayer]))], [
                        do(send(l_unitWaypointBehavior, jm_insertWaypoint, [0, l_rtsLayer])),
                        break])])], [])], [])]).

    
jmethod('JcWorkWaypoint', i, jm_getType, [],
    [nop,
        ret(2)]).

