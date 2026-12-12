% Generated Code Do Not Modify

jclass('JcGeographicMapCellPositionFactory', 'JcGeographicMapCellPositionBaseFactory', [], [f_logUtil = null], ['hashtable' = null], 'org.allbinary.media.graphics.geography.map', class).

jmethod('JcGeographicMapCellPositionFactory', s, jclinit, [],
    [nop,
        do(scall('JcGeographicMapCellPositionBaseFactory', jclinit, [])),
        set(sf('JcGeographicMapCellPositionFactory', 'hashtable'), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashtable, []))]).

jmethod('JcGeographicMapCellPositionFactory', s, jnew, [],
    [ret(alloc('JcGeographicMapCellPositionFactory', jinit_JcGeographicMapCellPositionFactory, [], false))]).

jmethod('JcGeographicMapCellPositionFactory', i, jinit_JcGeographicMapCellPositionFactory, [],
    [do(nv(this, 'JcGeographicMapCellPositionBaseFactory', jinit_JcGeographicMapCellPositionBaseFactory, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcGeographicMapCellPositionFactory', i, jm_getInstance, [l_geographicMapInterface],
    [nop,
        if(any([and(ne(l_geographicMapInterface, null), not(inst(l_geographicMapInterface, 'JcBasicGeographicMap')))]), [ret(sup(this, 'JcGeographicMapCellPositionBaseFactory', jm_getInstance, [l_geographicMapInterface]))], []),
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        local(l_allBinaryTiledLayer, send(l_geographicMapInterface, jm_getAllBinaryTiledLayer, [])),
        local(l_geographicMapCellPositionFactoryCanBeNull, send(sf('JcGeographicMapCellPositionFactory', 'hashtable'), jm_get, [send(l_allBinaryTiledLayer, jm_getDataId, [])])),
        if(eq(l_geographicMapCellPositionFactoryCanBeNull, null), [
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["Creating GeographicMapCellPositionFactory for TileLayer: "]), jm_appendint, [send(send(l_allBinaryTiledLayer, jm_getDataId, []), jm_intValue, [])]), jm_toString, []), this, fld(l_commonStrings, f_GET_INSTANCE)])),
            set(l_geographicMapCellPositionFactoryCanBeNull, new('JcBasicGeographicMapCellPositionFactory', [l_geographicMapInterface])),
            do(send(sf('JcGeographicMapCellPositionFactory', 'hashtable'), jm_put, [send(l_allBinaryTiledLayer, jm_getDataId, []), l_geographicMapCellPositionFactoryCanBeNull])),
            ret(l_geographicMapCellPositionFactoryCanBeNull)], [
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["Reusing GeographicMapCellPositionFactory for TileLayer: "]), jm_appendint, [send(send(l_allBinaryTiledLayer, jm_getDataId, []), jm_intValue, [])]), jm_toString, []), this, fld(l_commonStrings, f_GET_INSTANCE)])),
            ret(l_geographicMapCellPositionFactoryCanBeNull)])]).

    
jmethod('JcGeographicMapCellPositionFactory', s, jm_getHashtable, [],
    [nop,
        ret(sf('JcGeographicMapCellPositionFactory', 'hashtable'))]).

