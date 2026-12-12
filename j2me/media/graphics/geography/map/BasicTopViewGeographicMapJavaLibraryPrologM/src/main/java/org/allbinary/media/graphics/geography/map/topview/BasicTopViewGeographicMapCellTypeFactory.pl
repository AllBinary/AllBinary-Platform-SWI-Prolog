% Generated Code Do Not Modify

jclass('JcBasicTopViewGeographicMapCellTypeFactory', 'JcGeographicMapCellTypeFactory', [], [f_BLOCK_CELL_TYPE = null, f_OFF_MAP_CELL_TYPE = null, f_FLOOR_CELL_TYPE = null, f_DOOR_CELL_TYPE = null, f_STAIRS_UP_CELL_TYPE = null, f_STAIRS_DOWN_CELL_TYPE = null, f_OTHER_CELL_TYPE = null, f_maxTileId = 0], [], 'org.allbinary.media.graphics.geography.map.topview', class).

jmethod('JcBasicTopViewGeographicMapCellTypeFactory', s, jclinit, [],
    [nop,
        do(scall('JcGeographicMapCellTypeFactory', jclinit, []))]).

    
jmethod('JcBasicTopViewGeographicMapCellTypeFactory', s, jnew, [l_tileTypeToTileIdsMap, l_maxTileId],
    [ret(alloc('JcBasicTopViewGeographicMapCellTypeFactory', jinit_JcBasicTopViewGeographicMapCellTypeFactory, [l_tileTypeToTileIdsMap, l_maxTileId], false))]).

jmethod('JcBasicTopViewGeographicMapCellTypeFactory', i, jinit_JcBasicTopViewGeographicMapCellTypeFactory, [l_tileTypeToTileIdsMap, l_maxTileId],
    [nop,
        do(nv(this, 'JcGeographicMapCellTypeFactory', jinit_JcGeographicMapCellTypeFactory, [])),
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        do(send(fld(this, f_logUtil), jm_putF, [fld(l_commonStrings, f_START), this, fld(l_commonStrings, f_CONSTRUCTOR)])),
        set(fld(this, f_maxTileId), l_maxTileId),
        local(l_basicTopViewGeographicMapStrings, scall('JcBasicTopViewGeographicMapStrings', jm_getInstance, [])),
        local(l_geographicMapCellTypeFactory, scall('JcGeographicMapCellTypeFactory', jm_getInstance, [])),
        local(l_geographicMapCellTypeArray, send(l_geographicMapCellTypeFactory, jm_getGeographicMapCellTypeArray, [])),
        local(l_type, 0),
        if(eq(idx(l_geographicMapCellTypeArray, l_type), null), [
            do(new('JcRaceTrackGeographicMapCellType', [fld(scall('JcCommonStrings', jm_getInstance, []), f_UNKNOWN), l_type, 999, 0]))], []),
        local(l_BLOCK_CELL_TYPE, scall('JcBasicTopViewGeographicMapCellType', jm_createType, [fld(l_basicTopViewGeographicMapStrings, f_DEFAULT), 1, 1])),
        local(l_OFF_MAP_CELL_TYPE, l_BLOCK_CELL_TYPE),
        local(l_FLOOR_CELL_TYPE, l_BLOCK_CELL_TYPE),
        local(l_DOOR_CELL_TYPE, l_BLOCK_CELL_TYPE),
        local(l_STAIRS_UP_CELL_TYPE, l_BLOCK_CELL_TYPE),
        local(l_STAIRS_DOWN_CELL_TYPE, l_BLOCK_CELL_TYPE),
        local(l_OTHER_CELL_TYPE, l_BLOCK_CELL_TYPE),
        local(l_keyArray, send(scall('JcHashtableUtil', jm_getInstance, []), jm_getKeysAsArray, [l_tileTypeToTileIdsMap])),
        local(l_size, alen(l_keyArray)),
        local(l_idsWithTypeList, null),
        local(l_key, null),
        local(l_basicPlatormGeographicMapCellType, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_key, idx(l_keyArray, l_index)),
            set(l_idsWithTypeList, send(l_tileTypeToTileIdsMap, jm_get, [l_key])),
            if(send(l_key, jm_equals, [fld(l_basicTopViewGeographicMapStrings, f_WALL)]), [
                set(l_basicPlatormGeographicMapCellType, new('JcBasicTopViewGeographicMapCellType', [fld(l_basicTopViewGeographicMapStrings, f_WALL), l_idsWithTypeList, 1000])),
                set(l_BLOCK_CELL_TYPE, l_basicPlatormGeographicMapCellType)], [
                if(send(l_key, jm_equals, [fld(l_basicTopViewGeographicMapStrings, f_OFF_MAP)]), [
                set(l_basicPlatormGeographicMapCellType, new('JcBasicTopViewGeographicMapCellType', [fld(l_basicTopViewGeographicMapStrings, f_OFF_MAP), l_idsWithTypeList, 1001])),
                set(l_OFF_MAP_CELL_TYPE, l_basicPlatormGeographicMapCellType)], [
                if(send(l_key, jm_equals, [fld(l_basicTopViewGeographicMapStrings, f_FLOOR)]), [
                set(l_basicPlatormGeographicMapCellType, new('JcBasicTopViewGeographicMapCellType', [fld(l_basicTopViewGeographicMapStrings, f_FLOOR), l_idsWithTypeList, 1])),
                set(l_FLOOR_CELL_TYPE, l_basicPlatormGeographicMapCellType)], [
                if(send(l_key, jm_equals, [fld(l_basicTopViewGeographicMapStrings, f_DOOR)]), [
                set(l_basicPlatormGeographicMapCellType, new('JcBasicTopViewGeographicMapCellType', [fld(l_basicTopViewGeographicMapStrings, f_DOOR), l_idsWithTypeList, 1])),
                set(l_DOOR_CELL_TYPE, l_basicPlatormGeographicMapCellType)], [
                if(send(l_key, jm_equals, [fld(l_basicTopViewGeographicMapStrings, f_STAIRS_UP)]), [
                set(l_basicPlatormGeographicMapCellType, new('JcBasicTopViewGeographicMapCellType', [fld(l_basicTopViewGeographicMapStrings, f_STAIRS_UP), l_idsWithTypeList, 1])),
                set(l_STAIRS_UP_CELL_TYPE, l_basicPlatormGeographicMapCellType)], [
                if(send(l_key, jm_equals, [fld(l_basicTopViewGeographicMapStrings, f_STAIRS_DOWN)]), [
                set(l_basicPlatormGeographicMapCellType, new('JcBasicTopViewGeographicMapCellType', [fld(l_basicTopViewGeographicMapStrings, f_STAIRS_DOWN), l_idsWithTypeList, 1])),
                set(l_STAIRS_DOWN_CELL_TYPE, l_basicPlatormGeographicMapCellType)], [
                if(send(l_key, jm_equals, [fld(l_basicTopViewGeographicMapStrings, f_OTHER)]), [
                set(l_basicPlatormGeographicMapCellType, new('JcBasicTopViewGeographicMapCellType', [fld(l_basicTopViewGeographicMapStrings, f_OTHER), l_idsWithTypeList, 1])),
                set(l_OTHER_CELL_TYPE, l_basicPlatormGeographicMapCellType)], [])])])])])])])]),
        set(fld(this, f_BLOCK_CELL_TYPE), l_BLOCK_CELL_TYPE),
        set(fld(this, f_OFF_MAP_CELL_TYPE), l_OFF_MAP_CELL_TYPE),
        set(fld(this, f_FLOOR_CELL_TYPE), l_FLOOR_CELL_TYPE),
        set(fld(this, f_DOOR_CELL_TYPE), l_DOOR_CELL_TYPE),
        set(fld(this, f_STAIRS_UP_CELL_TYPE), l_STAIRS_UP_CELL_TYPE),
        set(fld(this, f_STAIRS_DOWN_CELL_TYPE), l_STAIRS_DOWN_CELL_TYPE),
        set(fld(this, f_OTHER_CELL_TYPE), l_OTHER_CELL_TYPE),
        set(l_type, bin(i, sub, fld(this, f_maxTileId), 1)),
        if(eq(idx(l_geographicMapCellTypeArray, l_type), null), [
            do(new('JcRaceTrackGeographicMapCellType', [fld(l_commonStrings, f_START), l_type, 1, 0]))], []),
        set(l_type, bin(i, sub, fld(this, f_maxTileId), 2)),
        if(eq(idx(l_geographicMapCellTypeArray, l_type), null), [
            do(new('JcRaceTrackGeographicMapCellType', [fld(l_commonStrings, f_START), l_type, 1, 0]))], [])]).

    
