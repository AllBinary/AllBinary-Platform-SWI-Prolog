% Generated Code Do Not Modify

jclass('JcFakeLayerManager', 'JcAllBinaryGameLayerManager', ['JcGeographicMapCompositeInterface'], [f_geographicMapInterfaceArray = null, f_cachedGeographicMapCellTypes = null], [], 'org.allbinary.game.layer', class).

jmethod('JcFakeLayerManager', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryGameLayerManager', jclinit, []))]).

    
jmethod('JcFakeLayerManager', s, jnew, [l_gameInfo],
    [ret(alloc('JcFakeLayerManager', jinit_JcFakeLayerManager, [l_gameInfo], false))]).

jmethod('JcFakeLayerManager', i, jinit_JcFakeLayerManager, [l_gameInfo],
    [nop,
        do(nv(this, 'JcAllBinaryGameLayerManager', jinit_JcAllBinaryGameLayerManager, [fld(scall('JcBasicColorFactory', jm_getInstance, []), f_BLACK), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_WHITE), l_gameInfo])),
        set(fld(this, f_geographicMapInterfaceArray), sf('JcBasicGeographicMap', 'NULL_BASIC_GEOGRAPHIC_MAP_ARRAY')),
        set(fld(this, f_cachedGeographicMapCellTypes), sf('JcGeographicMapCellType', 'NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY'))]).

    
jmethod('JcFakeLayerManager', i, jm_getGeographicMapInterface, [],
    [nop,
        ret(fld(this, f_geographicMapInterfaceArray))]).

    
jmethod('JcFakeLayerManager', i, jm_setGeographicMapInterface, [l_geographicMapInterfaceArray],
    [nop,
        set(fld(this, f_geographicMapInterfaceArray), l_geographicMapInterfaceArray),
        set(fld(this, f_cachedGeographicMapCellTypes), newarr([alen(fld(this, f_geographicMapInterfaceArray))], null))]).

    
jmethod('JcFakeLayerManager', i, jm_geographicMapCellTypeArray, [],
    [nop,
        ret(fld(this, f_cachedGeographicMapCellTypes))]).

