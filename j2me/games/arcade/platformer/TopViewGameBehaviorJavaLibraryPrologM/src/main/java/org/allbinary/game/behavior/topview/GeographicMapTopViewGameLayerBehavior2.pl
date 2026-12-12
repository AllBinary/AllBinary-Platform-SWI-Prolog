% Generated Code Do Not Modify

jclass('JcGeographicMapTopViewGameLayerBehavior2', 'JcGeographicMapTopViewLayerBehavior', [], [f_gravityUtil = null, f_geographicMapBehavior = null, f_autoStepBlocks = false, f_offsetY = 0, f_previousGeographicMapCellPosition = null], [], 'org.allbinary.game.behavior.topview', class).

jmethod('JcGeographicMapTopViewGameLayerBehavior2', s, jclinit, [],
    [nop,
        do(scall('JcGeographicMapTopViewLayerBehavior', jclinit, []))]).

    
jmethod('JcGeographicMapTopViewGameLayerBehavior2', s, jnew, [l_maxGravityActionIndex, l_autoStepBlocks, l_offsetY],
    [ret(alloc('JcGeographicMapTopViewGameLayerBehavior2', jinit_JcGeographicMapTopViewGameLayerBehavior2, [l_maxGravityActionIndex, l_autoStepBlocks, l_offsetY], false))]).

