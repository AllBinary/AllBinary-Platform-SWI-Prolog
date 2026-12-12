% Generated Code Do Not Modify

jclass('JcBasePathFindingInfoFactory', 'JObject', [], [f_logUtil = null], [], 'org.allbinary.media.graphics.geography.map.racetrack', class).

jclass('JcBasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor', 'JObject', ['JcGeographicMapCellPositionFactoryInitVisitorInterface'], [f_startLineId = 0, f_finishLineId = 0, f_pathFindingInfoFactory = null, f_geographicMapInterface = null, f_pathFindingInfo = null, f_mapArray = null], [], 'org.allbinary.media.graphics.geography.map.racetrack', class).

jmethod('JcBasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor', s, jclinit, [],
    [nop]).

            
jmethod('JcBasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor', s, jnew, [l_pathFindingInfoFactory, l_geographicMapInterface, l_pathFindingInfo, l_mapArray],
    [ret(alloc('JcBasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor', jinit_JcBasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor, [l_pathFindingInfoFactory, l_geographicMapInterface, l_pathFindingInfo, l_mapArray], true))]).

jmethod('JcBasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor', i, jinit_JcBasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor, [l_pathFindingInfoFactory, l_geographicMapInterface, l_pathFindingInfo, l_mapArray],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
                set(fld(this, f_pathFindingInfoFactory), l_pathFindingInfoFactory),
                set(fld(this, f_geographicMapInterface), l_geographicMapInterface),
                set(fld(this, f_pathFindingInfo), l_pathFindingInfo),
                set(fld(this, f_mapArray), l_mapArray),
                local(l_raceTrackGeographicMapCellTypeFactory, send(l_geographicMapInterface, jm_getGeographicMapCellTypeFactory, [])),
                set(fld(this, f_startLineId), send(l_raceTrackGeographicMapCellTypeFactory, jm_getStartType, [])),
                set(fld(this, f_finishLineId), send(l_raceTrackGeographicMapCellTypeFactory, jm_getEndType, []))]).

            
jmethod('JcBasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor', i, jm_visit, [l_tiledLayer, l_cellPosition],
    [nop,
                local(l_row, send(l_cellPosition, jm_getRow, [])),
                local(l_column, send(l_cellPosition, jm_getColumn, [])),
                try([
                    local(l_cellTypeId, idx(idx(fld(this, f_mapArray), l_row), l_column)),
                    local(l_geographicCellType, send(fld(this, f_geographicMapInterface), jm_getCellTypeFromMapCellTypeInt, [l_cellTypeId])),
                    if(eq(l_geographicCellType, fld(this, f_startLineId)), [
                        do(send(fld(this, f_pathFindingInfoFactory), jm_addStartPathFindingNode, [fld(this, f_pathFindingInfo), l_cellPosition]))], []),
                    if(eq(l_geographicCellType, fld(this, f_finishLineId)), [
                        if(eq(l_geographicCellType, fld(this, f_startLineId)), [
                            do(send(fld(this, f_pathFindingInfoFactory), jm_addEndPathFindingNode, [fld(this, f_pathFindingInfo), send(send(fld(this, f_geographicMapInterface), jm_getGeographicMapCellPositionFactoryInterface, []), jm_getInstance, [fld(this, f_geographicMapInterface), send(l_cellPosition, jm_getColumn, []), send(l_cellPosition, jm_getRow, []), send(l_tiledLayer, jm_getColumns, []), send(l_tiledLayer, jm_getRows, []), send(l_tiledLayer, jm_getCellWidth, []), send(l_tiledLayer, jm_getCellHeight, [])])]))], [
                            do(send(fld(this, f_pathFindingInfoFactory), jm_addEndPathFindingNode, [fld(this, f_pathFindingInfo), l_cellPosition]))])], []),
                    local(l_raceTrackGeographicMapCellTypeFactory, send(fld(this, f_geographicMapInterface), jm_getGeographicMapCellTypeFactory, [])),
                    local(l_geographicMapCellTypeFactory, scall('JcGeographicMapCellTypeFactory', jm_getInstance, [])),
                    if(send(l_raceTrackGeographicMapCellTypeFactory, jm_isPath, [send(l_geographicMapCellTypeFactory, jm_get, [l_geographicCellType])]), [
                        do(send(scall('JcRaceTrackRoadsGeographicMapCellHistoryFactory', jm_getInstance, []), jm_track, [l_cellPosition]))], [])], [c(['JcException'], l_e, [
                    local(l_commonSeps, scall('JcCommonSeps', jm_getInstance, [])),
                    do(send(fld(fld(this, f_pathFindingInfoFactory), f_logUtil), jm_put, [send(send(send(send(send(send(send(send(send(send(send(send(new('JcStringMaker', []), jm_append, [fld(l_commonSeps, f_BRACKET_OPEN)]), jm_appendint, [l_row]), jm_append, [fld(l_commonSeps, f_BRACKET_CLOSE)]), jm_append, [fld(l_commonSeps, f_BRACKET_OPEN)]), jm_appendint, [l_column]), jm_append, ["] in ["]), jm_appendint, [alen(fld(this, f_mapArray))]), jm_append, [fld(l_commonSeps, f_BRACKET_CLOSE)]), jm_append, [fld(l_commonSeps, f_BRACKET_OPEN)]), jm_appendint, [alen(idx(fld(this, f_mapArray), 0))]), jm_append, [fld(l_commonSeps, f_BRACKET_CLOSE)]), jm_toString, []), this, "visit", l_e])),
                    throw(l_e)])], none)]).

jmethod('JcBasePathFindingInfoFactory', s, jclinit, [],
    [nop]).

jmethod('JcBasePathFindingInfoFactory', s, jnew, [],
    [ret(alloc('JcBasePathFindingInfoFactory', jinit_JcBasePathFindingInfoFactory, [], false))]).

jmethod('JcBasePathFindingInfoFactory', i, jinit_JcBasePathFindingInfoFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcBasePathFindingInfoFactory', i, jm_init, [l_geographicMapInterface, l_pathFindingInfo, l_mapArray],
    [nop,
        nop,
        do(send(send(l_geographicMapInterface, jm_getGeographicMapCellPositionFactory, []), jm_visit, [newouter(this, 'JcBasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor', [this, l_geographicMapInterface, l_pathFindingInfo, l_mapArray])]))]).

    
jmethod('JcBasePathFindingInfoFactory', i, jm_addStartPathFindingNode, [l_pathFindingInfo, l_startGeographicMapCellPosition],
    [nop,
        do(send(l_pathFindingInfo, jm_addStartPathFindingNode, [new('JcPathFindingNode', [fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT), l_startGeographicMapCellPosition])]))]).

    
jmethod('JcBasePathFindingInfoFactory', i, jm_addEndPathFindingNode, [l_pathFindingInfo, l_endGeographicMapCellPosition],
    [nop,
        do(send(l_pathFindingInfo, jm_addEndPathFindingNode, [new('JcPathFindingNode', [fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT), l_endGeographicMapCellPosition])]))]).

    
jmethod('JcBasePathFindingInfoFactory', i, jm_getInstancePathFindingInfo, [l_geographicMapInterface, l_graphArray],
    [nop,
        throw(new('JcRuntimeException', []))]).

