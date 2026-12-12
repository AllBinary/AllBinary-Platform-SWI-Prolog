% Generated Code Do Not Modify

jclass('JcGeographicMapCellType', 'JObject', [], [f_logUtil = null, f_type = 0], ['NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY' = null, 'NULL_GEOGRAPHIC_MAP_CELL_TYPE' = null], 'org.allbinary.media.graphics.geography.map', class).

jmethod('JcGeographicMapCellType', s, jclinit, [],
    [nop,
        set(sf('JcGeographicMapCellType', 'NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY'), newarr([0], null)),
        set(sf('JcGeographicMapCellType', 'NULL_GEOGRAPHIC_MAP_CELL_TYPE'), new('JcGeographicMapCellType', [sf('JcInteger', 'MIN_VALUE'), 0]))]).

    
jmethod('JcGeographicMapCellType', s, jnew, [l_type, l_reset],
    [ret(alloc('JcGeographicMapCellType', jinit_JcGeographicMapCellType, [l_type, l_reset], false))]).

jmethod('JcGeographicMapCellType', i, jinit_JcGeographicMapCellType, [l_type, l_reset],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_type), l_type),
        if(ne(l_type, sf('JcInteger', 'MIN_VALUE')), [
            local(l_geographicMapCellTypeFactory, scall('JcGeographicMapCellTypeFactory', jm_getInstance, [])),
            local(l_geographicMapCellTypeArray, send(l_geographicMapCellTypeFactory, jm_getGeographicMapCellTypeArray, [])),
            if(or(eq(idx(l_geographicMapCellTypeArray, l_type), null), eq(l_reset, 1)), [
                set(idx(l_geographicMapCellTypeArray, l_type), this)], [
                if(ne(l_reset, neg(i, 1)), [
                    throw(new('JcRuntimeException', []))], [])])], [])]).

    
jmethod('JcGeographicMapCellType', i, jm_getType, [],
    [nop,
        ret(fld(this, f_type))]).

    
jmethod('JcGeographicMapCellType', i, jm_toString, [],
    [nop,
        ret(send(send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_getAt, [fld(this, f_type)]), jm_toString, []))]).

