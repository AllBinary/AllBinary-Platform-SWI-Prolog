% Generated Code Do Not Modify

jclass('JcGeographicMapCellPathHistoryInfo', 'JObject', [], [f_previousGeographicMapCellPosition = null, f_previousOnPathGeographicMapCellPosition = null, f_nextUnvisitedOnPathGeographicMapCellPosition = null, f_nextOnPathGeographicMapCellPosition = null, f_nextChosenOnPathGeographicMapCellPosition = null], [], 'org.allbinary.media.graphics.geography.pathfinding', class).

jmethod('JcGeographicMapCellPathHistoryInfo', s, jclinit, [],
    [nop]).

jmethod('JcGeographicMapCellPathHistoryInfo', s, jnew, [],
    [ret(alloc('JcGeographicMapCellPathHistoryInfo', jinit_JcGeographicMapCellPathHistoryInfo, [], false))]).

jmethod('JcGeographicMapCellPathHistoryInfo', i, jinit_JcGeographicMapCellPathHistoryInfo, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_previousGeographicMapCellPosition), sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')),
        set(fld(this, f_previousOnPathGeographicMapCellPosition), sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')),
        set(fld(this, f_nextUnvisitedOnPathGeographicMapCellPosition), sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')),
        set(fld(this, f_nextOnPathGeographicMapCellPosition), sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')),
        set(fld(this, f_nextChosenOnPathGeographicMapCellPosition), sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))]).

    
jmethod('JcGeographicMapCellPathHistoryInfo', i, jm_getPreviousGeographicMapCellPosition, [],
    [nop,
        ret(fld(this, f_previousGeographicMapCellPosition))]).

    
jmethod('JcGeographicMapCellPathHistoryInfo', i, jm_setPreviousGeographicMapCellPosition, [l_previousGeographicMapCellPosition],
    [nop,
        set(fld(this, f_previousGeographicMapCellPosition), l_previousGeographicMapCellPosition)]).

    
jmethod('JcGeographicMapCellPathHistoryInfo', i, jm_getPreviousOnPathGeographicMapCellPosition, [],
    [nop,
        ret(fld(this, f_previousOnPathGeographicMapCellPosition))]).

    
jmethod('JcGeographicMapCellPathHistoryInfo', i, jm_setPreviousOnPathGeographicMapCellPosition, [l_previousOnPathGeographicMapCellPosition],
    [nop,
        set(fld(this, f_previousOnPathGeographicMapCellPosition), l_previousOnPathGeographicMapCellPosition)]).

    
jmethod('JcGeographicMapCellPathHistoryInfo', i, jm_getNextUnvisitedOnPathGeographicMapCellPosition, [],
    [nop,
        ret(fld(this, f_nextUnvisitedOnPathGeographicMapCellPosition))]).

    
jmethod('JcGeographicMapCellPathHistoryInfo', i, jm_setNextUnvisitedOnPathGeographicMapCellPosition, [l_nextUnvisitedOnPathGeographicMapCellPosition],
    [nop,
        set(fld(this, f_nextUnvisitedOnPathGeographicMapCellPosition), l_nextUnvisitedOnPathGeographicMapCellPosition)]).

    
jmethod('JcGeographicMapCellPathHistoryInfo', i, jm_getNextOnPathGeographicMapCellPosition, [],
    [nop,
        ret(fld(this, f_nextOnPathGeographicMapCellPosition))]).

    
jmethod('JcGeographicMapCellPathHistoryInfo', i, jm_setNextOnPathGeographicMapCellPosition, [l_nextOnPathGeographicMapCellPosition],
    [nop,
        set(fld(this, f_nextOnPathGeographicMapCellPosition), l_nextOnPathGeographicMapCellPosition)]).

    
jmethod('JcGeographicMapCellPathHistoryInfo', i, jm_getNextChosenOnPathGeographicMapCellPosition, [],
    [nop,
        ret(fld(this, f_nextChosenOnPathGeographicMapCellPosition))]).

    
jmethod('JcGeographicMapCellPathHistoryInfo', i, jm_setNextChosenOnPathGeographicMapCellPosition, [l_nextChosenOnPathGeographicMapCellPosition],
    [nop,
        set(fld(this, f_nextChosenOnPathGeographicMapCellPosition), l_nextChosenOnPathGeographicMapCellPosition)]).

