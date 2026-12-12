% Generated Code Do Not Modify

jclass('JcOverScanColorFillPaintable', 'JcColorFillPaintable', [], [], [], 'org.allbinary.game.paint', class).

jmethod('JcOverScanColorFillPaintable', s, jclinit, [],
    [nop,
        do(scall('JcColorFillPaintable', jclinit, []))]).

    
jmethod('JcOverScanColorFillPaintable', s, jnew, [l_basicColor],
    [ret(alloc('JcOverScanColorFillPaintable', jinit_JcOverScanColorFillPaintable, [l_basicColor], false))]).

jmethod('JcOverScanColorFillPaintable', i, jinit_JcOverScanColorFillPaintable, [l_basicColor],
    [nop,
        do(nv(this, 'JcColorFillPaintable', jinit_JcColorFillPaintable, [l_basicColor]))]).

    
jmethod('JcOverScanColorFillPaintable', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcColorFillPaintable', jm_paint, [l_graphics]))], []),
        do(send(l_graphics, jm_setColor, [fld(this, f_colorP)])),
        do(send(l_graphics, jm_fillRect, [neg(i, send(l_graphics, jm_getClipX, [])), neg(i, send(l_graphics, jm_getClipY, [])), bin(i, add, send(fld(this, f_displayInfoSingleton), jm_getLastWidth, []), bin(i, mul, send(l_graphics, jm_getClipX, []), 2)), bin(i, add, send(fld(this, f_displayInfoSingleton), jm_getLastHeight, []), bin(i, mul, send(l_graphics, jm_getClipY, []), 2))]))]).

