% Generated Code Do Not Modify

jclass('JcRaceTrackRandomDropCellPositionGenerator', 'JcRaceTrackDropCellPositionGenerator', [], [f_myRandomFactory = null, f_cellsPerRowOrColumn = 0, f_totalCells = 0, f_rowArray = null, f_columnArray = null, f_cellWidth = 0, f_cellHeight = 0], ['SINGLETON' = null], 'org.allbinary.media.graphics.geography.map.racetrack.drop', class).

jmethod('JcRaceTrackRandomDropCellPositionGenerator', s, jclinit, [],
    [nop,
        do(scall('JcRaceTrackDropCellPositionGenerator', jclinit, [])),
        set(sf('JcRaceTrackRandomDropCellPositionGenerator', 'SINGLETON'), new('JcRaceTrackRandomDropCellPositionGenerator', []))]).

    
jmethod('JcRaceTrackRandomDropCellPositionGenerator', s, jm_getInstance, [],
    [nop,
        ret(sf('JcRaceTrackRandomDropCellPositionGenerator', 'SINGLETON'))]).

    
jmethod('JcRaceTrackRandomDropCellPositionGenerator', s, jnew, [],
    [ret(alloc('JcRaceTrackRandomDropCellPositionGenerator', jinit_JcRaceTrackRandomDropCellPositionGenerator, [], false))]).

jmethod('JcRaceTrackRandomDropCellPositionGenerator', i, jinit_JcRaceTrackRandomDropCellPositionGenerator, [],
    [nop,
        do(nv(this, 'JcRaceTrackDropCellPositionGenerator', jinit_JcRaceTrackDropCellPositionGenerator, [])),
        set(fld(this, f_myRandomFactory), scall('JcMyRandomFactory', jm_getInstance, [])),
        set(fld(this, f_cellsPerRowOrColumn), 3),
        set(fld(this, f_totalCells), bin(i, mul, fld(this, f_cellsPerRowOrColumn), fld(this, f_cellsPerRowOrColumn))),
        set(fld(this, f_rowArray), arr([0, 1, 2, 0, 1, 2, 0, 1, 2])),
        set(fld(this, f_columnArray), arr([0, 0, 0, 1, 1, 1, 2, 2, 2]))]).

    
jmethod('JcRaceTrackRandomDropCellPositionGenerator', i, jm_update, [l_allBinaryGameLayerManager, l_geographicMapInterface],
    [nop,
        if(any([and(ne(l_allBinaryGameLayerManager, null), not(inst(l_allBinaryGameLayerManager, 'JcAllBinaryGameLayerManager'))), and(ne(l_geographicMapInterface, null), not(inst(l_geographicMapInterface, 'JcBasicGeographicMap')))]), [ret(sup(this, 'JcRaceTrackDropCellPositionGenerator', jm_update, [l_allBinaryGameLayerManager, l_geographicMapInterface]))], []),
        do(sup(this, 'JcRaceTrackDropCellPositionGenerator', jm_update, [l_allBinaryGameLayerManager, l_geographicMapInterface])),
        local(l_tiledLayer, send(l_geographicMapInterface, jm_getAllBinaryTiledLayer, [])),
        set(fld(this, f_cellWidth), bin(i, div, send(l_tiledLayer, jm_getCellWidth, []), fld(this, f_cellsPerRowOrColumn))),
        set(fld(this, f_cellHeight), bin(i, div, send(l_tiledLayer, jm_getCellHeight, []), fld(this, f_cellsPerRowOrColumn)))]).

    
jmethod('JcRaceTrackRandomDropCellPositionGenerator', i, jm_drop, [l_allBinaryLayerManager, l_index],
    [nop,
        if(any([and(ne(l_allBinaryLayerManager, null), not(inst(l_allBinaryLayerManager, 'JcAllBinaryLayerManager')))]), [ret(sup(this, 'JcRaceTrackDropCellPositionGenerator', jm_drop, [l_allBinaryLayerManager, l_index]))], []),
        local(l_geographicMapCellPosition, send(fld(this, f_list), jm_get, [l_index])),
        local(l_point, send(l_geographicMapCellPosition, jm_getPoint, [])),
        local(l_randomCell, send(fld(this, f_myRandomFactory), jm_getAbsoluteNextInt, [fld(this, f_totalCells)])),
        local(l_row, idx(fld(this, f_rowArray), l_randomCell)),
        local(l_column, idx(fld(this, f_columnArray), l_randomCell)),
        local(l_x, bin(i, add, send(l_point, jm_getX, []), bin(i, mul, l_row, fld(this, f_cellWidth)))),
        local(l_y, bin(i, add, send(l_point, jm_getY, []), bin(i, mul, l_column, fld(this, f_cellHeight)))),
        local(l_pickedUpLayerInterfaceFactory, send(scall('JcDropLayerFactory', jm_getInstance, []), jm_getRandomInstance, [])),
        local(l_tiledLayer, send(fld(this, f_raceTrackGeographicMap), jm_getAllBinaryTiledLayer, [])),
        local(l_pickupLayer, send(scall('JcPickupLayerCircularStaticPool', jm_getInstance, []), jm_getInstanceXYZ, [l_pickedUpLayerInterfaceFactory, l_x, l_y, bin(i, add, send(l_tiledLayer, jm_getZP, []), 3)])),
        do(send(l_pickupLayer, jm_setTiledLayer, [l_tiledLayer])),
        do(send(l_allBinaryLayerManager, jm_append, [l_pickupLayer]))]).

