% Generated Code Do Not Modify

jclass('JcStaticPathGenerator', 'JObject', ['JcPathGeneratorInterface'], [f_logUtil = null, f_basicArrayListUtil = null], [], 'org.allbinary.media.graphics.geography.pathfinding', class).

jmethod('JcStaticPathGenerator', s, jclinit, [],
    [nop]).

    
jmethod('JcStaticPathGenerator', s, jnew, [],
    [ret(alloc('JcStaticPathGenerator', jinit_JcStaticPathGenerator, [], false))]).

jmethod('JcStaticPathGenerator', i, jinit_JcStaticPathGenerator, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_basicArrayListUtil), scall('JcBasicArrayListUtil', jm_getInstance, [])),
        do(scall('JcPreLogUtil', jm_put, ["Using Static Path Finding", this, fld(scall('JcCommonStrings', jm_getInstance, []), f_CONSTRUCTOR)]))]).

    
jmethod('JcStaticPathGenerator', i, jm_init, [l_geographicMapInterface, l_totalPaths],
    [nop]).

    
jmethod('JcStaticPathGenerator', i, jm_getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList, [l_geographicMapCellPositionFactory, l_pathList],
    [nop,
        local(l_list, new('JcBasicArrayListD', [])),
        local(l_size, send(l_pathList, jm_size, [])),
        local(l_basicGeographicMapCellPosition, null),
        local(l_geographicMapCellPosition, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_basicGeographicMapCellPosition, send(l_pathList, jm_get, [l_index])),
            set(l_geographicMapCellPosition, send(l_geographicMapCellPositionFactory, jm_getAt, [send(l_basicGeographicMapCellPosition, jm_getColumn, []), send(l_basicGeographicMapCellPosition, jm_getRow, [])])),
            do(send(l_list, jm_add, [l_geographicMapCellPosition]))]),
        ret(l_list)]).

    
jmethod('JcStaticPathGenerator', i, jm_createList, [l_geographicMapInterface, l_geographicMapCellHistory, l_pathFindingInfo, l_totalPaths],
    [nop,
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        try([
            local(l_pathCacheFactory, scall('JcPathCacheFactory', jm_getInstance, [])),
            local(l_mapIdInteger, send(send(l_geographicMapInterface, jm_getAllBinaryTiledLayer, []), jm_getDataId, [])),
            local(l_list, send(l_pathCacheFactory, jm_getOrCreate, [l_mapIdInteger])),
            if(eq(l_list, send(fld(this, f_basicArrayListUtil), jm_getImmutableInstance, [])), [
                set(l_list, new('JcBasicArrayListD', [])),
                local(l_smallIntegerSingletonFactory, scall('JcSmallIntegerSingletonFactory', jm_getInstance, [])),
                local(l_geographicMapCellPositionFactory, send(l_geographicMapInterface, jm_getGeographicMapCellPositionFactory, [])),
                local(l_id, bin(i, add, fld(scall('JcPathData', jm_getInstance, []), f_OFFSET), send(l_mapIdInteger, jm_intValue, []))),
                local(l_basicList, send(l_pathCacheFactory, jm_getOrCreate, [send(l_smallIntegerSingletonFactory, jm_getAt, [l_id])])),
                local(l_size, send(l_basicList, jm_size, [])),
                local(l_pathList, null),
                for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                    set(l_pathList, send(this, jm_getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList, [l_geographicMapCellPositionFactory, send(l_basicList, jm_get, [l_index])])),
                    do(send(l_list, jm_add, [l_pathList]))]),
                do(send(l_pathCacheFactory, jm_add, [l_mapIdInteger, l_list])),
                do(send(l_pathCacheFactory, jm_remove, [send(l_smallIntegerSingletonFactory, jm_getAt, [l_id])]))], []),
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["Using Cached Path(s): "]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_list])]), jm_toString, []), this, fld(l_commonStrings, f_GET_INSTANCE)])),
            ret(l_list)], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_GET_INSTANCE), l_e])),
            ret(new('JcBasicArrayListD', []))])], none)]).

