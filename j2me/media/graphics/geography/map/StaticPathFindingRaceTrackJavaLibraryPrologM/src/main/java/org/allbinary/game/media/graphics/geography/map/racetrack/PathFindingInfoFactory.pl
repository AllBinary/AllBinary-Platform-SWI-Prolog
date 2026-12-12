% Generated Code Do Not Modify

jclass('JcPathFindingInfoFactory', 'JcBasePathFindingInfoFactory', [], [], ['instance' = null], 'org.allbinary.game.media.graphics.geography.map.racetrack', class).

jmethod('JcPathFindingInfoFactory', s, jclinit, [],
    [nop,
        do(scall('JcBasePathFindingInfoFactory', jclinit, [])),
        set(sf('JcPathFindingInfoFactory', 'instance'), new('JcPathFindingInfoFactory', []))]).

    
jmethod('JcPathFindingInfoFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPathFindingInfoFactory', 'instance'))]).

    
jmethod('JcPathFindingInfoFactory', s, jnew, [],
    [ret(alloc('JcPathFindingInfoFactory', jinit_JcPathFindingInfoFactory, [], false))]).

jmethod('JcPathFindingInfoFactory', i, jinit_JcPathFindingInfoFactory, [],
    [nop,
        do(nv(this, 'JcBasePathFindingInfoFactory', jinit_JcBasePathFindingInfoFactory, []))]).

    
jmethod('JcPathFindingInfoFactory', i, jm_getInstancePathFindingInfo, [l_geographicMapInterface, l_graphArray],
    [nop,
        if(any([and(ne(l_geographicMapInterface, null), not(inst(l_geographicMapInterface, 'JcBasicGeographicMap')))]), [ret(sup(this, 'JcBasePathFindingInfoFactory', jm_getInstancePathFindingInfo, [l_geographicMapInterface, l_graphArray]))], []),
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        do(scall('JcPreLogUtil', jm_put, [fld(l_commonStrings, f_START), this, fld(l_commonStrings, f_GET_INSTANCE)])),
        local(l_pathFindingInfo, new('JcPathFindingInfo', [new('JcPathFindingNodeCostInfoFactoryBase', []), new('JcBasicArrayListS', [1]), new('JcBasicArrayListS', [1])])),
        do(send(scall('JcRaceTrackRoadsGeographicMapCellHistoryFactory', jm_getInstance, []), jm_init, [])),
        do(send(this, jm_init, [l_geographicMapInterface, l_pathFindingInfo, l_graphArray])),
        ret(l_pathFindingInfo)]).

