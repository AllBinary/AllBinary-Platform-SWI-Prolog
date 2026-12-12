% Generated Code Do Not Modify

jclass('JcGeographicMapCellPositionTracking', 'JObject', [], [f_currentGeographicMapCellPosition = null, f_previousGeographicMapCellPosition = null, f_newGeographicMapCellPosition = null, f_currentCellType = null], [], 'org.allbinary.media.graphics.geography.map', class).

jmethod('JcGeographicMapCellPositionTracking', s, jclinit, [],
    [nop]).

    
jmethod('JcGeographicMapCellPositionTracking', s, jnew, [],
    [ret(alloc('JcGeographicMapCellPositionTracking', jinit_JcGeographicMapCellPositionTracking, [], false))]).

jmethod('JcGeographicMapCellPositionTracking', i, jinit_JcGeographicMapCellPositionTracking, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_currentGeographicMapCellPosition), sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')),
        set(fld(this, f_previousGeographicMapCellPosition), sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')),
        set(fld(this, f_newGeographicMapCellPosition), sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')),
        set(fld(this, f_currentCellType), sf('JcGeographicMapCellType', 'NULL_GEOGRAPHIC_MAP_CELL_TYPE'))]).

    
jmethod('JcGeographicMapCellPositionTracking', i, jm_getCurrentOverCellType, [l_geographicMap],
    [nop,
        local(l_geographicMapCellPosition, fld(this, f_currentGeographicMapCellPosition)),
        if(ne(l_geographicMapCellPosition, fld(this, f_previousGeographicMapCellPosition)), [
            set(fld(this, f_currentCellType), send(l_geographicMap, jm_getCellTypeAt, [l_geographicMapCellPosition]))], []),
        ret(fld(this, f_currentCellType))]).

    
jmethod('JcGeographicMapCellPositionTracking', i, jm_updateStart, [l_gameCanvasInterface, l_layer],
    [nop,
        if(ne(l_gameCanvasInterface, sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')), [
            local(l_geographicMapCompositeInterface, send(l_gameCanvasInterface, jm_getLayerManager, [])),
            local(l_geographicMapInterface, idx(send(l_geographicMapCompositeInterface, jm_getGeographicMapInterface, []), 0)),
            set(fld(this, f_newGeographicMapCellPosition), send(l_geographicMapInterface, jm_getCellPositionAtXY, [bin(i, add, send(l_layer, jm_getXP, []), send(l_layer, jm_getHalfWidth, [])), bin(i, add, send(l_layer, jm_getYP, []), send(l_layer, jm_getHalfHeight, []))])),
            if(ne(fld(this, f_newGeographicMapCellPosition), fld(this, f_currentGeographicMapCellPosition)), [
                set(fld(this, f_currentGeographicMapCellPosition), fld(this, f_newGeographicMapCellPosition)),
                ret(true)], [])], []),
        ret(false)]).

    
jmethod('JcGeographicMapCellPositionTracking', i, jm_updateEnd, [],
    [nop,
        if(ne(fld(this, f_currentGeographicMapCellPosition), fld(this, f_previousGeographicMapCellPosition)), [
            set(fld(this, f_previousGeographicMapCellPosition), fld(this, f_currentGeographicMapCellPosition)),
            ret(true)], []),
        ret(false)]).

    
jmethod('JcGeographicMapCellPositionTracking', i, jm_getPreviousGeographicMapCellPosition, [],
    [nop,
        ret(fld(this, f_previousGeographicMapCellPosition))]).

    
jmethod('JcGeographicMapCellPositionTracking', i, jm_getCurrentGeographicMapCellPosition, [],
    [nop,
        ret(fld(this, f_currentGeographicMapCellPosition))]).

