% Generated Code Do Not Modify

jclass('JcEmptyRaceRaceTrackGeographicMapCellTypeFactory', 'JcRaceTrackGeographicMapCellTypeFactory', [], [], ['instanceC' = null], 'org.allbinary.media.graphics.geography.map.racetrack', class).

jmethod('JcEmptyRaceRaceTrackGeographicMapCellTypeFactory', s, jclinit, [],
    [nop,
        do(scall('JcRaceTrackGeographicMapCellTypeFactory', jclinit, [])),
        set(sf('JcEmptyRaceRaceTrackGeographicMapCellTypeFactory', 'instanceC'), new('JcEmptyRaceRaceTrackGeographicMapCellTypeFactory', []))]).

    
jmethod('JcEmptyRaceRaceTrackGeographicMapCellTypeFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcEmptyRaceRaceTrackGeographicMapCellTypeFactory', 'instanceC'))]).

    
jmethod('JcEmptyRaceRaceTrackGeographicMapCellTypeFactory', s, jnew, [],
    [ret(alloc('JcEmptyRaceRaceTrackGeographicMapCellTypeFactory', jinit_JcEmptyRaceRaceTrackGeographicMapCellTypeFactory, [], false))]).

jmethod('JcEmptyRaceRaceTrackGeographicMapCellTypeFactory', i, jinit_JcEmptyRaceRaceTrackGeographicMapCellTypeFactory, [],
    [nop,
        do(nv(this, 'JcRaceTrackGeographicMapCellTypeFactory', jinit_JcRaceTrackGeographicMapCellTypeFactory, [])),
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_EMPTY_CELL_TYPE), new('JcRaceTrackGeographicMapCellType', [fld(l_commonStrings, f_EMPTY), 0, fld(scall('JcPathFindingNodeCostInfoData', jm_getInstance, []), f_MAX_NODE_COST), 1])),
        set(fld(this, f_EASY_CELL_TYPE), new('JcRaceTrackGeographicMapCellType', ["Easy", 19, 1, 0])),
        set(fld(this, f_FINISH_LINE_ROAD_CELL_TYPE), fld(this, f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE))]).

