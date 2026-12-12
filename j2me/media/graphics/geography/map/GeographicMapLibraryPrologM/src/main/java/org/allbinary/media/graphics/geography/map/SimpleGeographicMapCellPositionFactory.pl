% Generated Code Do Not Modify

jclass('JcSimpleGeographicMapCellPositionFactory', 'JObject', ['JcGeographicMapCellPositionFactoryInterface'], [], ['NULL_GEOGRAPHIC_MAP_CELL_POSITION' = null], 'org.allbinary.media.graphics.geography.map', class).

jmethod('JcSimpleGeographicMapCellPositionFactory', s, jclinit, [],
    [nop,
        set(sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'), new('JcGeographicMapCellPosition', [neg(i, 1), neg(i, 1), neg(i, 1), neg(i, 1), neg(i, 1), neg(i, 1)]))]).

jmethod('JcSimpleGeographicMapCellPositionFactory', s, jnew, [],
    [ret(alloc('JcSimpleGeographicMapCellPositionFactory', jinit_JcSimpleGeographicMapCellPositionFactory, [], false))]).

jmethod('JcSimpleGeographicMapCellPositionFactory', i, jinit_JcSimpleGeographicMapCellPositionFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcSimpleGeographicMapCellPositionFactory', i, jm_getInstance, [l_geographicMapInterface, l_i_column, l_i_row, l_columns, l_rows, l_width, l_height],
    [nop,
        ret(new('JcGeographicMapCellPosition', [l_i_column, l_i_row, l_columns, l_rows, l_width, l_height]))]).

