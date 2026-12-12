% Generated Code Do Not Modify

jclass('JcRaceTrackData', 'JObject', [], [f_tileSetImage = null, f_miniTileSetImage = null, f_cellWidth = 0, f_cellHeight = 0, f_miniCellWidth = 0, f_miniCellHeight = 0, f_mapArray = null, f_cellTypeIdToGeographicMapCellTypeArray = null, f_NO_OVER_PASSES_ARRAY = null, f_overPassGeographicMapCellPositionArray = null, f_id = null], [], 'org.allbinary.media.graphics.geography.map.racetrack', class).

jmethod('JcRaceTrackData', s, jclinit, [],
    [nop]).

    
jmethod('JcRaceTrackData', s, jnew, [l_id, l_cellWidth, l_cellHeight, l_miniCellWidth, l_miniCellHeight, l_cellTypeIdToGeographicMapCellTypeArray, l_mapArray],
    [ret(alloc('JcRaceTrackData', jinit_JcRaceTrackData, [l_id, l_cellWidth, l_cellHeight, l_miniCellWidth, l_miniCellHeight, l_cellTypeIdToGeographicMapCellTypeArray, l_mapArray], false))]).

jmethod('JcRaceTrackData', i, jinit_JcRaceTrackData, [l_id, l_cellWidth, l_cellHeight, l_miniCellWidth, l_miniCellHeight, l_cellTypeIdToGeographicMapCellTypeArray, l_mapArray],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_tileSetImage), sf('JcNullImage', 'NULL_IMAGE')),
        set(fld(this, f_miniTileSetImage), sf('JcNullImage', 'NULL_IMAGE')),
        set(fld(this, f_cellWidth), 0),
        set(fld(this, f_cellHeight), 0),
        set(fld(this, f_miniCellWidth), 0),
        set(fld(this, f_miniCellHeight), 0),
        set(fld(this, f_mapArray), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_INT_ARRAY_ARRAY)),
        set(fld(this, f_cellTypeIdToGeographicMapCellTypeArray), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_INT_ARRAY)),
        set(fld(this, f_NO_OVER_PASSES_ARRAY), newarr([0], null)),
        set(fld(this, f_overPassGeographicMapCellPositionArray), fld(this, f_NO_OVER_PASSES_ARRAY)),
        set(fld(this, f_id), l_id),
        set(fld(this, f_cellWidth), l_cellWidth),
        set(fld(this, f_cellHeight), l_cellHeight),
        set(fld(this, f_miniCellWidth), l_miniCellWidth),
        set(fld(this, f_miniCellHeight), l_miniCellHeight),
        set(fld(this, f_mapArray), l_mapArray),
        set(fld(this, f_cellTypeIdToGeographicMapCellTypeArray), l_cellTypeIdToGeographicMapCellTypeArray)]).

    
jmethod('JcRaceTrackData', i, jm_setMapArray, [l_mapArray],
    [nop,
        set(fld(this, f_mapArray), l_mapArray)]).

    
jmethod('JcRaceTrackData', i, jm_getMapArray, [],
    [nop,
        ret(fld(this, f_mapArray))]).

    
jmethod('JcRaceTrackData', i, jm_setCellTypeIdToGeographicMapCellTypeArray, [l_cellTypeIdToGeographicMapCellTypeArray],
    [nop,
        set(fld(this, f_cellTypeIdToGeographicMapCellTypeArray), l_cellTypeIdToGeographicMapCellTypeArray)]).

    
jmethod('JcRaceTrackData', i, jm_getCellTypeIdToGeographicMapCellTypeArray, [],
    [nop,
        ret(fld(this, f_cellTypeIdToGeographicMapCellTypeArray))]).

    
jmethod('JcRaceTrackData', i, jm_setCellWidth, [l_cellWidth],
    [nop,
        set(fld(this, f_cellWidth), l_cellWidth)]).

    
jmethod('JcRaceTrackData', i, jm_getCellWidth, [],
    [nop,
        ret(fld(this, f_cellWidth))]).

    
jmethod('JcRaceTrackData', i, jm_setCellHeight, [l_cellHeight],
    [nop,
        set(fld(this, f_cellHeight), l_cellHeight)]).

    
jmethod('JcRaceTrackData', i, jm_getCellHeight, [],
    [nop,
        ret(fld(this, f_cellHeight))]).

    
jmethod('JcRaceTrackData', i, jm_getOverPassGeographicMapCellPositionArray, [],
    [nop,
        ret(fld(this, f_overPassGeographicMapCellPositionArray))]).

    
jmethod('JcRaceTrackData', i, jm_setOverPassGeographicMapCellPositionArray, [l_overPassGeographicMapCellPositionArray],
    [nop,
        set(fld(this, f_overPassGeographicMapCellPositionArray), l_overPassGeographicMapCellPositionArray)]).

    
jmethod('JcRaceTrackData', i, jm_getTileSetImage, [],
    [nop,
        ret(fld(this, f_tileSetImage))]).

    
jmethod('JcRaceTrackData', i, jm_setTileSetImage, [l_tileSetImage],
    [nop,
        set(fld(this, f_tileSetImage), l_tileSetImage)]).

    
jmethod('JcRaceTrackData', i, jm_getMiniTileSetImage, [],
    [nop,
        ret(fld(this, f_miniTileSetImage))]).

    
jmethod('JcRaceTrackData', i, jm_setMiniTileSetImage, [l_miniTileSetImage],
    [nop,
        set(fld(this, f_miniTileSetImage), l_miniTileSetImage)]).

    
jmethod('JcRaceTrackData', i, jm_getMiniCellWidth, [],
    [nop,
        ret(fld(this, f_miniCellWidth))]).

    
jmethod('JcRaceTrackData', i, jm_setMiniCellWidth, [l_miniCellWidth],
    [nop,
        set(fld(this, f_miniCellWidth), l_miniCellWidth)]).

    
jmethod('JcRaceTrackData', i, jm_getMiniCellHeight, [],
    [nop,
        ret(fld(this, f_miniCellHeight))]).

    
jmethod('JcRaceTrackData', i, jm_setMiniCellHeight, [l_miniCellHeight],
    [nop,
        set(fld(this, f_miniCellHeight), l_miniCellHeight)]).

    
jmethod('JcRaceTrackData', i, jm_setId, [l_id],
    [nop,
        set(fld(this, f_id), l_id)]).

    
jmethod('JcRaceTrackData', i, jm_getId, [],
    [nop,
        ret(fld(this, f_id))]).

