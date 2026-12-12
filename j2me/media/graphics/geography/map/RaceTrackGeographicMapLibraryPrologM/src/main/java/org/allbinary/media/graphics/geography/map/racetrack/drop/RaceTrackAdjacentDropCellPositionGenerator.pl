% Generated Code Do Not Modify

jclass('JcRaceTrackAdjacentDropCellPositionGenerator', 'JcRaceTrackDropCellPositionGenerator', [], [f_layerCoveringCellPositionsUtil = null, f_groupCommonFactory = null, f_surroundingCellPositions = null, f_hashtable = null, f_geographicMapDirectionUtil = null], ['SINGLETON' = null], 'org.allbinary.media.graphics.geography.map.racetrack.drop', class).

jmethod('JcRaceTrackAdjacentDropCellPositionGenerator', s, jclinit, [],
    [nop,
        do(scall('JcRaceTrackDropCellPositionGenerator', jclinit, [])),
        set(sf('JcRaceTrackAdjacentDropCellPositionGenerator', 'SINGLETON'), new('JcRaceTrackAdjacentDropCellPositionGenerator', []))]).

    
jmethod('JcRaceTrackAdjacentDropCellPositionGenerator', s, jm_getInstance, [],
    [nop,
        ret(sf('JcRaceTrackAdjacentDropCellPositionGenerator', 'SINGLETON'))]).

    
jmethod('JcRaceTrackAdjacentDropCellPositionGenerator', s, jnew, [],
    [ret(alloc('JcRaceTrackAdjacentDropCellPositionGenerator', jinit_JcRaceTrackAdjacentDropCellPositionGenerator, [], false))]).

jmethod('JcRaceTrackAdjacentDropCellPositionGenerator', i, jinit_JcRaceTrackAdjacentDropCellPositionGenerator, [],
    [nop,
        do(nv(this, 'JcRaceTrackDropCellPositionGenerator', jinit_JcRaceTrackDropCellPositionGenerator, [])),
        set(fld(this, f_layerCoveringCellPositionsUtil), scall('JcLayerCoveringCellPositionsUtil', jm_getInstance, [])),
        set(fld(this, f_groupCommonFactory), scall('JcGroupCommonFactory', jm_getInstance, [])),
        set(fld(this, f_surroundingCellPositions), newarr([4], null)),
        set(fld(this, f_hashtable), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashtable, [])),
        set(fld(this, f_geographicMapDirectionUtil), scall('JcGeographicMapDirectionUtil', jm_getInstance, []))]).

    
