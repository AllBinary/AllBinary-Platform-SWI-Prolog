% Generated Code Do Not Modify

jclass('JcRaceTrackGeographicMapCellType', 'JcGeographicMapCellType', [], [f_name = null, f_travelCost = 0], [], 'org.allbinary.media.graphics.geography.map.racetrack', class).

jmethod('JcRaceTrackGeographicMapCellType', s, jclinit, [],
    [nop,
        do(scall('JcGeographicMapCellType', jclinit, []))]).

    
jmethod('JcRaceTrackGeographicMapCellType', s, jnew, [l_name, l_type, l_travelCost, l_reset],
    [ret(alloc('JcRaceTrackGeographicMapCellType', jinit_JcRaceTrackGeographicMapCellType, [l_name, l_type, l_travelCost, l_reset], false))]).

jmethod('JcRaceTrackGeographicMapCellType', i, jinit_JcRaceTrackGeographicMapCellType, [l_name, l_type, l_travelCost, l_reset],
    [nop,
        do(nv(this, 'JcGeographicMapCellType', jinit_JcGeographicMapCellType, [l_type, l_reset])),
        set(fld(this, f_name), l_name),
        set(fld(this, f_travelCost), l_travelCost)]).

    
jmethod('JcRaceTrackGeographicMapCellType', i, jm_getTravelCost, [],
    [nop,
        ret(fld(this, f_travelCost))]).

