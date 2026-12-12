% Generated Code Do Not Modify

jclass('JcRaceTrackGeographicMapCellTypes', 'JObject', [], [f_BOTTOM_LEFT_TURN_ROAD_CELL_TYPE = null, f_BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE = null, f_TOP_LEFT_TURN_ROAD_CELL_TYPE = null, f_TOP_RIGHT_TURN_ROAD_CELL_TYPE = null, f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE = null, f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE = null, f_START_LINE_ROAD_CELL_TYPE = null, f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE = null], ['instance' = null], 'org.allbinary.media.graphics.geography.map.racetrack', class).

jmethod('JcRaceTrackGeographicMapCellTypes', s, jclinit, [],
    [nop,
        set(sf('JcRaceTrackGeographicMapCellTypes', 'instance'), new('JcRaceTrackGeographicMapCellTypes', []))]).

    
jmethod('JcRaceTrackGeographicMapCellTypes', s, jm_getInstance, [],
    [nop,
        ret(sf('JcRaceTrackGeographicMapCellTypes', 'instance'))]).

    
jmethod('JcRaceTrackGeographicMapCellTypes', s, jnew, [],
    [ret(alloc('JcRaceTrackGeographicMapCellTypes', jinit_JcRaceTrackGeographicMapCellTypes, [], false))]).

jmethod('JcRaceTrackGeographicMapCellTypes', i, jinit_JcRaceTrackGeographicMapCellTypes, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_BOTTOM_LEFT_TURN_ROAD_CELL_TYPE), new('JcRaceTrackGeographicMapCellType', ["Bottom Left Turn", 1, 1, 0])),
        set(fld(this, f_BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE), new('JcRaceTrackGeographicMapCellType', ["Bottom Right Turn", 2, 1, 0])),
        set(fld(this, f_TOP_LEFT_TURN_ROAD_CELL_TYPE), new('JcRaceTrackGeographicMapCellType', ["Top Left Turn", 3, 1, 0])),
        set(fld(this, f_TOP_RIGHT_TURN_ROAD_CELL_TYPE), new('JcRaceTrackGeographicMapCellType', ["Top Right Turne", 4, 1, 0])),
        set(fld(this, f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE), new('JcRaceTrackGeographicMapCellType', ["Horizontal Straight", 5, 1, 0])),
        set(fld(this, f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE), new('JcRaceTrackGeographicMapCellType', ["Vertical Straight", 6, 1, 0])),
        set(fld(this, f_START_LINE_ROAD_CELL_TYPE), new('JcRaceTrackGeographicMapCellType', ["Start Line", 7, 1, 0])),
        set(fld(this, f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE), new('JcRaceTrackGeographicMapCellType', ["Finish Line", 8, 1, 0]))]).

