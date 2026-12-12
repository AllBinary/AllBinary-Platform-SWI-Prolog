% Generated Code Do Not Modify

jclass('JcGeographicMapCellTypeFactory', 'JObject', [], [f_logUtil = null, f_geographicMapCellTypeArray = null], ['instance' = null], 'org.allbinary.media.graphics.geography.map', class).

jmethod('JcGeographicMapCellTypeFactory', s, jclinit, [],
    [nop,
        set(sf('JcGeographicMapCellTypeFactory', 'instance'), new('JcGeographicMapCellTypeFactory', []))]).

jmethod('JcGeographicMapCellTypeFactory', s, jnew, [],
    [ret(alloc('JcGeographicMapCellTypeFactory', jinit_JcGeographicMapCellTypeFactory, [], false))]).

jmethod('JcGeographicMapCellTypeFactory', i, jinit_JcGeographicMapCellTypeFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_geographicMapCellTypeArray), newarr([512], null))]).

    
jmethod('JcGeographicMapCellTypeFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGeographicMapCellTypeFactory', 'instance'))]).

    
jmethod('JcGeographicMapCellTypeFactory', i, jm_get, [l_type],
    [nop,
        ret(idx(fld(this, f_geographicMapCellTypeArray), l_type))]).

    
jmethod('JcGeographicMapCellTypeFactory', i, jm_getGeographicMapCellTypeArray, [],
    [nop,
        ret(fld(this, f_geographicMapCellTypeArray))]).

    
jmethod('JcGeographicMapCellTypeFactory', i, jm_getStartType, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcGeographicMapCellTypeFactory', i, jm_getEndType, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcGeographicMapCellTypeFactory', i, jm_getEmptyType, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcGeographicMapCellTypeFactory', i, jm_isPath, [l_cellType],
    [nop,
        throw(new('JcRuntimeException', []))]).

