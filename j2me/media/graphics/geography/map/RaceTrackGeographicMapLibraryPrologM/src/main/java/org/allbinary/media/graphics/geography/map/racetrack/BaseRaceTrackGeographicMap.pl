% Generated Code Do Not Modify

jclass('JcBaseRaceTrackGeographicMap', 'JcBasicGeographicMap', ['JcRaceTrackGeographicMapInterface'], [f_logUtil = null, f_raceTrackInfo = null, f_raceTrackData = null, f_miniGeographicMap = null], [], 'org.allbinary.media.graphics.geography.map.racetrack', class).

jmethod('JcBaseRaceTrackGeographicMap', s, jclinit, [],
    [nop,
        do(scall('JcBasicGeographicMap', jclinit, []))]).

    
jmethod('JcBaseRaceTrackGeographicMap', s, jnew, [l_raceTrackInfo, l_raceTrackData, l_tiledLayer, l_miniGeographicMap, l_geographicMapCellPositionFactoryInterface, l_geographicMapCellPositionBaseFactory, l_geographicMapCellTypeFactory],
    [ret(alloc('JcBaseRaceTrackGeographicMap', jinit_JcBaseRaceTrackGeographicMap, [l_raceTrackInfo, l_raceTrackData, l_tiledLayer, l_miniGeographicMap, l_geographicMapCellPositionFactoryInterface, l_geographicMapCellPositionBaseFactory, l_geographicMapCellTypeFactory], false))]).

jmethod('JcBaseRaceTrackGeographicMap', i, jinit_JcBaseRaceTrackGeographicMap, [l_raceTrackInfo, l_raceTrackData, l_tiledLayer, l_miniGeographicMap, l_geographicMapCellPositionFactoryInterface, l_geographicMapCellPositionBaseFactory, l_geographicMapCellTypeFactory],
    [nop,
        do(nv(this, 'JcBasicGeographicMap', jinit_JcBasicGeographicMap, [send(l_raceTrackInfo, jm_getId, []), send(l_raceTrackInfo, jm_getName, []), send(l_raceTrackData, jm_getCellTypeIdToGeographicMapCellTypeArray, []), l_tiledLayer, send(l_raceTrackInfo, jm_getForegroundBasicColor, []), send(l_raceTrackInfo, jm_getBackgroundBasicColor, []), l_geographicMapCellPositionFactoryInterface, l_geographicMapCellPositionBaseFactory, l_geographicMapCellTypeFactory])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_raceTrackInfo), l_raceTrackInfo),
        set(fld(this, f_raceTrackData), l_raceTrackData),
        set(fld(this, f_miniGeographicMap), l_miniGeographicMap),
        local(l_miniTiledLayer, send(fld(this, f_miniGeographicMap), jm_getAllBinaryTiledLayer, [])),
        if(ne(send(l_miniTiledLayer, jm_getColumns, []), send(send(this, jm_getGeographicMapCellPositionFactory, []), jm_getColumns, [])), [
            local(l_error, send(send(send(send(send(new('JcStringMaker', []), jm_append, ["RaceTrackMap has incorrect Mini Map columns: "]), jm_appendint, [send(l_miniTiledLayer, jm_getColumns, [])]), jm_append, [" != "]), jm_appendint, [send(send(this, jm_getGeographicMapCellPositionFactory, []), jm_getColumns, [])]), jm_toString, [])),
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_putF, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_CONSTRUCTOR)])),
            throw(new('JcException', [l_error]))], []),
        if(ne(send(l_miniTiledLayer, jm_getRows, []), send(send(this, jm_getGeographicMapCellPositionFactory, []), jm_getRows, [])), [
            local(l_error, "RaceTrackMap has incorrect Mini Map rows"),
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_putF, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_CONSTRUCTOR)])),
            throw(new('JcException', [l_error]))], [])]).

    
jmethod('JcBaseRaceTrackGeographicMap', i, jm_getRaceTrackInfo, [],
    [nop,
        ret(fld(this, f_raceTrackInfo))]).

    
jmethod('JcBaseRaceTrackGeographicMap', i, jm_setRaceTrackInfo, [l_aRaceTrackInfo],
    [nop,
        set(fld(this, f_raceTrackInfo), l_aRaceTrackInfo)]).

    
jmethod('JcBaseRaceTrackGeographicMap', i, jm_setMiniBasicGeographicMap, [l_miniBasicGeographicMap],
    [nop,
        set(fld(this, f_miniGeographicMap), l_miniBasicGeographicMap)]).

    
jmethod('JcBaseRaceTrackGeographicMap', i, jm_getMiniBasicGeographicMap, [],
    [nop,
        ret(fld(this, f_miniGeographicMap))]).

    
jmethod('JcBaseRaceTrackGeographicMap', i, jm_getRaceTrackData, [],
    [nop,
        ret(fld(this, f_raceTrackData))]).

    
jmethod('JcBaseRaceTrackGeographicMap', i, jm_setRaceTrackData, [l_raceTrackData],
    [nop,
        set(fld(this, f_raceTrackData), l_raceTrackData)]).

    
jmethod('JcBaseRaceTrackGeographicMap', i, jm_getId, [],
    [nop,
        ret(sup(this, 'JcBasicGeographicMap', jm_getId, []))]).

    
jmethod('JcBaseRaceTrackGeographicMap', i, jm_getName, [],
    [nop,
        ret(sup(this, 'JcBasicGeographicMap', jm_getName, []))]).

    
jmethod('JcBaseRaceTrackGeographicMap', i, jm_reset, [],
    [nop,
        do(sup(this, 'JcBasicGeographicMap', jm_reset, []))]).

    
jmethod('JcBaseRaceTrackGeographicMap', i, jm_getAllBinaryTiledLayer, [],
    [nop,
        ret(sup(this, 'JcBasicGeographicMap', jm_getAllBinaryTiledLayer, []))]).

    
jmethod('JcBaseRaceTrackGeographicMap', i, jm_getCellTypeFromMapCellTypeInt, [l_cellTypeId],
    [nop,
        ret(sup(this, 'JcBasicGeographicMap', jm_getCellTypeFromMapCellTypeInt, [l_cellTypeId]))]).

    
jmethod('JcBaseRaceTrackGeographicMap', i, jm_getCellTypeAt, [l_cellPosition],
    [nop,
        if(any([and(ne(l_cellPosition, null), not(inst(l_cellPosition, 'JcGeographicMapCellPosition')))]), [ret(sup(this, 'JcBasicGeographicMap', jm_getCellTypeAt, [l_cellPosition]))], []),
        ret(sup(this, 'JcBasicGeographicMap', jm_getCellTypeAt, [l_cellPosition]))]).

    
jmethod('JcBaseRaceTrackGeographicMap', i, jm_getForegroundBasicColor, [],
    [nop,
        ret(sup(this, 'JcBasicGeographicMap', jm_getForegroundBasicColor, []))]).

    
jmethod('JcBaseRaceTrackGeographicMap', i, jm_getBackgroundBasicColor, [],
    [nop,
        ret(sup(this, 'JcBasicGeographicMap', jm_getBackgroundBasicColor, []))]).

