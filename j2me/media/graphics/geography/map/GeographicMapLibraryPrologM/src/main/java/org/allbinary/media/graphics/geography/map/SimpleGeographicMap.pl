% Generated Code Do Not Modify

jclass('JcSimpleGeographicMap', 'JObject', [], [f_commonStrings = null, f_id = null, f_name = null, f_cellTypeIdToGeographicMapCellType = null, f_tiledLayer = null, f_foregroundBasicColor = null, f_backgroundBasicColor = null, f_geographicMapCellTypeFactory = null], [], 'org.allbinary.media.graphics.geography.map', class).

jmethod('JcSimpleGeographicMap', s, jclinit, [],
    [nop]).

    
jmethod('JcSimpleGeographicMap', s, jnew, [l_id, l_name, l_cellTypeIdToGeographicMapCellType, l_tiledLayer, l_foregroundBasicColor, l_backgroundBasicColor],
    [ret(alloc('JcSimpleGeographicMap', jinit_JcSimpleGeographicMap, [l_id, l_name, l_cellTypeIdToGeographicMapCellType, l_tiledLayer, l_foregroundBasicColor, l_backgroundBasicColor], false))]).

jmethod('JcSimpleGeographicMap', i, jinit_JcSimpleGeographicMap, [l_id, l_name, l_cellTypeIdToGeographicMapCellType, l_tiledLayer, l_foregroundBasicColor, l_backgroundBasicColor],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_foregroundBasicColor), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_NULL_COLOR)),
        set(fld(this, f_backgroundBasicColor), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_NULL_COLOR)),
        set(fld(this, f_geographicMapCellTypeFactory), scall('JcGeographicMapCellTypeFactory', jm_getInstance, [])),
        set(fld(this, f_id), l_id),
        set(fld(this, f_name), l_name),
        set(fld(this, f_cellTypeIdToGeographicMapCellType), l_cellTypeIdToGeographicMapCellType),
        set(fld(this, f_tiledLayer), l_tiledLayer),
        do(send(this, jm_setBackgroundBasicColor, [l_backgroundBasicColor])),
        do(send(this, jm_setForegroundBasicColor, [l_foregroundBasicColor]))]).

    
jmethod('JcSimpleGeographicMap', i, jm_getId, [],
    [nop,
        ret(fld(this, f_id))]).

    
jmethod('JcSimpleGeographicMap', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcSimpleGeographicMap', i, jm_reset, [],
    [nop]).

    
jmethod('JcSimpleGeographicMap', i, jm_getAllBinaryTiledLayer, [],
    [nop,
        ret(fld(this, f_tiledLayer))]).

    
jmethod('JcSimpleGeographicMap', i, jm_getCellTypeAt, [l_cellPosition],
    [nop,
        local(l_i_column, send(l_cellPosition, jm_getColumn, [])),
        local(l_i_row, send(l_cellPosition, jm_getRow, [])),
        local(l_cellTypeId, send(fld(this, f_tiledLayer), jm_getCell, [l_i_column, l_i_row])),
        if(cmp(lt, l_cellTypeId, 0), [
            set(l_cellTypeId, send(fld(this, f_tiledLayer), jm_getAnimatedTile, [l_cellTypeId]))], []),
        ret(send(fld(this, f_geographicMapCellTypeFactory), jm_get, [idx(fld(this, f_cellTypeIdToGeographicMapCellType), l_cellTypeId)]))]).

    
jmethod('JcSimpleGeographicMap', i, jm_getCellTypeFromMapCellTypeInt, [l_cellTypeId],
    [nop,
        ret(idx(fld(this, f_cellTypeIdToGeographicMapCellType), l_cellTypeId))]).

    
jmethod('JcSimpleGeographicMap', i, jm_getForegroundBasicColor, [],
    [nop,
        ret(fld(this, f_foregroundBasicColor))]).

    
jmethod('JcSimpleGeographicMap', i, jm_setForegroundBasicColor, [l_foregroundBasicColor],
    [nop,
        set(fld(this, f_foregroundBasicColor), l_foregroundBasicColor)]).

    
jmethod('JcSimpleGeographicMap', i, jm_getBackgroundBasicColor, [],
    [nop,
        ret(fld(this, f_backgroundBasicColor))]).

    
jmethod('JcSimpleGeographicMap', i, jm_setBackgroundBasicColor, [l_backgroundBasicColor],
    [nop,
        set(fld(this, f_backgroundBasicColor), l_backgroundBasicColor)]).

