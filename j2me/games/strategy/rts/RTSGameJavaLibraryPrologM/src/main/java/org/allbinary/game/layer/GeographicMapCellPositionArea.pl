% Generated Code Do Not Modify

jclass('JcGeographicMapCellPositionArea', 'JcGeographicMapCellPositionAreaBase', [], [f_cellPositionsUtil = null, f_layerCoveringCellPositionsUtil = null, f_reusableOccupyingGeographicMapCellPositionList = null, f_reusableSurroundingGeographicMapCellPositionList = null, f_surroundingCircularIndexUtil = null, f_layerInterface = null, f_LIST = null, f_occupyingGeographicMapCellPositionList = null, f_surroundingGeographicMapCellPositionList = null], [], 'org.allbinary.game.layer', class).

jmethod('JcGeographicMapCellPositionArea', s, jclinit, [],
    [nop,
        do(scall('JcGeographicMapCellPositionAreaBase', jclinit, []))]).

    
jmethod('JcGeographicMapCellPositionArea', s, jnew, [l_layerInterface],
    [ret(alloc('JcGeographicMapCellPositionArea', jinit_JcGeographicMapCellPositionArea, [l_layerInterface], false))]).

jmethod('JcGeographicMapCellPositionArea', i, jinit_JcGeographicMapCellPositionArea, [l_layerInterface],
    [nop,
        do(nv(this, 'JcGeographicMapCellPositionAreaBase', jinit_JcGeographicMapCellPositionAreaBase, [])),
        set(fld(this, f_cellPositionsUtil), scall('JcCellPositionsUtil', jm_getInstance, [])),
        set(fld(this, f_layerCoveringCellPositionsUtil), scall('JcLayerCoveringCellPositionsUtil', jm_getInstance, [])),
        set(fld(this, f_reusableOccupyingGeographicMapCellPositionList), new('JcBasicArrayListS', [4])),
        set(fld(this, f_reusableSurroundingGeographicMapCellPositionList), new('JcBasicArrayListS', [12])),
        set(fld(this, f_surroundingCircularIndexUtil), scall('JcCircularIndexUtil', jm_createInstance, [0])),
        set(fld(this, f_LIST), send(scall('JcBasicArrayListUtil', jm_getInstance, []), jm_getImmutableInstance, [])),
        set(fld(this, f_occupyingGeographicMapCellPositionList), fld(this, f_LIST)),
        set(fld(this, f_surroundingGeographicMapCellPositionList), fld(this, f_LIST)),
        set(fld(this, f_layerInterface), l_layerInterface)]).

    
jmethod('JcGeographicMapCellPositionArea', i, jm_update, [l_geographicMapInterface],
    [nop,
        if(any([and(ne(l_geographicMapInterface, null), not(inst(l_geographicMapInterface, 'JcBasicGeographicMap')))]), [ret(sup(this, 'JcGeographicMapCellPositionAreaBase', jm_update, [l_geographicMapInterface]))], []),
        set(fld(this, f_occupyingGeographicMapCellPositionList), send(fld(this, f_layerCoveringCellPositionsUtil), jm_getAllXY, [l_geographicMapInterface, fld(this, f_layerInterface), send(fld(this, f_layerInterface), jm_getXP, []), send(fld(this, f_layerInterface), jm_getYP, []), fld(this, f_reusableOccupyingGeographicMapCellPositionList)])),
        set(fld(this, f_surroundingGeographicMapCellPositionList), send(fld(this, f_cellPositionsUtil), jm_getAllSurrounding, [l_geographicMapInterface, fld(this, f_occupyingGeographicMapCellPositionList), fld(this, f_reusableSurroundingGeographicMapCellPositionList)])),
        do(send(fld(this, f_surroundingCircularIndexUtil), jm_setSize, [send(fld(this, f_surroundingGeographicMapCellPositionList), jm_size, [])]))]).

    
jmethod('JcGeographicMapCellPositionArea', i, jm_getOccupyingGeographicMapCellPositionList, [],
    [nop,
        ret(fld(this, f_occupyingGeographicMapCellPositionList))]).

    
jmethod('JcGeographicMapCellPositionArea', i, jm_getSurroundingGeographicMapCellPositionList, [],
    [nop,
        ret(fld(this, f_surroundingGeographicMapCellPositionList))]).

    
jmethod('JcGeographicMapCellPositionArea', i, jm_getNextSurroundingGeographicMapCellPosition, [],
    [nop,
        local(l_geographicMapCellPosition, send(fld(this, f_surroundingGeographicMapCellPositionList), jm_get, [send(fld(this, f_surroundingCircularIndexUtil), jm_getIndex, [])])),
        do(send(fld(this, f_surroundingCircularIndexUtil), jm_next, [])),
        ret(l_geographicMapCellPosition)]).

