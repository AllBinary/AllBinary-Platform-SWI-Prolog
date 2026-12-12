% Generated Code Do Not Modify

jclass('JcGeologicalGeographicMapCellPosition', 'JcGeographicMapCellPosition', [], [f_geologicalResource = null], [], 'org.allbinary.game.layer.geological.resources', class).

jmethod('JcGeologicalGeographicMapCellPosition', s, jclinit, [],
    [nop,
        do(scall('JcGeographicMapCellPosition', jclinit, []))]).

    
jmethod('JcGeologicalGeographicMapCellPosition', s, jnew, [l_column, l_row, l_columns, l_rows, l_width, l_height, l_geologicalResource],
    [ret(alloc('JcGeologicalGeographicMapCellPosition', jinit_JcGeologicalGeographicMapCellPosition, [l_column, l_row, l_columns, l_rows, l_width, l_height, l_geologicalResource], false))]).

jmethod('JcGeologicalGeographicMapCellPosition', i, jinit_JcGeologicalGeographicMapCellPosition, [l_column, l_row, l_columns, l_rows, l_width, l_height, l_geologicalResource],
    [nop,
        do(nv(this, 'JcGeographicMapCellPosition', jinit_JcGeographicMapCellPosition, [l_column, l_row, l_columns, l_rows, l_width, l_height])),
        set(fld(this, f_geologicalResource), l_geologicalResource)]).

    
jmethod('JcGeologicalGeographicMapCellPosition', i, jm_getGeologicalResource, [],
    [nop,
        ret(fld(this, f_geologicalResource))]).

