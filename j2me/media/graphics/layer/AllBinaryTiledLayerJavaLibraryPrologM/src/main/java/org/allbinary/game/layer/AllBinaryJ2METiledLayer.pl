% Generated Code Do Not Modify

jclass('JcAllBinaryJ2METiledLayer', 'JcAllBinaryTiledLayer', [], [f_tiledLayerP = null, f_debugColor = 0, f_font2 = null], [], 'org.allbinary.game.layer', class).

jmethod('JcAllBinaryJ2METiledLayer', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryTiledLayer', jclinit, []))]).

    
jmethod('JcAllBinaryJ2METiledLayer', s, jnew, [l_dataId, l_tiledLayer, l_mapTwoDArray, l_debugColor],
    [ret(alloc('JcAllBinaryJ2METiledLayer', jinit_JcAllBinaryJ2METiledLayer, [l_dataId, l_tiledLayer, l_mapTwoDArray, l_debugColor], false))]).

jmethod('JcAllBinaryJ2METiledLayer', i, jinit_JcAllBinaryJ2METiledLayer, [l_dataId, l_tiledLayer, l_mapTwoDArray, l_debugColor],
    [nop,
        do(nv(this, 'JcAllBinaryTiledLayer', jinit_JcAllBinaryTiledLayer, [l_dataId, send(l_tiledLayer, jm_getWidth, []), send(l_tiledLayer, jm_getHeight, []), send(l_tiledLayer, jm_getCellWidth, []), send(l_tiledLayer, jm_getCellHeight, [])])),
        set(fld(this, f_font2), scall('JcFont', jm_getFont, [sf('JcFont', 'FACE_SYSTEM'), sf('JcFont', 'STYLE_PLAIN'), 4])),
        set(fld(this, f_tiledLayerP), l_tiledLayer),
        set(fld(this, f_debugColor), l_debugColor),
        do(send(this, jm_setCells, [l_mapTwoDArray]))]).

    
jmethod('JcAllBinaryJ2METiledLayer', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcAllBinaryTiledLayer', jm_paint, [l_graphics]))], []),
        do(send(fld(this, f_tiledLayerP), jm_paint, [l_graphics]))]).

    
jmethod('JcAllBinaryJ2METiledLayer', i, jm_paintDebug, [l_graphics],
    [nop,
        local(l_font, send(l_graphics, jm_getFont, [])),
        do(send(l_graphics, jm_setFont, [fld(this, f_font2)])),
        do(send(l_graphics, jm_setColor, [fld(this, f_debugColor)])),
        local(l_x, send(fld(this, f_tiledLayerP), jm_getX, [])),
        local(l_y, send(fld(this, f_tiledLayerP), jm_getY, [])),
        local(l_firstColumn, 0),
        local(l_firstRow, 0),
        local(l_totalColumns, send(fld(this, f_tiledLayerP), jm_getColumns, [])),
        local(l_totalRows, send(fld(this, f_tiledLayerP), jm_getRows, [])),
        local(l_x0, l_x),
        local(l_tile, 0),
        local(l_tileHeight, send(fld(this, f_tiledLayerP), jm_getCellHeight, [])),
        local(l_tileWidth, send(fld(this, f_tiledLayerP), jm_getCellWidth, [])),
        local(l_commonSeps, scall('JcCommonSeps', jm_getInstance, [])),
        local(l_stringMaker, new('JcStringMaker', [])),
        for([local(l_rowIndex, l_firstRow)], cmp(lt, l_rowIndex, l_totalRows), [do(pre(l_rowIndex, i, 1)), set(l_y, bin(i, add, l_y, l_tileHeight))], [
            set(l_x, l_x0),
            for([local(l_columnIndex, l_firstColumn)], cmp(lt, l_columnIndex, l_totalColumns), [do(pre(l_columnIndex, i, 1)), set(l_x, bin(i, add, l_x, l_tileWidth))], [
                set(l_tile, send(fld(this, f_tiledLayerP), jm_getCell, [l_columnIndex, l_rowIndex])),
                if(cmp(lt, l_tile, 0), [
                    set(l_tile, send(fld(this, f_tiledLayerP), jm_getAnimatedTile, [l_tile]))], []),
                if(eq(l_tile, 0), [
                    continue], []),
                do(pre(l_tile, i, -1)),
                do(send(l_stringMaker, jm_delete, [0, send(l_stringMaker, jm_length, [])])),
                do(send(l_graphics, jm_drawString, [send(send(send(send(send(send(l_stringMaker, jm_appendint, [l_columnIndex]), jm_append, [fld(l_commonSeps, f_COMMA)]), jm_appendint, [l_rowIndex]), jm_append, [fld(l_commonSeps, f_COLON)]), jm_appendint, [l_tile]), jm_toString, []), bin(i, add, l_x, 5), bin(i, add, l_y, 10), 0]))])]),
        do(send(l_graphics, jm_setFont, [l_font]))]).

    
jmethod('JcAllBinaryJ2METiledLayer', i, jm_moveDXY, [l_dx, l_dy],
    [nop,
        do(send(fld(this, f_tiledLayerP), jm_move, [l_dx, l_dy])),
        do(sup(this, 'JcAllBinaryTiledLayer', jm_moveDXY, [neg(i, l_dx), neg(i, l_dy)]))]).

    
jmethod('JcAllBinaryJ2METiledLayer', i, jm_setPosition, [l_x, l_y, l_z],
    [nop,
        do(send(fld(this, f_tiledLayerP), jm_setPosition, [l_x, l_y])),
        do(sup(this, 'JcAllBinaryTiledLayer', jm_setPosition, [neg(i, l_x), neg(i, l_y), l_z]))]).

    
jmethod('JcAllBinaryJ2METiledLayer', i, jm_getTiledLayer, [],
    [nop,
        ret(fld(this, f_tiledLayerP))]).

    
jmethod('JcAllBinaryJ2METiledLayer', i, jm_getCellWidth, [],
    [nop,
        ret(send(fld(this, f_tiledLayerP), jm_getCellWidth, []))]).

    
jmethod('JcAllBinaryJ2METiledLayer', i, jm_getCellHeight, [],
    [nop,
        ret(send(fld(this, f_tiledLayerP), jm_getCellHeight, []))]).

    
jmethod('JcAllBinaryJ2METiledLayer', i, jm_getCell, [l_col, l_row],
    [nop,
        ret(send(fld(this, f_tiledLayerP), jm_getCell, [l_col, l_row]))]).

    
jmethod('JcAllBinaryJ2METiledLayer', i, jm_getColumns, [],
    [nop,
        ret(send(fld(this, f_tiledLayerP), jm_getColumns, []))]).

    
jmethod('JcAllBinaryJ2METiledLayer', i, jm_getRows, [],
    [nop,
        ret(send(fld(this, f_tiledLayerP), jm_getRows, []))]).

    
jmethod('JcAllBinaryJ2METiledLayer', i, jm_setCell, [l_col, l_row, l_index],
    [nop,
        do(send(fld(this, f_tiledLayerP), jm_setCell, [l_col, l_row, l_index]))]).

    
jmethod('JcAllBinaryJ2METiledLayer', i, jm_getAnimatedTile, [l_animationTileIndex],
    [nop,
        ret(send(fld(this, f_tiledLayerP), jm_getAnimatedTile, [l_animationTileIndex]))]).

