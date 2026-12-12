% Generated Code Do Not Modify

jclass('JcGrid', 'JObject', [], [f_grid = null, f_isGridOn = false, f_isGridPossible = false, f_zoom = 0, f_isChanged = false], [], 'org.allbinary.graphics.j2me.workarea.canvas', class).

jmethod('JcGrid', s, jclinit, [],
    [nop]).

    
jmethod('JcGrid', s, jnew, [],
    [ret(alloc('JcGrid', jinit_JcGrid, [], false))]).

jmethod('JcGrid', i, jinit_JcGrid, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_isGridOn), true),
        set(fld(this, f_isGridPossible), false),
        set(fld(this, f_zoom), 3),
        set(fld(this, f_isChanged), true)]).

    
jmethod('JcGrid', s, jnew, [l_grid],
    [ret(alloc('JcGrid', jinit_JcGrid, [l_grid], false))]).

jmethod('JcGrid', i, jinit_JcGrid, [l_grid],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_isGridOn), true),
        set(fld(this, f_isGridPossible), false),
        set(fld(this, f_zoom), 3),
        set(fld(this, f_isChanged), true),
        set(fld(this, f_grid), fld(l_grid, f_grid)),
        do(send(this, jm_showGrid, [fld(l_grid, f_isGridOn)])),
        set(fld(this, f_isGridPossible), fld(l_grid, f_isGridPossible)),
        do(send(this, jm_setZoom, [send(l_grid, jm_getZoom, [])]))]).

    
jmethod('JcGrid', i, jm_isGridOn, [],
    [nop,
        ret(fld(this, f_isGridOn))]).

    
jmethod('JcGrid', i, jm_isGridPossible, [],
    [nop,
        ret(fld(this, f_isGridPossible))]).

    
jmethod('JcGrid', i, jm_getGrid, [],
    [nop,
        ret(fld(this, f_grid))]).

    
jmethod('JcGrid', i, jm_getZoom, [],
    [nop,
        ret(fld(this, f_zoom))]).

    
jmethod('JcGrid', i, jm_showGrid, [l_value],
    [nop,
        set(fld(this, f_isGridOn), l_value)]).

    
jmethod('JcGrid', i, jm_setZoom, [l_zoom],
    [nop,
        set(fld(this, f_zoom), l_zoom),
        if(cmp(lt, fld(this, f_zoom), 1), [
            set(l_zoom, 1)], []),
        set(fld(this, f_isChanged), true)]).

