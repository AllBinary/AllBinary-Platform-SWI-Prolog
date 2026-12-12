% Generated Code Do Not Modify

jclass('JcBasicPlatormGeographicMapCellType', 'JObject', [], [f_types = null], [], 'org.allbinary.media.graphics.geography.map.platform', class).

jmethod('JcBasicPlatormGeographicMapCellType', s, jclinit, [],
    [nop]).

    
jmethod('JcBasicPlatormGeographicMapCellType', s, jm_createType, [l_type],
    [nop,
        local(l_types, new('JcBasicArrayListS', [1])),
        do(send(l_types, jm_add, [send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_getAt, [l_type])])),
        local(l_basicPlatormGeographicMapCellType, new('JcBasicPlatormGeographicMapCellType', [l_types])),
        ret(l_basicPlatormGeographicMapCellType)]).

    
jmethod('JcBasicPlatormGeographicMapCellType', s, jnew, [l_types],
    [ret(alloc('JcBasicPlatormGeographicMapCellType', jinit_JcBasicPlatormGeographicMapCellType, [l_types], false))]).

jmethod('JcBasicPlatormGeographicMapCellType', i, jinit_JcBasicPlatormGeographicMapCellType, [l_types],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        local(l_size, send(l_types, jm_size, [])),
        local(l_typeArray, newarr([l_size], 0)),
        local(l_typeAsInteger, null),
        local(l_type, 0),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_typeAsInteger, send(l_types, jm_get, [l_index])),
            set(l_type, send(l_typeAsInteger, jm_intValue, [])),
            do(new('JcGeographicMapCellType', [l_type, 0])),
            set(idx(l_typeArray, l_index), l_type)]),
        set(fld(this, f_types), l_typeArray)]).

    
jmethod('JcBasicPlatormGeographicMapCellType', i, jm_isType, [l_type],
    [nop,
        ret(send(this, jm_hasType, [send(l_type, jm_getType, [])]))]).

    
jmethod('JcBasicPlatormGeographicMapCellType', i, jm_hasType, [l_type],
    [nop,
        local(l_size, alen(fld(this, f_types))),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            if(eq(idx(fld(this, f_types), l_index), l_type), [
                ret(true)], [])]),
        ret(false)]).

