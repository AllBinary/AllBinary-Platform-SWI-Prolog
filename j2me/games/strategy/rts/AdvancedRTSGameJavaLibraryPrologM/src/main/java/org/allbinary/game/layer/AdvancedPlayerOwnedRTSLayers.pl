% Generated Code Do Not Modify

jclass('JcAdvancedPlayerOwnedRTSLayers', 'JcPlayerOwnedRTSLayers', [], [f_unitsList = null, f_waypointsList = null, f_buildingList = null, f_baseList = null, f_garrisonList = null, f_houseList = null, f_labList = null, f_factoryList = null], [], 'org.allbinary.game.layer', class).

jmethod('JcAdvancedPlayerOwnedRTSLayers', s, jclinit, [],
    [nop,
        do(scall('JcPlayerOwnedRTSLayers', jclinit, []))]).

jmethod('JcAdvancedPlayerOwnedRTSLayers', s, jnew, [],
    [ret(alloc('JcAdvancedPlayerOwnedRTSLayers', jinit_JcAdvancedPlayerOwnedRTSLayers, [], false))]).

jmethod('JcAdvancedPlayerOwnedRTSLayers', i, jinit_JcAdvancedPlayerOwnedRTSLayers, [],
    [do(nv(this, 'JcPlayerOwnedRTSLayers', jinit_JcPlayerOwnedRTSLayers, [])),
        set(fld(this, f_unitsList), new('JcBasicArrayListD', [])),
        set(fld(this, f_waypointsList), new('JcBasicArrayListD', [])),
        set(fld(this, f_buildingList), new('JcBasicArrayListD', [])),
        set(fld(this, f_baseList), new('JcBasicArrayListD', [])),
        set(fld(this, f_garrisonList), new('JcBasicArrayListD', [])),
        set(fld(this, f_houseList), new('JcBasicArrayListD', [])),
        set(fld(this, f_labList), new('JcBasicArrayListD', [])),
        set(fld(this, f_factoryList), new('JcBasicArrayListD', []))]).

    
jmethod('JcAdvancedPlayerOwnedRTSLayers', i, jm_addUnit, [l_rtsLayer],
    [nop,
        do(send(fld(this, f_unitsList), jm_add, [l_rtsLayer])),
        do(send(fld(this, f_rtsLayerList), jm_add, [l_rtsLayer]))]).

    
jmethod('JcAdvancedPlayerOwnedRTSLayers', i, jm_addWaypoint, [l_rtsLayer],
    [nop,
        do(send(fld(this, f_waypointsList), jm_add, [l_rtsLayer])),
        do(send(fld(this, f_rtsLayerList), jm_add, [l_rtsLayer]))]).

    
jmethod('JcAdvancedPlayerOwnedRTSLayers', i, jm_addBase, [l_rtsLayer],
    [nop,
        do(send(fld(this, f_baseList), jm_add, [l_rtsLayer])),
        do(send(fld(this, f_buildingList), jm_add, [l_rtsLayer])),
        do(send(fld(this, f_rtsLayerList), jm_add, [l_rtsLayer]))]).

    
jmethod('JcAdvancedPlayerOwnedRTSLayers', i, jm_addGarrison, [l_rtsLayer],
    [nop,
        do(send(fld(this, f_garrisonList), jm_add, [l_rtsLayer])),
        do(send(fld(this, f_buildingList), jm_add, [l_rtsLayer])),
        do(send(fld(this, f_rtsLayerList), jm_add, [l_rtsLayer]))]).

    
jmethod('JcAdvancedPlayerOwnedRTSLayers', i, jm_addHouse, [l_rtsLayer],
    [nop,
        do(send(fld(this, f_houseList), jm_add, [l_rtsLayer])),
        do(send(fld(this, f_buildingList), jm_add, [l_rtsLayer])),
        do(send(fld(this, f_rtsLayerList), jm_add, [l_rtsLayer]))]).

    
jmethod('JcAdvancedPlayerOwnedRTSLayers', i, jm_addLab, [l_rtsLayer],
    [nop,
        do(send(fld(this, f_labList), jm_add, [l_rtsLayer])),
        do(send(fld(this, f_buildingList), jm_add, [l_rtsLayer])),
        do(send(fld(this, f_rtsLayerList), jm_add, [l_rtsLayer]))]).

    
jmethod('JcAdvancedPlayerOwnedRTSLayers', i, jm_addFactory, [l_rtsLayer],
    [nop,
        do(send(fld(this, f_factoryList), jm_add, [l_rtsLayer])),
        do(send(fld(this, f_buildingList), jm_add, [l_rtsLayer])),
        do(send(fld(this, f_rtsLayerList), jm_add, [l_rtsLayer]))]).

    
jmethod('JcAdvancedPlayerOwnedRTSLayers', i, jm_removeUnit, [l_gameLayer],
    [nop,
        do(send(fld(this, f_unitsList), jm_remove, [l_gameLayer])),
        do(send(fld(this, f_rtsLayerList), jm_remove, [l_gameLayer]))]).

    
