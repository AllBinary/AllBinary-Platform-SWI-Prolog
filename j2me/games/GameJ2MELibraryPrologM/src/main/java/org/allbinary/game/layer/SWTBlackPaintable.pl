% Generated Code Do Not Modify

jclass('JcSWTBlackPaintable', 'JcPaintable', [], [f_basicSetColorUtil = null, f_BLACK = null], [], 'org.allbinary.game.layer', class).

jmethod('JcSWTBlackPaintable', s, jclinit, [],
    [nop,
        do(scall('JcPaintable', jclinit, []))]).

jmethod('JcSWTBlackPaintable', s, jnew, [],
    [ret(alloc('JcSWTBlackPaintable', jinit_JcSWTBlackPaintable, [], false))]).

jmethod('JcSWTBlackPaintable', i, jinit_JcSWTBlackPaintable, [],
    [do(nv(this, 'JcPaintable', jinit_JcPaintable, [])),
        set(fld(this, f_basicSetColorUtil), scall('JcBasicColorSetUtil', jm_getInstance, [])),
        set(fld(this, f_BLACK), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_BLACK))]).

    
jmethod('JcSWTBlackPaintable', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcPaintable', jm_paint, [l_graphics]))], []),
        do(send(fld(this, f_basicSetColorUtil), jm_setBasicColorP, [l_graphics, fld(this, f_BLACK)]))]).

