% Generated Code Do Not Modify

jclass('JcEndGamePaintable', 'JcPaintable', [], [f_gameCanvas = null], [], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcEndGamePaintable', s, jclinit, [],
    [nop,
        do(scall('JcPaintable', jclinit, []))]).

    
jmethod('JcEndGamePaintable', s, jnew, [l_gameCanvas],
    [ret(alloc('JcEndGamePaintable', jinit_JcEndGamePaintable, [l_gameCanvas], false))]).

jmethod('JcEndGamePaintable', i, jinit_JcEndGamePaintable, [l_gameCanvas],
    [nop,
        do(nv(this, 'JcPaintable', jinit_JcPaintable, [])),
        set(fld(this, f_gameCanvas), l_gameCanvas)]).

    
jmethod('JcEndGamePaintable', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcPaintable', jm_paint, [l_graphics]))], []),
        do(send(fld(this, f_gameCanvas), jm_paintGameOver, [l_graphics]))]).