jmethod('JcBasicTopViewGeographicMapCellTypeFactory', i, jm_getStartType, [],
    [nop,
        ret(bin(i, sub, fld(this, f_maxTileId), 1))]).

    
jmethod('JcBasicTopViewGeographicMapCellTypeFactory', i, jm_getEndType, [],
    [nop,
        ret(bin(i, sub, fld(this, f_maxTileId), 2))]).

    
jmethod('JcBasicTopViewGeographicMapCellTypeFactory', i, jm_getEmptyType, [],
    [nop,
        ret(idx(send(fld(this, f_FLOOR_CELL_TYPE), jm_getTypes, []), 0))]).

    
jmethod('JcBasicTopViewGeographicMapCellTypeFactory', i, jm_isPath, [l_cellType],
    [nop,
        if(any([and(ne(l_cellType, null), not(inst(l_cellType, 'JcGeographicMapCellType')))]), [ret(sup(this, 'JcGeographicMapCellTypeFactory', jm_isPath, [l_cellType]))], []),
        if(send(fld(this, f_FLOOR_CELL_TYPE), jm_isType, [l_cellType]), [
            ret(true)], []),
        ret(false)]).

    
jmethod('JcBasicTopViewGeographicMapCellTypeFactory', i, jm_toString, [],
    [nop,
        ret(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(new('JcStringMaker', []), jm_append, ["key: WALL/BLOCK_CELL_TYPE: "]), jm_append, [send(fld(this, f_BLOCK_CELL_TYPE), jm_toString, [])]), jm_append, ["key: FLOOR_CELL_TYPE: "]), jm_append, [send(fld(this, f_FLOOR_CELL_TYPE), jm_toString, [])]), jm_append, ["key: OTHER_CELL_TYPE: "]), jm_append, [send(fld(this, f_OTHER_CELL_TYPE), jm_toString, [])]), jm_append, ["key: OFF_MAP_CELL_TYPE: "]), jm_append, [send(fld(this, f_OFF_MAP_CELL_TYPE), jm_toString, [])]), jm_append, ["key: DOOR_CELL_TYPE: "]), jm_append, [send(fld(this, f_DOOR_CELL_TYPE), jm_toString, [])]), jm_append, ["key: STAIRS_DOWN_CELL_TYPE: "]), jm_append, [send(fld(this, f_STAIRS_DOWN_CELL_TYPE), jm_toString, [])]), jm_append, ["key: STAIRS_UP_CELL_TYPE: "]), jm_append, [send(fld(this, f_STAIRS_UP_CELL_TYPE), jm_toString, [])]), jm_toString, []))]).

