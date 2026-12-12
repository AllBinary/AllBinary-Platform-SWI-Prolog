% Generated Code Do Not Modify

jclass('JcRaceTrackDropCellPositionGenerator', 'JcBaseDropCellPositionGenerator', [], [f_list = null, f_timeDelayHelper = null, f_STRAIGHTAWAY = 0, f_raceTrackGeographicMap = null, f_raceTrackGeographicMapCellTypeFactory = null, f_basicArrayListUtil = null], [], 'org.allbinary.media.graphics.geography.map.racetrack.drop', class).

jmethod('JcRaceTrackDropCellPositionGenerator', s, jclinit, [],
    [nop,
        do(scall('JcBaseDropCellPositionGenerator', jclinit, []))]).

    
jmethod('JcRaceTrackDropCellPositionGenerator', s, jnew, [],
    [ret(alloc('JcRaceTrackDropCellPositionGenerator', jinit_JcRaceTrackDropCellPositionGenerator, [], false))]).

jmethod('JcRaceTrackDropCellPositionGenerator', i, jinit_JcRaceTrackDropCellPositionGenerator, [],
    [nop,
        do(nv(this, 'JcBaseDropCellPositionGenerator', jinit_JcBaseDropCellPositionGenerator, [])),
        set(fld(this, f_list), new('JcBasicArrayListD', [])),
        set(fld(this, f_STRAIGHTAWAY), 4),
        set(fld(this, f_raceTrackGeographicMap), sf('JcNullRaceTrackGeographicMap', 'NULL_RACE_TRACK_GEOGRAPHIC_MAP')),
        set(fld(this, f_raceTrackGeographicMapCellTypeFactory), scall('JcGeographicMapCellTypeFactory', jm_getInstance, [])),
        set(fld(this, f_basicArrayListUtil), scall('JcBasicArrayListUtil', jm_getInstance, [])),
        set(fld(this, f_timeDelayHelper), new('JcTimeDelayHelper', [10000]))]).

    
jmethod('JcRaceTrackDropCellPositionGenerator', i, jm_init, [],
    [nop,
        do(send(fld(this, f_list), jm_clear, []))]).

    
jmethod('JcRaceTrackDropCellPositionGenerator', i, jm_isDropAllowedAt, [l_geographicMapCellPosition],
    [nop,
        if(any([and(ne(l_geographicMapCellPosition, null), not(inst(l_geographicMapCellPosition, 'JcGeographicMapCellPosition')))]), [ret(sup(this, 'JcBaseDropCellPositionGenerator', jm_isDropAllowedAt, [l_geographicMapCellPosition]))], []),
        local(l_raceTrackGeographicMapCellType, send(fld(this, f_raceTrackGeographicMap), jm_getCellTypeAt, [l_geographicMapCellPosition])),
        local(l_raceTrackGeographicMapCellTypeFactory, fld(this, f_raceTrackGeographicMapCellTypeFactory)),
        if(or(eq(l_raceTrackGeographicMapCellType, fld(l_raceTrackGeographicMapCellTypeFactory, f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE)), eq(l_raceTrackGeographicMapCellType, fld(l_raceTrackGeographicMapCellTypeFactory, f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE))), [
            ret(true)], []),
        ret(false)]).

    
jmethod('JcRaceTrackDropCellPositionGenerator', i, jm_update, [l_allBinaryGameLayerManager, l_geographicMapInterface],
    [nop,
        if(any([and(ne(l_allBinaryGameLayerManager, null), not(inst(l_allBinaryGameLayerManager, 'JcAllBinaryGameLayerManager'))), and(ne(l_geographicMapInterface, null), not(inst(l_geographicMapInterface, 'JcBasicGeographicMap')))]), [ret(sup(this, 'JcBaseDropCellPositionGenerator', jm_update, [l_allBinaryGameLayerManager, l_geographicMapInterface]))], []),
        do(send(this, jm_init, [])),
        local(l_baseRaceTrackGeographicMap, l_geographicMapInterface),
        set(fld(this, f_raceTrackGeographicMap), l_baseRaceTrackGeographicMap),
        set(fld(this, f_raceTrackGeographicMapCellTypeFactory), send(l_baseRaceTrackGeographicMap, jm_getGeographicMapCellTypeFactory, [])),
        local(l_roadGeographicMapCellHistory, scall('JcRaceTrackRoadsGeographicMapCellHistoryFactory', jm_getInstance, [])),
        local(l_trackedList, send(l_roadGeographicMapCellHistory, jm_getTracked, [])),
        local(l_geographicMapCellPosition, null),
        local(l_lastIndex, bin(i, sub, send(l_trackedList, jm_size, []), 1)),
        local(l_total, 0),
        local(l_ahead, 0),
        for([local(l_index, l_lastIndex)], cmp(gt, l_index, 0), [do(pre(l_index, i, -1))], [
            set(l_geographicMapCellPosition, send(l_trackedList, jm_get, [l_index])),
            set(l_total, 0),
            set(l_ahead, l_index),
            while(send(this, jm_isDropAllowedAt, [send(l_trackedList, jm_get, [l_ahead])]), [
                do(pre(l_total, i, 1)),
                if(cmp(gt, l_total, fld(this, f_STRAIGHTAWAY)), [
                    do(send(fld(this, f_list), jm_add, [l_geographicMapCellPosition])),
                    break], []),
                do(pre(l_ahead, i, 1)),
                if(cmp(gt, l_ahead, l_lastIndex), [
                    break], [])])]),
        local(l_size, send(fld(this, f_list), jm_size, [])),
        for([local(l_index, bin(i, sub, l_size, 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            do(send(this, jm_drop, [l_allBinaryGameLayerManager, l_index]))])]).

    
jmethod('JcRaceTrackDropCellPositionGenerator', i, jm_processTick, [l_allBinaryLayerManager],
    [nop,
        if(any([and(ne(l_allBinaryLayerManager, null), not(inst(l_allBinaryLayerManager, 'JcAllBinaryLayerManager')))]), [ret(sup(this, 'JcBaseDropCellPositionGenerator', jm_processTick, [l_allBinaryLayerManager]))], []),
        if(send(fld(this, f_timeDelayHelper), jm_isTime, [fld(scall('JcGameTickTimeDelayHelperFactory', jm_getInstance, []), f_startTime)]), [
            local(l_index, send(fld(this, f_basicArrayListUtil), jm_getRandomIndex, [fld(this, f_list)])),
            do(send(this, jm_drop, [l_allBinaryLayerManager, l_index]))], [])]).

    
jmethod('JcRaceTrackDropCellPositionGenerator', i, jm_drop, [l_allBinaryLayerManager, l_index],
    [nop,
        throw(new('JcException', [fld(scall('JcCommonStrings', jm_getInstance, []), f_NOT_IMPLEMENTED)]))]).