jmethod('JcGeographicMapTopViewGameLayerBehavior2', i, jinit_JcGeographicMapTopViewGameLayerBehavior2, [l_maxGravityActionIndex, l_autoStepBlocks, l_offsetY],
    [nop,
        do(nv(this, 'JcGeographicMapTopViewLayerBehavior', jinit_JcGeographicMapTopViewLayerBehavior, [l_maxGravityActionIndex])),
        set(fld(this, f_gravityUtil), scall('JcGravityUtil', jm_getInstance, [])),
        set(fld(this, f_geographicMapBehavior), new('JcMultiGeographicMapBehavior', [])),
        set(fld(this, f_previousGeographicMapCellPosition), sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')),
        set(fld(this, f_autoStepBlocks), l_autoStepBlocks),
        set(fld(this, f_offsetY), l_offsetY)]).

    
jmethod('JcGeographicMapTopViewGameLayerBehavior2', i, jm_gravity, [l_velocityProperties, l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition],
    [nop,
        if(any([and(ne(l_velocityProperties, null), not(inst(l_velocityProperties, 'JcVelocityProperties'))), and(ne(l_geographicMapCellPosition, null), not(inst(l_geographicMapCellPosition, 'JcGeographicMapCellPosition')))]), [ret(sup(this, 'JcGeographicMapTopViewLayerBehavior', jm_gravity, [l_velocityProperties, l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition]))], []),
        if(ne(l_geographicMapCellPosition, sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')), [
            do(send(fld(this, f_geographicMapBehavior), jm_getCellTypeAt, [l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition])),
            local(l_hasSolidBlock, send(this, jm_hasSolidBlock, [l_geographicMapInterfaceArray, l_geographicMapCellTypeArray])),
            if(not(l_hasSolidBlock), [
                do(send(fld(this, f_gravityUtil), jm_process, [l_velocityProperties, fld(fld(this, f_gravityUtil), f_GAME_GRAVITY_VELOCITY)])),
                do(send(l_velocityProperties, jm_limitXYToForwardAndReverseMaxVelocity, [])),
                do(send(this, jm_gravity, []))], [])], [])]).

    
jmethod('JcGeographicMapTopViewGameLayerBehavior2', i, jm_getPositionTopLeft, [l_geographicMapInterfaceArray, l_layer, l_x, l_y],
    [nop,
        local(l_xCellPosition, bin(i, add, send(l_layer, jm_getXP, []), neg(i, l_x))),
        local(l_yCellPosition, bin(i, add, send(l_layer, jm_getYP, []), neg(i, l_y))),
        ret(send(idx(l_geographicMapInterfaceArray, 0), jm_getCellPositionAtXYNoThrow, [l_xCellPosition, l_yCellPosition]))]).

    
jmethod('JcGeographicMapTopViewGameLayerBehavior2', i, jm_getPositionTopRight, [l_geographicMapInterfaceArray, l_layer, l_x, l_y],
    [nop,
        local(l_xCellPosition, bin(i, add, bin(i, add, send(l_layer, jm_getXP, []), neg(i, l_x)), send(l_layer, jm_getWidth, []))),
        local(l_yCellPosition, bin(i, add, send(l_layer, jm_getYP, []), neg(i, l_y))),
        ret(send(idx(l_geographicMapInterfaceArray, 0), jm_getCellPositionAtXYNoThrow, [l_xCellPosition, l_yCellPosition]))]).

    
jmethod('JcGeographicMapTopViewGameLayerBehavior2', i, jm_getPositionBottomLeft, [l_geographicMapInterfaceArray, l_layer, l_x, l_y],
    [nop,
        local(l_xCellPosition, bin(i, add, send(l_layer, jm_getXP, []), neg(i, l_x))),
        local(l_yCellPosition, bin(i, add, bin(i, add, send(l_layer, jm_getYP, []), neg(i, l_y)), send(l_layer, jm_getHeight, []))),
        ret(send(idx(l_geographicMapInterfaceArray, 0), jm_getCellPositionAtXYNoThrow, [l_xCellPosition, l_yCellPosition]))]).

    
jmethod('JcGeographicMapTopViewGameLayerBehavior2', i, jm_getPositionBottomRight, [l_geographicMapInterfaceArray, l_layer, l_x, l_y],
    [nop,
        local(l_xCellPosition, bin(i, add, bin(i, add, send(l_layer, jm_getXP, []), neg(i, l_x)), send(l_layer, jm_getWidth, []))),
        local(l_yCellPosition, bin(i, add, bin(i, add, send(l_layer, jm_getYP, []), neg(i, l_y)), send(l_layer, jm_getHeight, []))),
        ret(send(idx(l_geographicMapInterfaceArray, 0), jm_getCellPositionAtXYNoThrow, [l_xCellPosition, l_yCellPosition]))]).

    
jmethod('JcGeographicMapTopViewGameLayerBehavior2', i, jm_getLeftPosition, [l_geographicMapInterfaceArray, l_layer],
    [nop,
        local(l_xCellPosition, send(l_layer, jm_getXP, [])),
        local(l_yCellPosition, bin(i, add, send(l_layer, jm_getYP, []), send(l_layer, jm_getHeight, []))),
        ret(send(idx(l_geographicMapInterfaceArray, 0), jm_getCellPositionAtXYNoThrow, [l_xCellPosition, l_yCellPosition]))]).

    
jmethod('JcGeographicMapTopViewGameLayerBehavior2', i, jm_getRightPosition, [l_geographicMapInterfaceArray, l_layer],
    [nop,
        local(l_xCellPosition, bin(i, add, send(l_layer, jm_getXP, []), send(l_layer, jm_getWidth, []))),
        local(l_yCellPosition, bin(i, add, send(l_layer, jm_getYP, []), send(l_layer, jm_getHeight, []))),
        ret(send(idx(l_geographicMapInterfaceArray, 0), jm_getCellPositionAtXYNoThrow, [l_xCellPosition, l_yCellPosition]))]).

    
jmethod('JcGeographicMapTopViewGameLayerBehavior2', i, jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation, [l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_velocityProperties, l_layer, l_x, l_y],
    [nop,
        if(any([and(ne(l_velocityProperties, null), not(inst(l_velocityProperties, 'JcVelocityProperties'))), and(ne(l_layer, null), not(inst(l_layer, 'JcAllBinaryLayer')))]), [ret(sup(this, 'JcGeographicMapTopViewLayerBehavior', jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation, [l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_velocityProperties, l_layer, l_x, l_y]))], []),
        local(l_geographicMapCellPosition, sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')),
        local(l_topLeftGeographicMapCellPosition, send(this, jm_getPositionTopLeft, [l_geographicMapInterfaceArray, l_layer, l_x, l_y])),
        set(l_geographicMapCellPosition, send(this, jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap, [l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_topLeftGeographicMapCellPosition, l_velocityProperties, l_layer])),
        if(eq(l_geographicMapCellPosition, sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')), [
            ret(sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))], []),
        local(l_topRightGeographicMapCellPosition, send(this, jm_getPositionTopRight, [l_geographicMapInterfaceArray, l_layer, l_x, l_y])),
        set(l_geographicMapCellPosition, send(this, jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap, [l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_topRightGeographicMapCellPosition, l_velocityProperties, l_layer])),
        if(eq(l_geographicMapCellPosition, sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')), [
            ret(sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))], []),
        local(l_bottomLeftGeographicMapCellPosition, send(this, jm_getPositionBottomLeft, [l_geographicMapInterfaceArray, l_layer, l_x, l_y])),
        set(l_geographicMapCellPosition, send(this, jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap, [l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_bottomLeftGeographicMapCellPosition, l_velocityProperties, l_layer])),
        if(eq(l_geographicMapCellPosition, sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')), [
            ret(sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))], []),
        local(l_bottomRightGeographicMapCellPosition, send(this, jm_getPositionBottomRight, [l_geographicMapInterfaceArray, l_layer, l_x, l_y])),
        set(l_geographicMapCellPosition, send(this, jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap, [l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_bottomRightGeographicMapCellPosition, l_velocityProperties, l_layer])),
        if(eq(l_geographicMapCellPosition, sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')), [], []),
        ret(l_geographicMapCellPosition)]).

    
jmethod('JcGeographicMapTopViewGameLayerBehavior2', i, jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap, [l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition, l_velocityProperties, l_layer],
    [nop,
        if(any([and(ne(l_geographicMapCellPosition, null), not(inst(l_geographicMapCellPosition, 'JcGeographicMapCellPosition'))), and(ne(l_velocityProperties, null), not(inst(l_velocityProperties, 'JcVelocityProperties'))), and(ne(l_layer, null), not(inst(l_layer, 'JcAllBinaryLayer')))]), [ret(sup(this, 'JcGeographicMapTopViewLayerBehavior', jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap, [l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition, l_velocityProperties, l_layer]))], []),
        if(ne(l_geographicMapCellPosition, sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')), [
            local(l_possibleStepGeographicMapCellPosition, l_geographicMapCellPosition),
            local(l_tiledLayer, send(idx(l_geographicMapInterfaceArray, 0), jm_getAllBinaryTiledLayer, [])),
            if(and(and(and(cmp(gt, send(l_possibleStepGeographicMapCellPosition, jm_getColumn, []), 0), cmp(gt, send(l_possibleStepGeographicMapCellPosition, jm_getRow, []), 0)), cmp(lt, send(l_possibleStepGeographicMapCellPosition, jm_getColumn, []), send(l_tiledLayer, jm_getColumns, []))), cmp(lt, send(l_possibleStepGeographicMapCellPosition, jm_getRow, []), send(l_tiledLayer, jm_getRows, []))), [
                do(send(fld(this, f_geographicMapBehavior), jm_getCellTypeAt, [l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_possibleStepGeographicMapCellPosition])),
                local(l_hasSolidBlock, send(this, jm_hasSolidBlock, [l_geographicMapInterfaceArray, l_geographicMapCellTypeArray])),
                local(l_hasOffMap, send(this, jm_isOffMap, [l_geographicMapInterfaceArray, l_geographicMapCellTypeArray])),
                if(or(l_hasSolidBlock, l_hasOffMap), [
                    set(fld(this, f_previousGeographicMapCellPosition), sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')),
                    ret(sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))], [
                    set(fld(this, f_previousGeographicMapCellPosition), l_possibleStepGeographicMapCellPosition),
                    ret(l_possibleStepGeographicMapCellPosition)])], [])], []),
        set(fld(this, f_previousGeographicMapCellPosition), sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')),
        ret(sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))]).

    
jmethod('JcGeographicMapTopViewGameLayerBehavior2', i, jm_moveAndLand, [l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition, l_velocityProperties, l_layer, l_x, l_y],
    [nop,
        if(any([and(ne(l_geographicMapCellPosition, null), not(inst(l_geographicMapCellPosition, 'JcGeographicMapCellPosition'))), and(ne(l_velocityProperties, null), not(inst(l_velocityProperties, 'JcVelocityProperties'))), and(ne(l_layer, null), not(inst(l_layer, 'JcAllBinaryLayer')))]), [ret(sup(this, 'JcGeographicMapTopViewLayerBehavior', jm_moveAndLand, [l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition, l_velocityProperties, l_layer, l_x, l_y]))], []),
        if(ne(l_geographicMapCellPosition, sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')), [
            local(l_topViewCharacterInterface, l_layer),
            do(send(l_topViewCharacterInterface, jm_terrainMove, [l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_x, l_y]))], [])]).

    
jmethod('JcGeographicMapTopViewGameLayerBehavior2', i, jm_move, [l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_velocityProperties, l_layer, l_x, l_y],
    [nop,
        if(any([and(ne(l_velocityProperties, null), not(inst(l_velocityProperties, 'JcVelocityProperties'))), and(ne(l_layer, null), not(inst(l_layer, 'JcAllBinaryLayer')))]), [ret(sup(this, 'JcGeographicMapTopViewLayerBehavior', jm_move, [l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_velocityProperties, l_layer, l_x, l_y]))], []),
        local(l_geographicMapCellPosition, send(this, jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation, [l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_velocityProperties, l_layer, l_x, l_y])),
        do(send(this, jm_moveAndLand, [l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition, l_velocityProperties, l_layer, l_x, l_y])),
        if(eq(l_geographicMapCellPosition, sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')), [
            ret(false)], [
            ret(true)])]).

    
jmethod('JcGeographicMapTopViewGameLayerBehavior2', i, jm_left, [l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_velocityProperties, l_layer],
    [nop,
        if(any([and(ne(l_velocityProperties, null), not(inst(l_velocityProperties, 'JcVelocityProperties'))), and(ne(l_layer, null), not(inst(l_layer, 'JcAllBinaryLayer')))]), [ret(sup(this, 'JcGeographicMapTopViewLayerBehavior', jm_left, [l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_velocityProperties, l_layer]))], []),
        local(l_geographicMapCellPosition, send(this, jm_getLeftPosition, [l_geographicMapInterfaceArray, l_layer])),
        if(ne(l_geographicMapCellPosition, sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')), [
            local(l_possibleStepGeographicMapCellPosition, send(send(idx(l_geographicMapInterfaceArray, 0), jm_getGeographicMapCellPositionFactory, []), jm_getAt, [send(l_geographicMapCellPosition, jm_getColumn, []), bin(i, sub, send(l_geographicMapCellPosition, jm_getRow, []), 1)])),
            do(send(fld(this, f_geographicMapBehavior), jm_getCellTypeAt, [l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_possibleStepGeographicMapCellPosition])),
            local(l_hasSolidBlock, send(this, jm_hasSolidBlock, [l_geographicMapInterfaceArray, l_geographicMapCellTypeArray])),
            if(l_hasSolidBlock, [
                if(fld(this, f_autoStepBlocks), [
                    local(l_topViewCharacterInterface, l_layer),
                    do(send(l_topViewCharacterInterface, jm_leftp, []))], [
                    do(send(send(l_velocityProperties, jm_getVelocityXBasicDecimalP, []), jm_setint, [0]))])], [
                local(l_topViewCharacterInterface, l_layer),
                do(send(l_topViewCharacterInterface, jm_leftp, []))])], [])]).

    
jmethod('JcGeographicMapTopViewGameLayerBehavior2', i, jm_right, [l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_velocityProperties, l_layer],
    [nop,
        if(any([and(ne(l_velocityProperties, null), not(inst(l_velocityProperties, 'JcVelocityProperties'))), and(ne(l_layer, null), not(inst(l_layer, 'JcAllBinaryLayer')))]), [ret(sup(this, 'JcGeographicMapTopViewLayerBehavior', jm_right, [l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_velocityProperties, l_layer]))], []),
        local(l_geographicMapCellPosition, send(this, jm_getRightPosition, [l_geographicMapInterfaceArray, l_layer])),
        if(ne(l_geographicMapCellPosition, sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')), [
            local(l_possibleStepGeographicMapCellPosition, send(send(idx(l_geographicMapInterfaceArray, 0), jm_getGeographicMapCellPositionFactory, []), jm_getAt, [send(l_geographicMapCellPosition, jm_getColumn, []), bin(i, sub, send(l_geographicMapCellPosition, jm_getRow, []), 1)])),
            do(send(fld(this, f_geographicMapBehavior), jm_getCellTypeAt, [l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_possibleStepGeographicMapCellPosition])),
            local(l_hasSolidBlock, send(this, jm_hasSolidBlock, [l_geographicMapInterfaceArray, l_geographicMapCellTypeArray])),
            if(l_hasSolidBlock, [
                if(fld(this, f_autoStepBlocks), [
                    local(l_topViewCharacterInterface, l_layer),
                    do(send(l_topViewCharacterInterface, jm_rightp, []))], [
                    do(send(send(l_velocityProperties, jm_getVelocityXBasicDecimalP, []), jm_setint, [0]))])], [
                local(l_topViewCharacterInterface, l_layer),
                do(send(l_topViewCharacterInterface, jm_rightp, []))])], [])]).

