% Generated Code Do Not Modify

jclass('JcCustomMapGenerator', 'JcCustomMapGeneratorBase', [], [f_customMapArray = null, f_raceTrackGeographicMap = null, f_geographicMapCellTypeFactory = null, f_dropCellPositionHistory = null], [], 'org.allbinary.media.graphics.geography.map.racetrack', class).

jmethod('JcCustomMapGenerator', s, jclinit, [],
    [nop,
        do(scall('JcCustomMapGeneratorBase', jclinit, []))]).

    
jmethod('JcCustomMapGenerator', s, jnew, [l_raceTrackGeographicMap],
    [ret(alloc('JcCustomMapGenerator', jinit_JcCustomMapGenerator, [l_raceTrackGeographicMap], false))]).

jmethod('JcCustomMapGenerator', i, jinit_JcCustomMapGenerator, [l_raceTrackGeographicMap],
    [nop,
        do(nv(this, 'JcCustomMapGeneratorBase', jinit_JcCustomMapGeneratorBase, [])),
        set(fld(this, f_dropCellPositionHistory), scall('JcDropCellPositionHistory', jm_getInstance, [])),
        set(fld(this, f_raceTrackGeographicMap), l_raceTrackGeographicMap),
        set(fld(this, f_geographicMapCellTypeFactory), send(fld(this, f_raceTrackGeographicMap), jm_getGeographicMapCellTypeFactory, [])),
        local(l_mapArray, send(send(l_raceTrackGeographicMap, jm_getRaceTrackData, []), jm_getMapArray, [])),
        local(l_size2, alen(idx(l_mapArray, 0))),
        set(fld(this, f_customMapArray), newarr([alen(l_mapArray), l_size2], 0)),
        if(or(ne(alen(l_mapArray), alen(fld(this, f_customMapArray))), ne(alen(idx(l_mapArray, 0)), alen(idx(fld(this, f_customMapArray), 0)))), [
            throw(new('JcException', ["Array Incorrect"]))], [])]).

    
jmethod('JcCustomMapGenerator', i, jm_copyMapIntoCustomMap, [],
    [nop,
        local(l_mapArray, send(send(fld(this, f_raceTrackGeographicMap), jm_getRaceTrackData, []), jm_getMapArray, [])),
        local(l_startIndex2, bin(i, sub, alen(idx(l_mapArray, 0)), 1)),
        for([local(l_index, bin(i, sub, alen(l_mapArray), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            for([local(l_index2, l_startIndex2)], cmp(ge, l_index2, 0), [do(pre(l_index2, i, -1))], [
                set(idx(idx(fld(this, f_customMapArray), l_index), l_index2), send(this, jm_getCustomType, [l_index2, l_index, idx(idx(l_mapArray, l_index), l_index2)]))])])]).

    
jmethod('JcCustomMapGenerator', i, jm_getCustomType, [l_column, l_row, l_currentType],
    [nop,
        local(l_emptyType, send(fld(this, f_geographicMapCellTypeFactory), jm_getEmptyType, [])),
        local(l_geographicMapCellPositionFactory, send(fld(this, f_raceTrackGeographicMap), jm_getGeographicMapCellPositionFactory, [])),
        local(l_cellPosition, send(l_geographicMapCellPositionFactory, jm_getAt, [l_column, l_row])),
        if(send(fld(this, f_dropCellPositionHistory), jm_isCellPositionWithDrop, [l_cellPosition]), [
            local(l_layer, send(fld(this, f_dropCellPositionHistory), jm_getLayerInterface, [l_cellPosition])),
            if(eq(l_layer, sf('JcAllBinaryLayer', 'NULL_ALLBINARY_LAYER')), [
                ret(l_emptyType)], []),
            local(l_rtsLayer, l_layer),
            if(not(eq(send(l_rtsLayer, jm_getType, []), scall('JcWaypointLayer', jm_getStaticType, []))), [
                ret(l_emptyType)], [])], []),
        ret(l_currentType)]).

    
jmethod('JcCustomMapGenerator', i, jm_getCustomMapArray, [],
    [nop,
        ret(fld(this, f_customMapArray))]).

