% Generated Code Do Not Modify

jclass('JcColorFillPaintable', 'JcColorFillBasePaintable', [], [f_displayInfoSingleton = null], [], 'org.allbinary.game.paint', class).

jmethod('JcColorFillPaintable', s, jclinit, [],
    [nop,
        do(scall('JcColorFillBasePaintable', jclinit, []))]).

    
jmethod('JcColorFillPaintable', s, jnew, [l_basicColor],
    [ret(alloc('JcColorFillPaintable', jinit_JcColorFillPaintable, [l_basicColor], false))]).

jmethod('JcColorFillPaintable', i, jinit_JcColorFillPaintable, [l_basicColor],
    [nop,
        do(nv(this, 'JcColorFillBasePaintable', jinit_JcColorFillBasePaintable, [l_basicColor])),
        set(fld(this, f_displayInfoSingleton), scall('JcDisplayInfoSingleton', jm_getInstance, []))]).

    
jmethod('JcColorFillPaintable', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcColorFillBasePaintable', jm_paint, [l_graphics]))], []),
        do(send(l_graphics, jm_setColor, [fld(this, f_colorP)])),
        do(send(l_graphics, jm_fillRect, [0, 0, send(fld(this, f_displayInfoSingleton), jm_getLastWidth, []), send(fld(this, f_displayInfoSingleton), jm_getLastHeight, [])]))]).