jmethod('JcAdvancedPlayerOwnedRTSLayers', i, jm_removeWaypoint, [l_gameLayer],
    [nop,
        do(send(fld(this, f_waypointsList), jm_remove, [l_gameLayer])),
        do(send(fld(this, f_rtsLayerList), jm_remove, [l_gameLayer]))]).

    
jmethod('JcAdvancedPlayerOwnedRTSLayers', i, jm_getUnitsList, [],
    [nop,
        ret(fld(this, f_unitsList))]).

    
jmethod('JcAdvancedPlayerOwnedRTSLayers', i, jm_getWaypointsList, [],
    [nop,
        ret(fld(this, f_waypointsList))]).

    
jmethod('JcAdvancedPlayerOwnedRTSLayers', i, jm_getBaseList, [],
    [nop,
        ret(fld(this, f_baseList))]).

    
jmethod('JcAdvancedPlayerOwnedRTSLayers', i, jm_getGarrisonList, [],
    [nop,
        ret(fld(this, f_garrisonList))]).

    
jmethod('JcAdvancedPlayerOwnedRTSLayers', i, jm_getHouseList, [],
    [nop,
        ret(fld(this, f_houseList))]).

    
jmethod('JcAdvancedPlayerOwnedRTSLayers', i, jm_getLabList, [],
    [nop,
        ret(fld(this, f_labList))]).

    
jmethod('JcAdvancedPlayerOwnedRTSLayers', i, jm_getFactoryList, [],
    [nop,
        ret(fld(this, f_factoryList))]).

    
jmethod('JcAdvancedPlayerOwnedRTSLayers', i, jm_getTotalBuildings, [],
    [nop,
        ret(bin(i, add, bin(i, add, bin(i, add, bin(i, add, send(fld(this, f_baseList), jm_size, []), send(fld(this, f_garrisonList), jm_size, [])), send(fld(this, f_houseList), jm_size, [])), send(fld(this, f_labList), jm_size, [])), send(fld(this, f_factoryList), jm_size, [])))]).

    
jmethod('JcAdvancedPlayerOwnedRTSLayers', i, jm_removeBuilding, [l_layerInterface],
    [nop,
        do(send(fld(this, f_buildingList), jm_add, [l_layerInterface])),
        if(send(send(this, jm_getBaseList, []), jm_remove, [l_layerInterface]), [
            do(send(fld(this, f_rtsLayerList), jm_remove, [l_layerInterface]))], [
            if(send(send(this, jm_getFactoryList, []), jm_remove, [l_layerInterface]), [
            do(send(fld(this, f_rtsLayerList), jm_remove, [l_layerInterface]))], [
            if(send(send(this, jm_getGarrisonList, []), jm_remove, [l_layerInterface]), [
            do(send(fld(this, f_rtsLayerList), jm_remove, [l_layerInterface]))], [
            if(send(send(this, jm_getLabList, []), jm_remove, [l_layerInterface]), [
            do(send(fld(this, f_rtsLayerList), jm_remove, [l_layerInterface]))], [
            if(send(send(this, jm_getHouseList, []), jm_remove, [l_layerInterface]), [
            do(send(fld(this, f_rtsLayerList), jm_remove, [l_layerInterface]))], [])])])])])]).

    
jmethod('JcAdvancedPlayerOwnedRTSLayers', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [sup(this, 'JcPlayerOwnedRTSLayers', jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [" Bases: "])),
        do(send(l_stringBuffer, jm_appendint, [send(send(this, jm_getBaseList, []), jm_size, [])])),
        do(send(l_stringBuffer, jm_append, [" Factory: "])),
        do(send(l_stringBuffer, jm_appendint, [send(send(this, jm_getFactoryList, []), jm_size, [])])),
        do(send(l_stringBuffer, jm_append, [" Garrison: "])),
        do(send(l_stringBuffer, jm_appendint, [send(send(this, jm_getGarrisonList, []), jm_size, [])])),
        do(send(l_stringBuffer, jm_append, [" Labs: "])),
        do(send(l_stringBuffer, jm_appendint, [send(send(this, jm_getLabList, []), jm_size, [])])),
        do(send(l_stringBuffer, jm_append, [" Houses: "])),
        do(send(l_stringBuffer, jm_appendint, [send(send(this, jm_getHouseList, []), jm_size, [])])),
        do(send(l_stringBuffer, jm_append, [" Waypoints: "])),
        do(send(l_stringBuffer, jm_appendint, [send(send(this, jm_getWaypointsList, []), jm_size, [])])),
        do(send(l_stringBuffer, jm_append, [" Units: "])),
        do(send(l_stringBuffer, jm_appendint, [send(send(this, jm_getUnitsList, []), jm_size, [])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcAdvancedPlayerOwnedRTSLayers', i, jm_getBuildingList, [],
    [nop,
        ret(fld(this, f_buildingList))]).

