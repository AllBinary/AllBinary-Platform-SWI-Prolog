% Generated Code Do Not Modify

jclass('JcRaceTrackStartPointUtil', 'JObject', [], [], [], 'org.allbinary.media.graphics.geography.map.racetrack', class).

jmethod('JcRaceTrackStartPointUtil', s, jclinit, [],
    [nop]).

jmethod('JcRaceTrackStartPointUtil', s, jnew, [],
    [ret(alloc('JcRaceTrackStartPointUtil', jinit_JcRaceTrackStartPointUtil, [], false))]).

jmethod('JcRaceTrackStartPointUtil', i, jinit_JcRaceTrackStartPointUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcRaceTrackStartPointUtil', s, jm_get, [l_geographicMapInterface, l_pathFindingInfo, l_index],
    [nop,
        local(l_list, send(l_pathFindingInfo, jm_getStartPathFindingNodeList, [])),
        local(l_startPathFindingNode, send(l_list, jm_get, [l_index])),
        local(l_geographicMapCellPosition, fld(l_startPathFindingNode, f_geographicMapCellPosition)),
        local(l_point, send(l_geographicMapCellPosition, jm_getPoint, [])),
        ret(send(scall('JcPointFactory', jm_getInstance, []), jm_createXY, [send(l_point, jm_getX, []), bin(i, add, send(l_point, jm_getY, []), send(send(l_geographicMapInterface, jm_getAllBinaryTiledLayer, []), jm_getHalfCellHeight, []))]))]).

