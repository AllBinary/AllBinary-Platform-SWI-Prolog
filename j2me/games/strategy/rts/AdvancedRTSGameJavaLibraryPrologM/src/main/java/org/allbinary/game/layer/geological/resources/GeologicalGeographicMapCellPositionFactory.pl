% Generated Code Do Not Modify

jclass('JcGeologicalGeographicMapCellPositionFactory', 'JObject', ['JcGeographicMapCellPositionFactoryInterface'], [f_resourcePerMapCellType = null], [], 'org.allbinary.game.layer.geological.resources', class).

jmethod('JcGeologicalGeographicMapCellPositionFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcGeologicalGeographicMapCellPositionFactory', s, jnew, [l_resourcePerMapCellType],
    [ret(alloc('JcGeologicalGeographicMapCellPositionFactory', jinit_JcGeologicalGeographicMapCellPositionFactory, [l_resourcePerMapCellType], false))]).

jmethod('JcGeologicalGeographicMapCellPositionFactory', i, jinit_JcGeologicalGeographicMapCellPositionFactory, [l_resourcePerMapCellType],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_resourcePerMapCellType), l_resourcePerMapCellType)]).

    
jmethod('JcGeologicalGeographicMapCellPositionFactory', i, jm_getInstance, [l_geographicMapInterface, l_i_column, l_i_row, l_columns, l_rows, l_width, l_height],
    [nop,
        local(l_tiledLayer, send(l_geographicMapInterface, jm_getAllBinaryTiledLayer, [])),
        local(l_resources, bin(i, add, idx(fld(this, f_resourcePerMapCellType), send(l_tiledLayer, jm_getCell, [l_i_column, l_i_row])), send(scall('JcMyRandomFactory', jm_getInstance, []), jm_getAbsoluteNextInt, [1000]))),
        ret(new('JcGeologicalGeographicMapCellPosition', [l_i_column, l_i_row, l_columns, l_rows, l_width, l_height, new('JcGeologicalResource', [l_resources])]))]).

