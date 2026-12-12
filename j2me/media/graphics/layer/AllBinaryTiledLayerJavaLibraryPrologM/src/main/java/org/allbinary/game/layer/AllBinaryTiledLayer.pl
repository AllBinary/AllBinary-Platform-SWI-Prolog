% Generated Code Do Not Modify

jclass('JcAllBinaryTiledLayer', 'JcLayer', ['JcNamedInterface', 'JcPaintableInterface'], [f_cellWidth = 0, f_cellHeight = 0, f_halfWidth = 0, f_halfHeight = 0, f_halfCellWidth = 0, f_halfCellHeight = 0, f_dataId = null], [], 'org.allbinary.game.layer', class).

jmethod('JcAllBinaryTiledLayer', s, jclinit, [],
    [nop,
        do(scall('JcLayer', jclinit, []))]).

    
jmethod('JcAllBinaryTiledLayer', s, jnew, [l_dataId, l_width, l_height, l_cellWidth, l_cellHeight],
    [ret(alloc('JcAllBinaryTiledLayer', jinit_JcAllBinaryTiledLayer, [l_dataId, l_width, l_height, l_cellWidth, l_cellHeight], false))]).

jmethod('JcAllBinaryTiledLayer', i, jinit_JcAllBinaryTiledLayer, [l_dataId, l_width, l_height, l_cellWidth, l_cellHeight],
    [nop,
        do(nv(this, 'JcLayer', jinit_JcLayer, [0, 0])),
        set(fld(this, f_dataId), l_dataId),
        do(send(this, jm_setLayerWidth, [l_width])),
        do(send(this, jm_setLayerHeight, [l_height])),
        do(sup(this, 'JcLayer', jm_setPosition, [0, 0, 0])),
        set(fld(this, f_cellWidth), l_cellWidth),
        set(fld(this, f_cellHeight), l_cellHeight),
        set(fld(this, f_halfWidth), bin(i, shr, send(this, jm_getWidth, []), 1)),
        set(fld(this, f_halfHeight), bin(i, shr, send(this, jm_getHeight, []), 1)),
        set(fld(this, f_halfCellWidth), bin(i, shr, l_cellWidth, 1)),
        set(fld(this, f_halfCellHeight), bin(i, shr, l_cellHeight, 1))]).

    
jmethod('JcAllBinaryTiledLayer', i, jm_setCells, [l_mapTwoDArray],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["Start: r: "])),
        do(send(l_stringBuffer, jm_appendint, [alen(l_mapTwoDArray)])),
        do(send(l_stringBuffer, jm_append, [" c: "])),
        do(send(l_stringBuffer, jm_appendint, [alen(idx(l_mapTwoDArray, 0))])),
        do(send(l_stringBuffer, jm_append, [" rows: "])),
        do(send(l_stringBuffer, jm_appendint, [send(this, jm_getRows, [])])),
        do(send(l_stringBuffer, jm_append, [" columns: "])),
        do(send(l_stringBuffer, jm_appendint, [send(this, jm_getColumns, [])])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "setCells"])),
        local(l_rows, send(this, jm_getRows, [])),
        local(l_columns, send(this, jm_getColumns, [])),
        for([local(l_col, 0)], cmp(lt, l_col, l_columns), [do(pre(l_col, i, 1))], [
            for([local(l_row, 0)], cmp(lt, l_row, l_rows), [do(pre(l_row, i, 1))], [
                do(send(this, jm_setCell, [l_col, l_row, idx(idx(l_mapTwoDArray, l_row), l_col)]))])])]).

    
jmethod('JcAllBinaryTiledLayer', i, jm_updateCells, [l_mapTwoDArray, l_fromTileId, l_toTileId],
    [nop,
        local(l_rows, send(this, jm_getRows, [])),
        local(l_columns, send(this, jm_getColumns, [])),
        for([local(l_col, 0)], cmp(lt, l_col, l_columns), [do(pre(l_col, i, 1))], [
            for([local(l_row, 0)], cmp(lt, l_row, l_rows), [do(pre(l_row, i, 1))], [
                if(eq(l_fromTileId, idx(idx(l_mapTwoDArray, l_row), l_col)), [
                    set(idx(idx(l_mapTwoDArray, l_row), l_col), l_toTileId),
                    do(send(this, jm_setCell, [l_col, l_row, idx(idx(l_mapTwoDArray, l_row), l_col)]))], [])])])]).

    
jmethod('JcAllBinaryTiledLayer', i, jm_getName, [],
    [nop,
        ret(send(send(this, jm_getClass, []), jm_getName, []))]).

    
jmethod('JcAllBinaryTiledLayer', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcLayer', jm_paint, [l_graphics]))], [])]).

    
jmethod('JcAllBinaryTiledLayer', i, jm_paintThreed, [l_graphics],
    [nop]).

    
jmethod('JcAllBinaryTiledLayer', i, jm_getX2, [],
    [nop,
        ret(bin(i, add, fld(this, f_x), send(this, jm_getWidth, [])))]).

    
jmethod('JcAllBinaryTiledLayer', i, jm_getY2, [],
    [nop,
        ret(bin(i, add, fld(this, f_y), send(this, jm_getHeight, [])))]).

    
jmethod('JcAllBinaryTiledLayer', i, jm_getZ2, [],
    [nop,
        ret(conv(i, bin(l, add, fld(this, f_z), send(this, jm_getDepth, []))))]).

    
jmethod('JcAllBinaryTiledLayer', i, jm_getCellWidth, [],
    [nop,
        ret(fld(this, f_cellWidth))]).

    
jmethod('JcAllBinaryTiledLayer', i, jm_getCellHeight, [],
    [nop,
        ret(fld(this, f_cellHeight))]).

    
jmethod('JcAllBinaryTiledLayer', i, jm_getCell, [l_col, l_row],
    [nop,
        ret(neg(i, 1))]).

    
jmethod('JcAllBinaryTiledLayer', i, jm_getColumns, [],
    [nop,
        ret(neg(i, 1))]).

    
jmethod('JcAllBinaryTiledLayer', i, jm_getRows, [],
    [nop,
        ret(neg(i, 1))]).

    
jmethod('JcAllBinaryTiledLayer', i, jm_setCell, [l_col, l_row, l_tileIndex],
    [nop]).

    
jmethod('JcAllBinaryTiledLayer', i, jm_getHalfWidth, [],
    [nop,
        ret(fld(this, f_halfWidth))]).

    
jmethod('JcAllBinaryTiledLayer', i, jm_getHalfHeight, [],
    [nop,
        ret(fld(this, f_halfHeight))]).

    
jmethod('JcAllBinaryTiledLayer', i, jm_getDataId, [],
    [nop,
        ret(fld(this, f_dataId))]).

    
jmethod('JcAllBinaryTiledLayer', i, jm_getHalfCellWidth, [],
    [nop,
        ret(fld(this, f_halfCellWidth))]).

    
jmethod('JcAllBinaryTiledLayer', i, jm_getHalfCellHeight, [],
    [nop,
        ret(fld(this, f_halfCellHeight))]).

    
jmethod('JcAllBinaryTiledLayer', i, jm_isOnTileLayer, [l_column, l_row],
    [nop,
        if(and(and(and(cmp(gt, send(this, jm_getColumns, []), l_column), cmp(gt, send(this, jm_getRows, []), l_row)), cmp(ge, l_row, 0)), cmp(ge, l_column, 0)), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcAllBinaryTiledLayer', i, jm_getAnimatedTile, [l_animationTileIndex],
    [nop,
        ret(l_animationTileIndex)]).

