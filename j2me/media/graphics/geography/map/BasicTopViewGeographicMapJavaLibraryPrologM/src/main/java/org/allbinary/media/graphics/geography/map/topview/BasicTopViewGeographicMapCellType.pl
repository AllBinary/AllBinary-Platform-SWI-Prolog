% Generated Code Do Not Modify

jclass('JcBasicTopViewGeographicMapCellType', 'JObject', [], [f_logUtil = null, f_name = null, f_cost = 0, f_types = null], [], 'org.allbinary.media.graphics.geography.map.topview', class).

jmethod('JcBasicTopViewGeographicMapCellType', s, jclinit, [],
    [nop]).

    
jmethod('JcBasicTopViewGeographicMapCellType', s, jm_createType, [l_name, l_type, l_cost],
    [nop,
        local(l_types, new('JcBasicArrayListS', [1])),
        do(send(l_types, jm_add, [l_type])),
        ret(new('JcBasicTopViewGeographicMapCellType', [l_name, l_types, l_cost]))]).

    
jmethod('JcBasicTopViewGeographicMapCellType', s, jnew, [l_name, l_types, l_cost],
    [ret(alloc('JcBasicTopViewGeographicMapCellType', jinit_JcBasicTopViewGeographicMapCellType, [l_name, l_types, l_cost], false))]).

jmethod('JcBasicTopViewGeographicMapCellType', i, jinit_JcBasicTopViewGeographicMapCellType, [l_name, l_types, l_cost],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        local(l_size, send(l_types, jm_size, [])),
        local(l_typeArray, newarr([l_size], 0)),
        local(l_typeAsInteger, null),
        local(l_type, 0),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_typeAsInteger, send(l_types, jm_get, [l_index])),
            set(l_type, send(l_typeAsInteger, jm_intValue, [])),
            if(eq(idx(send(scall('JcGeographicMapCellTypeFactory', jm_getInstance, []), jm_getGeographicMapCellTypeArray, []), l_type), null), [
                do(new('JcRaceTrackGeographicMapCellType', [l_name, l_type, l_cost, 0]))], []),
            set(idx(l_typeArray, l_index), l_type)]),
        set(fld(this, f_name), l_name),
        set(fld(this, f_cost), l_cost),
        set(fld(this, f_types), l_typeArray)]).

    
jmethod('JcBasicTopViewGeographicMapCellType', i, jm_isType, [l_type],
    [nop,
        ret(send(this, jm_hasType, [send(l_type, jm_getType, [])]))]).

    
jmethod('JcBasicTopViewGeographicMapCellType', i, jm_hasType, [l_type],
    [nop,
        local(l_size, alen(fld(this, f_types))),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            if(eq(idx(fld(this, f_types), l_index), l_type), [
                ret(true)], [])]),
        ret(false)]).

    
jmethod('JcBasicTopViewGeographicMapCellType', i, jm_getTypes, [],
    [nop,
        ret(fld(this, f_types))]).

    
jmethod('JcBasicTopViewGeographicMapCellType', i, jm_toString, [],
    [nop,
        local(l_stringMaker, new('JcStringMaker', [])),
        local(l_size, alen(fld(this, f_types))),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            do(send(send(l_stringMaker, jm_appendint, [idx(fld(this, f_types), l_index)]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_COMMA)]))]),
        ret(send(l_stringMaker, jm_toString, []))]).

