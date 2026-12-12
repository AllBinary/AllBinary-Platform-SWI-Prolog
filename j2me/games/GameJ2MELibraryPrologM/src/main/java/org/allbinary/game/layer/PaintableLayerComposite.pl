% Generated Code Do Not Modify

jclass('JcPaintableLayerComposite', 'JcPaintable', [], [f_paintableArray = null], [], 'org.allbinary.game.layer', class).

jmethod('JcPaintableLayerComposite', s, jclinit, [],
    [nop,
        do(scall('JcPaintable', jclinit, []))]).

    
jmethod('JcPaintableLayerComposite', s, jnew, [l_paintableArray],
    [ret(alloc('JcPaintableLayerComposite', jinit_JcPaintableLayerComposite, [l_paintableArray], false))]).

jmethod('JcPaintableLayerComposite', i, jinit_JcPaintableLayerComposite, [l_paintableArray],
    [nop,
        do(nv(this, 'JcPaintable', jinit_JcPaintable, [])),
        set(fld(this, f_paintableArray), l_paintableArray)]).

    
jmethod('JcPaintableLayerComposite', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcPaintable', jm_paint, [l_graphics]))], []),
        for([local(l_index, alen(fld(this, f_paintableArray)))], cmp(ge, pre(l_index, i, -1), 0), [], [
            do(send(idx(fld(this, f_paintableArray), l_index), jm_paint, [l_graphics]))])]).

    
jmethod('JcPaintableLayerComposite', i, jm_paintThreed, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcPaintable', jm_paintThreed, [l_graphics]))], []),
        local(l_paintableInterface, null),
        for([local(l_index, alen(fld(this, f_paintableArray)))], cmp(ge, pre(l_index, i, -1), 0), [], [
            set(l_paintableInterface, idx(fld(this, f_paintableArray), l_index)),
            do(send(l_paintableInterface, jm_paintThreed, [l_graphics]))])]).