jmethod('JcRaceTrackAdjacentDropCellPositionGenerator', i, jm_getFirstNonRoadAdjacentCellPosition, [l_column, l_row],
    [nop,
        local(l_nonRoadGeographicMapCellPosition, sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')),
        local(l_geographicMapCellPositionFactory, send(fld(this, f_raceTrackGeographicMap), jm_getGeographicMapCellPositionFactory, [])),
        set(idx(fld(this, f_surroundingCellPositions), 0), send(l_geographicMapCellPositionFactory, jm_getAt, [l_column, bin(i, sub, l_row, 1)])),
        set(idx(fld(this, f_surroundingCellPositions), 1), send(l_geographicMapCellPositionFactory, jm_getAt, [l_column, bin(i, add, l_row, 1)])),
        set(idx(fld(this, f_surroundingCellPositions), 2), send(l_geographicMapCellPositionFactory, jm_getAt, [bin(i, sub, l_column, 1), l_row])),
        set(idx(fld(this, f_surroundingCellPositions), 3), send(l_geographicMapCellPositionFactory, jm_getAt, [bin(i, add, l_column, 1), l_row])),
        local(l_baseRaceTrackGeographicMap, fld(this, f_raceTrackGeographicMap)),
        local(l_raceTrackGeographicMapCellTypeFactory, send(l_baseRaceTrackGeographicMap, jm_getGeographicMapCellTypeFactory, [])),
        local(l_geographicMapCellPosition, null),
        local(l_raceTrackGeographicMapCellType, null),
        for([local(l_index, alen(fld(this, f_surroundingCellPositions)))], cmp(ge, pre(l_index, i, -1), 0), [], [
            set(l_geographicMapCellPosition, idx(fld(this, f_surroundingCellPositions), l_index)),
            set(l_raceTrackGeographicMapCellType, send(fld(this, f_raceTrackGeographicMap), jm_getCellTypeAt, [l_geographicMapCellPosition])),
            if(not(send(l_raceTrackGeographicMapCellTypeFactory, jm_isPath, [l_raceTrackGeographicMapCellType])), [
                set(l_nonRoadGeographicMapCellPosition, l_geographicMapCellPosition),
                break], [])]),
        ret(l_nonRoadGeographicMapCellPosition)]).

    
jmethod('JcRaceTrackAdjacentDropCellPositionGenerator', i, jm_update, [l_allBinaryGameLayerManager, l_geographicMapInterface],
    [nop,
        if(any([and(ne(l_allBinaryGameLayerManager, null), not(inst(l_allBinaryGameLayerManager, 'JcAllBinaryGameLayerManager'))), and(ne(l_geographicMapInterface, null), not(inst(l_geographicMapInterface, 'JcBasicGeographicMap')))]), [ret(sup(this, 'JcRaceTrackDropCellPositionGenerator', jm_update, [l_allBinaryGameLayerManager, l_geographicMapInterface]))], []),
        do(send(fld(this, f_hashtable), jm_put, [sf('JcAllBinaryGameLayerManager', 'ID'), l_allBinaryGameLayerManager])),
        do(sup(this, 'JcRaceTrackDropCellPositionGenerator', jm_update, [l_allBinaryGameLayerManager, l_geographicMapInterface]))]).

    
jmethod('JcRaceTrackAdjacentDropCellPositionGenerator', i, jm_drop, [l_allBinaryLayerManager, l_index],
    [nop,
        if(any([and(ne(l_allBinaryLayerManager, null), not(inst(l_allBinaryLayerManager, 'JcAllBinaryLayerManager')))]), [ret(sup(this, 'JcRaceTrackDropCellPositionGenerator', jm_drop, [l_allBinaryLayerManager, l_index]))], []),
        local(l_geographicMapCellPosition, send(fld(this, f_list), jm_get, [l_index])),
        local(l_randomGeographicMapCellPosition, send(this, jm_getFirstNonRoadAdjacentCellPosition, [send(l_geographicMapCellPosition, jm_getColumn, []), send(l_geographicMapCellPosition, jm_getRow, [])])),
        if(eq(l_randomGeographicMapCellPosition, null), [
            ret], []),
        local(l_dropCellPositionHistory, scall('JcDropCellPositionHistory', jm_getInstance, [])),
        if(not(send(l_dropCellPositionHistory, jm_isCellPositionWithDrop, [l_geographicMapCellPosition])), [
            local(l_direction, send(fld(this, f_geographicMapDirectionUtil), jm_getDirectionFromCellPositionToAdjacentCellPosition, [l_randomGeographicMapCellPosition, l_geographicMapCellPosition])),
            local(l_objectCanBeNull, send(fld(this, f_hashtable), jm_get, [fld(fld(this, f_groupCommonFactory), f_ID)])),
            if(ne(l_objectCanBeNull, null), [], [
                do(send(fld(this, f_hashtable), jm_put, [fld(fld(this, f_groupCommonFactory), f_ID), fld(scall('JcBasicGroupFactory', jm_getInstance, []), f_NONE_ARRAY)]))]),
            do(send(fld(this, f_hashtable), jm_put, [fld(scall('JcDirectionFactory', jm_getInstance, []), f_NAME), l_direction])),
            local(l_point, send(l_randomGeographicMapCellPosition, jm_getPoint, [])),
            local(l_x, send(l_point, jm_getX, [])),
            local(l_y, send(l_point, jm_getY, [])),
            local(l_z, send(l_point, jm_getZ, [])),
            local(l_layerInterface, send(send(scall('JcRaceTrackAdjacentDropLayerFactory', jm_getInstance, []), jm_getRandomInstance, []), jm_getNextInstance, [fld(this, f_hashtable), l_x, l_y, l_z])),
            local(l_baseRaceTrackGeographicMap, fld(this, f_raceTrackGeographicMap)),
            local(l_list, send(fld(this, f_layerCoveringCellPositionsUtil), jm_getAll, [l_baseRaceTrackGeographicMap, l_randomGeographicMapCellPosition, l_layerInterface, new('JcBasicArrayListD', [])])),
            if(send(l_dropCellPositionHistory, jm_anyCellPositionWithDrop, [l_list]), [
                ret], []),
            local(l_geographicMapCellType, null),
            for([local(l_index2, send(l_list, jm_size, []))], cmp(ge, pre(l_index2, i, -1), 0), [], [
                set(l_geographicMapCellType, send(fld(this, f_raceTrackGeographicMap), jm_getCellTypeAt, [send(l_list, jm_get, [l_index2])])),
                if(send(fld(this, f_raceTrackGeographicMapCellTypeFactory), jm_isPath, [l_geographicMapCellType]), [
                    ret], [])]),
            do(send(l_dropCellPositionHistory, jm_addAll, [l_list, l_layerInterface])),
            do(send(l_allBinaryLayerManager, jm_append, [l_layerInterface]))], [])]).

