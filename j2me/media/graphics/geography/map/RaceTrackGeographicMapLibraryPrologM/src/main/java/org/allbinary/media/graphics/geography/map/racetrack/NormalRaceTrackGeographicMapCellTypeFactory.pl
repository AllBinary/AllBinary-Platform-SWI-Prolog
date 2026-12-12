% Generated Code Do Not Modify

jclass('JcNormalRaceTrackGeographicMapCellTypeFactory', 'JcRaceTrackGeographicMapCellTypeFactory', [], [], ['instanceC' = null], 'org.allbinary.media.graphics.geography.map.racetrack', class).

jmethod('JcNormalRaceTrackGeographicMapCellTypeFactory', s, jclinit, [],
    [nop,
        do(scall('JcRaceTrackGeographicMapCellTypeFactory', jclinit, [])),
        set(sf('JcNormalRaceTrackGeographicMapCellTypeFactory', 'instanceC'), new('JcNormalRaceTrackGeographicMapCellTypeFactory', []))]).

    
jmethod('JcNormalRaceTrackGeographicMapCellTypeFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcNormalRaceTrackGeographicMapCellTypeFactory', 'instanceC'))]).

    
jmethod('JcNormalRaceTrackGeographicMapCellTypeFactory', s, jnew, [],
    [ret(alloc('JcNormalRaceTrackGeographicMapCellTypeFactory', jinit_JcNormalRaceTrackGeographicMapCellTypeFactory, [], false))]).

jmethod('JcNormalRaceTrackGeographicMapCellTypeFactory', i, jinit_JcNormalRaceTrackGeographicMapCellTypeFactory, [],
    [nop,
        do(nv(this, 'JcRaceTrackGeographicMapCellTypeFactory', jinit_JcRaceTrackGeographicMapCellTypeFactory, [])),
        set(fld(this, f_EMPTY_CELL_TYPE), fld(scall('JcEmptyRaceRaceTrackGeographicMapCellTypeFactory', jm_getInstance, []), f_EMPTY_CELL_TYPE)),
        set(fld(this, f_EASY_CELL_TYPE), fld(this, f_EMPTY_CELL_TYPE)),
        set(fld(this, f_FINISH_LINE_ROAD_CELL_TYPE), fld(this, f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE))]).

