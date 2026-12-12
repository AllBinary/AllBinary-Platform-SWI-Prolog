% Generated Code Do Not Modify

jclass('JcGameCanvasNonBotPaintable', 'JcPaintable', [], [f_gameCanvas = null], [], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcGameCanvasNonBotPaintable', s, jclinit, [],
    [nop,
        do(scall('JcPaintable', jclinit, []))]).

    
jmethod('JcGameCanvasNonBotPaintable', s, jnew, [l_gameCanvas],
    [ret(alloc('JcGameCanvasNonBotPaintable', jinit_JcGameCanvasNonBotPaintable, [l_gameCanvas], false))]).

jmethod('JcGameCanvasNonBotPaintable', i, jinit_JcGameCanvasNonBotPaintable, [l_gameCanvas],
    [nop,
        do(nv(this, 'JcPaintable', jinit_JcPaintable, [])),
        set(fld(this, f_gameCanvas), l_gameCanvas)]).

    
jmethod('JcGameCanvasNonBotPaintable', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcPaintable', jm_paint, [l_graphics]))], []),
        do(send(fld(this, f_gameCanvas), jm_nonBotPaint, [l_graphics]))]).

