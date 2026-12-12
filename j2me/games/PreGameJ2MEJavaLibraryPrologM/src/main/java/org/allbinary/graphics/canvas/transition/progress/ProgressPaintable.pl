% Generated Code Do Not Modify

jclass('JcProgressPaintable', 'JcPaintable', [], [f_progressCanvas = null], [], 'org.allbinary.graphics.canvas.transition.progress', class).

jmethod('JcProgressPaintable', s, jclinit, [],
    [nop,
        do(scall('JcPaintable', jclinit, []))]).

    
jmethod('JcProgressPaintable', s, jnew, [l_progressCanvas],
    [ret(alloc('JcProgressPaintable', jinit_JcProgressPaintable, [l_progressCanvas], false))]).

jmethod('JcProgressPaintable', i, jinit_JcProgressPaintable, [l_progressCanvas],
    [nop,
        do(nv(this, 'JcPaintable', jinit_JcPaintable, [])),
        set(fld(this, f_progressCanvas), l_progressCanvas)]).

    
jmethod('JcProgressPaintable', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcPaintable', jm_paint, [l_graphics]))], []),
        do(send(fld(this, f_progressCanvas), jm_paint2, [l_graphics]))]).

