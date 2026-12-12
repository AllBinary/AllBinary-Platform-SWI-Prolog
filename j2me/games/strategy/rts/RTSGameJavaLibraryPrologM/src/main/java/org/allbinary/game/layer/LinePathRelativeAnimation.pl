% Generated Code Do Not Modify

jclass('JcLinePathRelativeAnimation', 'JcLinePathAnimation', [], [], ['instanceC' = null], 'org.allbinary.game.layer', class).

jmethod('JcLinePathRelativeAnimation', s, jclinit, [],
    [nop,
        do(scall('JcLinePathAnimation', jclinit, [])),
        set(sf('JcLinePathRelativeAnimation', 'instanceC'), new('JcLinePathRelativeAnimation', []))]).

jmethod('JcLinePathRelativeAnimation', s, jnew, [],
    [ret(alloc('JcLinePathRelativeAnimation', jinit_JcLinePathRelativeAnimation, [], false))]).

jmethod('JcLinePathRelativeAnimation', i, jinit_JcLinePathRelativeAnimation, [],
    [do(nv(this, 'JcLinePathAnimation', jinit_JcLinePathAnimation, []))]).

    
jmethod('JcLinePathRelativeAnimation', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLinePathRelativeAnimation', 'instanceC'))]).

    
jmethod('JcLinePathRelativeAnimation', i, jm_paint, [l_graphics, l_point, l_nextPoint, l_tiledLayer],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics'))), and(ne(l_point, null), not(inst(l_point, 'JcGPoint'))), and(ne(l_nextPoint, null), not(inst(l_nextPoint, 'JcGPoint'))), and(ne(l_tiledLayer, null), not(inst(l_tiledLayer, 'JcLayer')))]), [ret(sup(this, 'JcLinePathAnimation', jm_paint, [l_graphics, l_point, l_nextPoint, l_tiledLayer]))], []),
        do(send(l_graphics, jm_drawLine, [bin(i, sub, send(l_nextPoint, jm_getX, []), send(l_tiledLayer, jm_getXP, [])), bin(i, sub, send(l_nextPoint, jm_getY, []), send(l_tiledLayer, jm_getYP, [])), bin(i, sub, send(l_point, jm_getX, []), send(l_tiledLayer, jm_getXP, [])), bin(i, sub, send(l_point, jm_getY, []), send(l_tiledLayer, jm_getYP, []))]))]).

