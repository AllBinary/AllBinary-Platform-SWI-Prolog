% Generated Code Do Not Modify

jclass('JcBasicPlatormGeographicMapCellTypeFactory', 'JcGeographicMapCellTypeFactory', [], [f_enumerationUtil = null, f_BLOCK_CELL_TYPE = null, f_JUMP_THRU_CELL_TYPE = null, f_LADDER_CELL_TYPE = null, f_maxTileId = 0], [], 'org.allbinary.media.graphics.geography.map.platform', class).

jmethod('JcBasicPlatormGeographicMapCellTypeFactory', s, jclinit, [],
    [nop,
        do(scall('JcGeographicMapCellTypeFactory', jclinit, []))]).

    
jmethod('JcBasicPlatormGeographicMapCellTypeFactory', s, jnew, [l_tileTypeToTileIdsMap, l_maxTileId],
    [ret(alloc('JcBasicPlatormGeographicMapCellTypeFactory', jinit_JcBasicPlatormGeographicMapCellTypeFactory, [l_tileTypeToTileIdsMap, l_maxTileId], false))]).

jmethod('JcBasicPlatormGeographicMapCellTypeFactory', i, jinit_JcBasicPlatormGeographicMapCellTypeFactory, [l_tileTypeToTileIdsMap, l_maxTileId],
    [nop,
        do(nv(this, 'JcGeographicMapCellTypeFactory', jinit_JcGeographicMapCellTypeFactory, [])),
        set(fld(this, f_enumerationUtil), scall('JcEnumerationUtil', jm_getInstance, [])),
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        do(send(fld(this, f_logUtil), jm_putF, [fld(l_commonStrings, f_START), this, fld(l_commonStrings, f_INIT)])),
        set(fld(this, f_maxTileId), l_maxTileId),
        do(new('JcGeographicMapCellType', [0, 0])),
        local(l_BLOCK_CELL_TYPE, scall('JcBasicPlatormGeographicMapCellType', jm_createType, [1])),
        local(l_JUMP_THRU_CELL_TYPE, l_BLOCK_CELL_TYPE),
        local(l_LADDER_CELL_TYPE, l_BLOCK_CELL_TYPE),
        local(l_PLATFORM, "Platform"),
        local(l_JUMP_TRHU, "JumpThru"),
        local(l_LADDER, "Ladder"),
        local(l_enumeration, send(l_tileTypeToTileIdsMap, jm_keys, [])),
        local(l_idsWithTypeList, null),
        local(l_key, null),
        local(l_basicPlatormGeographicMapCellType, null),
        while(send(fld(this, f_enumerationUtil), jm_hasMoreElements, [l_enumeration]), [
            set(l_key, send(fld(this, f_enumerationUtil), jm_nextElement, [l_enumeration])),
            do(send(fld(this, f_logUtil), jm_putF, [l_key, this, fld(l_commonStrings, f_INIT)])),
            set(l_idsWithTypeList, send(l_tileTypeToTileIdsMap, jm_get, [l_key])),
            set(l_basicPlatormGeographicMapCellType, new('JcBasicPlatormGeographicMapCellType', [l_idsWithTypeList])),
            if(send(l_key, jm_equals, [l_PLATFORM]), [
                set(l_BLOCK_CELL_TYPE, l_basicPlatormGeographicMapCellType)], []),
            if(send(l_key, jm_equals, [l_JUMP_TRHU]), [
                set(l_JUMP_THRU_CELL_TYPE, l_basicPlatormGeographicMapCellType)], []),
            if(send(l_key, jm_equals, [l_LADDER]), [
                set(l_LADDER_CELL_TYPE, l_basicPlatormGeographicMapCellType)], [])]),
        set(fld(this, f_BLOCK_CELL_TYPE), l_BLOCK_CELL_TYPE),
        set(fld(this, f_JUMP_THRU_CELL_TYPE), l_JUMP_THRU_CELL_TYPE),
        set(fld(this, f_LADDER_CELL_TYPE), l_LADDER_CELL_TYPE),
        do(new('JcGeographicMapCellType', [bin(i, sub, fld(this, f_maxTileId), 1), 0])),
        do(new('JcGeographicMapCellType', [bin(i, sub, fld(this, f_maxTileId), 2), 0]))]).

    
jmethod('JcBasicPlatormGeographicMapCellTypeFactory', i, jm_getStartType, [],
    [nop,
        ret(bin(i, sub, fld(this, f_maxTileId), 1))]).

    
jmethod('JcBasicPlatormGeographicMapCellTypeFactory', i, jm_getEndType, [],
    [nop,
        ret(bin(i, sub, fld(this, f_maxTileId), 2))]).

    
jmethod('JcBasicPlatormGeographicMapCellTypeFactory', i, jm_getEmptyType, [],
    [nop,
        ret(0)]).

    
jmethod('JcBasicPlatormGeographicMapCellTypeFactory', i, jm_isPath, [l_cellType],
    [nop,
        if(any([and(ne(l_cellType, null), not(inst(l_cellType, 'JcGeographicMapCellType')))]), [ret(sup(this, 'JcGeographicMapCellTypeFactory', jm_isPath, [l_cellType]))], []),
        if(eq(send(l_cellType, jm_getType, []), 0), [
            ret(true)], []),
        ret(false)]).

