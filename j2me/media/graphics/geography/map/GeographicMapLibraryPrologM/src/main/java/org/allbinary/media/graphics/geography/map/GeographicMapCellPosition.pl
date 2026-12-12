% Generated Code Do Not Modify

jclass('JcGeographicMapCellPosition', 'JcCellPosition', [], [f_point = null, f_midPoint = null], [], 'org.allbinary.media.graphics.geography.map', class).

jmethod('JcGeographicMapCellPosition', s, jclinit, [],
    [nop,
        do(scall('JcCellPosition', jclinit, []))]).

    
jmethod('JcGeographicMapCellPosition', s, jnew, [l_column, l_row, l_columns, l_rows, l_width, l_height],
    [ret(alloc('JcGeographicMapCellPosition', jinit_JcGeographicMapCellPosition, [l_column, l_row, l_columns, l_rows, l_width, l_height], false))]).

jmethod('JcGeographicMapCellPosition', i, jinit_JcGeographicMapCellPosition, [l_column, l_row, l_columns, l_rows, l_width, l_height],
    [nop,
        do(nv(this, 'JcCellPosition', jinit_JcCellPosition, [l_column, l_row, l_columns, l_rows])),
        local(l_x, bin(i, mul, send(this, jm_getColumn, []), l_width)),
        local(l_y, bin(i, mul, send(this, jm_getRow, []), l_height)),
        local(l_pointFactory, scall('JcPointFactory', jm_getInstance, [])),
        set(fld(this, f_point), send(l_pointFactory, jm_createXY, [l_x, l_y])),
        set(fld(this, f_midPoint), send(l_pointFactory, jm_createXY, [bin(i, add, l_x, bin(i, shr, l_width, 1)), bin(i, add, l_y, bin(i, shr, l_height, 1))]))]).

    
jmethod('JcGeographicMapCellPosition', i, jm_getPoint, [],
    [nop,
        ret(fld(this, f_point))]).

    
jmethod('JcGeographicMapCellPosition', i, jm_getMidPoint, [],
    [nop,
        ret(fld(this, f_midPoint))]).

    
jmethod('JcGeographicMapCellPosition', i, jm_setMidPoint, [l_midPoint],
    [nop,
        set(fld(this, f_midPoint), l_midPoint)]).

