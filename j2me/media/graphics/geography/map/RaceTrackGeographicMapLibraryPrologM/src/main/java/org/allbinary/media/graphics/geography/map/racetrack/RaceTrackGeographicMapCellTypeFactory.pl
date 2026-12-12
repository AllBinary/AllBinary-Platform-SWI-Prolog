% Generated Code Do Not Modify

jclass('JcRaceTrackGeographicMapCellTypeFactory', 'JcGeographicMapCellTypeFactory', [], [f_EMPTY_CELL_TYPE = null, f_EASY_CELL_TYPE = null, f_BOTTOM_LEFT_TURN_ROAD_CELL_TYPE = null, f_BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE = null, f_TOP_LEFT_TURN_ROAD_CELL_TYPE = null, f_TOP_RIGHT_TURN_ROAD_CELL_TYPE = null, f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE = null, f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE = null, f_START_LINE_ROAD_CELL_TYPE = null, f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE = null, f_FINISH_LINE_ROAD_CELL_TYPE = null], ['instanceC' = null], 'org.allbinary.media.graphics.geography.map.racetrack', class).

jmethod('JcRaceTrackGeographicMapCellTypeFactory', s, jclinit, [],
    [nop,
        do(scall('JcGeographicMapCellTypeFactory', jclinit, [])),
        set(sf('JcRaceTrackGeographicMapCellTypeFactory', 'instanceC'), new('JcRaceTrackGeographicMapCellTypeFactory', []))]).

    
jmethod('JcRaceTrackGeographicMapCellTypeFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcRaceTrackGeographicMapCellTypeFactory', 'instanceC'))]).

    
jmethod('JcRaceTrackGeographicMapCellTypeFactory', s, jnew, [],
    [ret(alloc('JcRaceTrackGeographicMapCellTypeFactory', jinit_JcRaceTrackGeographicMapCellTypeFactory, [], false))]).

jmethod('JcRaceTrackGeographicMapCellTypeFactory', i, jinit_JcRaceTrackGeographicMapCellTypeFactory, [],
    [nop,
        do(nv(this, 'JcGeographicMapCellTypeFactory', jinit_JcGeographicMapCellTypeFactory, [])),
        set(fld(this, f_EMPTY_CELL_TYPE), new('JcGeographicMapCellType', [0, neg(i, 1)])),
        set(fld(this, f_EASY_CELL_TYPE), fld(this, f_EMPTY_CELL_TYPE)),
        set(fld(this, f_FINISH_LINE_ROAD_CELL_TYPE), sf('JcGeographicMapCellType', 'NULL_GEOGRAPHIC_MAP_CELL_TYPE')),
        local(l_raceTrackGeographicMapCellTypes, scall('JcRaceTrackGeographicMapCellTypes', jm_getInstance, [])),
        set(fld(this, f_BOTTOM_LEFT_TURN_ROAD_CELL_TYPE), fld(l_raceTrackGeographicMapCellTypes, f_BOTTOM_LEFT_TURN_ROAD_CELL_TYPE)),
        set(fld(this, f_BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE), fld(l_raceTrackGeographicMapCellTypes, f_BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE)),
        set(fld(this, f_TOP_LEFT_TURN_ROAD_CELL_TYPE), fld(l_raceTrackGeographicMapCellTypes, f_TOP_LEFT_TURN_ROAD_CELL_TYPE)),
        set(fld(this, f_TOP_RIGHT_TURN_ROAD_CELL_TYPE), fld(l_raceTrackGeographicMapCellTypes, f_TOP_RIGHT_TURN_ROAD_CELL_TYPE)),
        set(fld(this, f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE), fld(l_raceTrackGeographicMapCellTypes, f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE)),
        set(fld(this, f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE), fld(l_raceTrackGeographicMapCellTypes, f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE)),
        set(fld(this, f_START_LINE_ROAD_CELL_TYPE), fld(l_raceTrackGeographicMapCellTypes, f_START_LINE_ROAD_CELL_TYPE)),
        set(fld(this, f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE), fld(l_raceTrackGeographicMapCellTypes, f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE))]).

    
jmethod('JcRaceTrackGeographicMapCellTypeFactory', i, jm_getStartType, [],
    [nop,
        ret(send(fld(this, f_START_LINE_ROAD_CELL_TYPE), jm_getType, []))]).

    
jmethod('JcRaceTrackGeographicMapCellTypeFactory', i, jm_getEndType, [],
    [nop,
        ret(send(fld(this, f_FINISH_LINE_ROAD_CELL_TYPE), jm_getType, []))]).

    
jmethod('JcRaceTrackGeographicMapCellTypeFactory', i, jm_getEmptyType, [],
    [nop,
        ret(send(fld(this, f_EMPTY_CELL_TYPE), jm_getType, []))]).

    
jmethod('JcRaceTrackGeographicMapCellTypeFactory', i, jm_isPath, [l_cellType],
    [nop,
        if(any([and(ne(l_cellType, null), not(inst(l_cellType, 'JcGeographicMapCellType')))]), [ret(sup(this, 'JcGeographicMapCellTypeFactory', jm_isPath, [l_cellType]))], []),
        if(and(ne(l_cellType, fld(this, f_EMPTY_CELL_TYPE)), ne(l_cellType, fld(this, f_EASY_CELL_TYPE))), [
            ret(true)], []),
        ret(false)]).

