% Generated Code Do Not Modify

jclass('JcGameCanvasPaintHelper', 'JcProcessPaintable', [], [f_gameCanvas = null], [], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcGameCanvasPaintHelper', s, jclinit, [],
    [nop,
        do(scall('JcProcessPaintable', jclinit, []))]).

    
jmethod('JcGameCanvasPaintHelper', s, jnew, [l_gameCanvas],
    [ret(alloc('JcGameCanvasPaintHelper', jinit_JcGameCanvasPaintHelper, [l_gameCanvas], false))]).

jmethod('JcGameCanvasPaintHelper', i, jinit_JcGameCanvasPaintHelper, [l_gameCanvas],
    [nop,
        do(nv(this, 'JcProcessPaintable', jinit_JcProcessPaintable, [])),
        set(fld(this, f_gameCanvas), l_gameCanvas)]).

    
jmethod('JcGameCanvasPaintHelper', i, jm_process, [],
    [nop]).

    
jmethod('JcGameCanvasPaintHelper', i, jm_paint, [l_graphics],
    [nop,
        do(send(fld(this, f_gameCanvas), jm_draw, [l_graphics]))]).

