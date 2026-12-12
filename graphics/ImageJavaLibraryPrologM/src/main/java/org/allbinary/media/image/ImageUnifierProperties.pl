% Generated Code Do Not Modify

jclass('JcImageUnifierProperties', 'JObject', [], [f_rows = null, f_columns = null, f_imageUnifierCell = null], [], 'org.allbinary.media.image', class).

jmethod('JcImageUnifierProperties', s, jclinit, [],
    [nop]).

    
jmethod('JcImageUnifierProperties', s, jnew, [],
    [ret(alloc('JcImageUnifierProperties', jinit_JcImageUnifierProperties, [], false))]).

jmethod('JcImageUnifierProperties', i, jinit_JcImageUnifierProperties, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcImageUnifierProperties', i, jm_getWidth, [],
    [nop,
        ret(bin(i, mul, send(send(this, jm_getColumns, []), jm_intValue, []), send(send(send(this, jm_getImageUnifierCell, []), jm_getWidth, []), jm_intValue, [])))]).

    
jmethod('JcImageUnifierProperties', i, jm_getHeight, [],
    [nop,
        ret(bin(i, mul, send(send(this, jm_getRows, []), jm_intValue, []), send(send(send(this, jm_getImageUnifierCell, []), jm_getHeight, []), jm_intValue, [])))]).

    
jmethod('JcImageUnifierProperties', i, jm_getRows, [],
    [nop,
        ret(fld(this, f_rows))]).

    
jmethod('JcImageUnifierProperties', i, jm_setRows, [l_rows],
    [nop,
        set(fld(this, f_rows), l_rows)]).

    
jmethod('JcImageUnifierProperties', i, jm_getColumns, [],
    [nop,
        ret(fld(this, f_columns))]).

    
jmethod('JcImageUnifierProperties', i, jm_setColumns, [l_columns],
    [nop,
        set(fld(this, f_columns), l_columns)]).

    
jmethod('JcImageUnifierProperties', i, jm_getImageUnifierCell, [],
    [nop,
        ret(fld(this, f_imageUnifierCell))]).

    
jmethod('JcImageUnifierProperties', i, jm_setImageUnifierCell, [l_imageUnifierCell],
    [nop,
        set(fld(this, f_imageUnifierCell), l_imageUnifierCell)]).

