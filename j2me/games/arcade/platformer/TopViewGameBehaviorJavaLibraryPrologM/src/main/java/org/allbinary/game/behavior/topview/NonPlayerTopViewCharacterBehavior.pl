% Generated Code Do Not Modify

jclass('JcNonPlayerTopViewCharacterBehavior', 'JcTopViewCharacterBehavior', [], [f_geographicMapBehavior = null, f_CLIFF = null], [], 'org.allbinary.game.behavior.topview', class).

jmethod('JcNonPlayerTopViewCharacterBehavior', s, jclinit, [],
    [nop,
        do(scall('JcTopViewCharacterBehavior', jclinit, []))]).

jmethod('JcNonPlayerTopViewCharacterBehavior', s, jnew, [],
    [ret(alloc('JcNonPlayerTopViewCharacterBehavior', jinit_JcNonPlayerTopViewCharacterBehavior, [], false))]).

jmethod('JcNonPlayerTopViewCharacterBehavior', i, jinit_JcNonPlayerTopViewCharacterBehavior, [],
    [do(nv(this, 'JcTopViewCharacterBehavior', jinit_JcTopViewCharacterBehavior, [])),
        set(fld(this, f_geographicMapBehavior), new('JcMultiGeographicMapBehavior', [])),
        set(fld(this, f_CLIFF), new('JcBasicTerrainInfo', [fld(scall('JcAngleFactory', jm_getInstance, []), f_DOWN)]))]).

    
jmethod('JcNonPlayerTopViewCharacterBehavior', i, jm_terrainEvent, [l_layer, l_direction, l_x, l_y, l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition],
    [nop,
        local(l_maxColumns, send(send(idx(l_geographicMapInterfaceArray, 0), jm_getAllBinaryTiledLayer, []), jm_getColumns, [])),
        if(and(cmp(gt, send(l_geographicMapCellPosition, jm_getColumn, []), 0), cmp(lt, send(l_geographicMapCellPosition, jm_getColumn, []), l_maxColumns)), [
            local(l_nextTerrainGeographicMapCellPosition, sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')),
            local(l_geographicMapCellPositionFactory, send(idx(l_geographicMapInterfaceArray, 0), jm_getGeographicMapCellPositionFactory, [])),
            if(eq(l_direction, fld(scall('JcDirectionFactory', jm_getInstance, []), f_LEFT)), [
                set(l_nextTerrainGeographicMapCellPosition, send(l_geographicMapCellPositionFactory, jm_getAt, [bin(i, sub, send(l_geographicMapCellPosition, jm_getColumn, []), 1), send(l_geographicMapCellPosition, jm_getRow, [])]))], [
                if(eq(l_direction, fld(scall('JcDirectionFactory', jm_getInstance, []), f_RIGHT)), [
                set(l_nextTerrainGeographicMapCellPosition, send(l_geographicMapCellPositionFactory, jm_getAt, [bin(i, add, send(l_geographicMapCellPosition, jm_getColumn, []), 1), send(l_geographicMapCellPosition, jm_getRow, [])]))], [])]),
            do(send(fld(this, f_geographicMapBehavior), jm_getCellTypeAt, [l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_nextTerrainGeographicMapCellPosition])),
            local(l_hasSolidBlock, send(this, jm_hasSolidBlock, [l_geographicMapInterfaceArray, l_geographicMapCellTypeArray])),
            if(not(l_hasSolidBlock), [
                local(l_terrainEvent, send(scall('JcTerrainEventCircularStaticPool', jm_getInstance, []), jm_getNext, [fld(this, f_CLIFF)])),
                do(send(scall('JcTerrainEventHandler', jm_getInstance, [l_layer]), jm_fireEvent, [l_terrainEvent]))], [])], [])]).

    
jmethod('JcNonPlayerTopViewCharacterBehavior', i, jm_terrainMove, [l_layer, l_geographicMapInterfaceArray, l_x, l_y],
    [nop,
        if(any([and(ne(l_layer, null), not(inst(l_layer, 'JcAllBinaryLayer')))]), [ret(sup(this, 'JcTopViewCharacterBehavior', jm_terrainMove, [l_layer, l_geographicMapInterfaceArray, l_x, l_y]))], []),
        do(send(l_layer, jm_moveDXY, [l_x, l_y]))]).

