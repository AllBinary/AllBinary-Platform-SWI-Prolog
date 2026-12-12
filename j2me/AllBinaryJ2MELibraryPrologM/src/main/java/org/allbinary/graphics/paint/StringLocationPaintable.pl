% Generated Code Do Not Modify

jclass('JcStringLocationPaintable', 'JcLocationPaintable', [], [f_value = null], [], 'org.allbinary.graphics.paint', class).

jmethod('JcStringLocationPaintable', s, jclinit, [],
    [nop,
        do(scall('JcLocationPaintable', jclinit, []))]).

    
jmethod('JcStringLocationPaintable', s, jnew, [l_value],
    [ret(alloc('JcStringLocationPaintable', jinit_JcStringLocationPaintable, [l_value], false))]).

jmethod('JcStringLocationPaintable', i, jinit_JcStringLocationPaintable, [l_value],
    [nop,
        do(nv(this, 'JcLocationPaintable', jinit_JcLocationPaintable, [])),
        set(fld(this, f_value), l_value)]).

    
jmethod('JcStringLocationPaintable', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcLocationPaintable', jm_paintXY, [l_graphics, l_x, l_y]))], []),
        do(send(l_graphics, jm_drawString, [fld(this, f_value), l_x, l_y, 0]))]).

