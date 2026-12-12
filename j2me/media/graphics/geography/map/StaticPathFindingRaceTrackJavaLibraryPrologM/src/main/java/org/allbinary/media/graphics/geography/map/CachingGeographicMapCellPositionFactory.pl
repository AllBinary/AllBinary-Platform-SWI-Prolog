% Generated Code Do Not Modify

jclass('JcCachingGeographicMapCellPositionFactory', 'JcBasicGeographicMapCellPositionFactory', [], [], [], 'org.allbinary.media.graphics.geography.map', class).

jmethod('JcCachingGeographicMapCellPositionFactory', s, jclinit, [],
    [nop,
        do(scall('JcBasicGeographicMapCellPositionFactory', jclinit, []))]).

    
jmethod('JcCachingGeographicMapCellPositionFactory', s, jnew, [l_geographicMapInterface],
    [ret(alloc('JcCachingGeographicMapCellPositionFactory', jinit_JcCachingGeographicMapCellPositionFactory, [l_geographicMapInterface], false))]).

jmethod('JcCachingGeographicMapCellPositionFactory', i, jinit_JcCachingGeographicMapCellPositionFactory, [l_geographicMapInterface],
    [nop,
        do(nv(this, 'JcBasicGeographicMapCellPositionFactory', jinit_JcBasicGeographicMapCellPositionFactory, [l_geographicMapInterface]))]).

    
jmethod('JcCachingGeographicMapCellPositionFactory', i, jm_createInstance, [l_i_column, l_i_row, l_width, l_height],
    [nop,
        local(l_hashtable, scall('JcGeographicMapCellPositionFactory', jm_getHashtable, [])),
        local(l_cellPositionKey, scall('JcCellPosition', jm_toStringColRow, [l_i_column, l_i_row])),
        local(l_cellPositionCanBeNull, send(l_hashtable, jm_get, [l_cellPositionKey])),
        if(eq(l_cellPositionCanBeNull, null), [
            set(l_cellPositionCanBeNull, send(fld(this, f_geographicMapCellPositionFactoryInterface), jm_getInstance, [fld(this, f_geographicMapInterface), l_i_column, l_i_row, send(this, jm_getColumns, []), send(this, jm_getRows, []), l_width, l_height])),
            set(idx(idx(fld(this, f_geographicMapCellPositionArray), l_i_row), l_i_column), l_cellPositionCanBeNull),
            do(send(l_hashtable, jm_put, [l_cellPositionKey, l_cellPositionCanBeNull]))], []),
        ret(l_cellPositionCanBeNull)]).

