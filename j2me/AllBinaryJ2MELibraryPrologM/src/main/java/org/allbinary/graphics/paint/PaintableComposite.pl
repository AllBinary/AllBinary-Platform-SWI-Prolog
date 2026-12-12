% Generated Code Do Not Modify

jclass('JcPaintableComposite', 'JcPaintable', [], [f_paintableArray = null], [], 'org.allbinary.graphics.paint', class).

jmethod('JcPaintableComposite', s, jclinit, [],
    [nop,
        do(scall('JcPaintable', jclinit, []))]).

    
jmethod('JcPaintableComposite', s, jnew, [l_paintableArray],
    [ret(alloc('JcPaintableComposite', jinit_JcPaintableComposite, [l_paintableArray], false))]).

jmethod('JcPaintableComposite', i, jinit_JcPaintableComposite, [l_paintableArray],
    [nop,
        do(nv(this, 'JcPaintable', jinit_JcPaintable, [])),
        set(fld(this, f_paintableArray), l_paintableArray)]).

    
jmethod('JcPaintableComposite', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcPaintable', jm_paint, [l_graphics]))], []),
        for([local(l_index, bin(i, sub, alen(fld(this, f_paintableArray)), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            do(send(idx(fld(this, f_paintableArray), l_index), jm_paint, [l_graphics]))])]).

    
jmethod('JcPaintableComposite', i, jm_paintThreed, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcPaintable', jm_paintThreed, [l_graphics]))], []),
        for([local(l_index, bin(i, sub, alen(fld(this, f_paintableArray)), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            do(send(idx(fld(this, f_paintableArray), l_index), jm_paintThreed, [l_graphics]))])]).

