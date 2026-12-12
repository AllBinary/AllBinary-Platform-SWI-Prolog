% Generated Code Do Not Modify

jclass('JcCloseLoopRaceTrackGeographicMapCellTypeFactory', 'JcRaceTrackGeographicMapCellTypeFactory', [], [], ['instanceC' = null], 'org.allbinary.media.graphics.geography.map.racetrack', class).

jmethod('JcCloseLoopRaceTrackGeographicMapCellTypeFactory', s, jclinit, [],
    [nop,
        do(scall('JcRaceTrackGeographicMapCellTypeFactory', jclinit, [])),
        set(sf('JcCloseLoopRaceTrackGeographicMapCellTypeFactory', 'instanceC'), new('JcCloseLoopRaceTrackGeographicMapCellTypeFactory', []))]).

    
jmethod('JcCloseLoopRaceTrackGeographicMapCellTypeFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcCloseLoopRaceTrackGeographicMapCellTypeFactory', 'instanceC'))]).

    
jmethod('JcCloseLoopRaceTrackGeographicMapCellTypeFactory', s, jnew, [],
    [ret(alloc('JcCloseLoopRaceTrackGeographicMapCellTypeFactory', jinit_JcCloseLoopRaceTrackGeographicMapCellTypeFactory, [], false))]).

jmethod('JcCloseLoopRaceTrackGeographicMapCellTypeFactory', i, jinit_JcCloseLoopRaceTrackGeographicMapCellTypeFactory, [],
    [nop,
        do(nv(this, 'JcRaceTrackGeographicMapCellTypeFactory', jinit_JcRaceTrackGeographicMapCellTypeFactory, [])),
        set(fld(this, f_EMPTY_CELL_TYPE), fld(scall('JcEmptyRaceRaceTrackGeographicMapCellTypeFactory', jm_getInstance, []), f_EMPTY_CELL_TYPE)),
        set(fld(this, f_EASY_CELL_TYPE), fld(this, f_EMPTY_CELL_TYPE)),
        set(fld(this, f_FINISH_LINE_ROAD_CELL_TYPE), fld(this, f_START_LINE_ROAD_CELL_TYPE))]).

