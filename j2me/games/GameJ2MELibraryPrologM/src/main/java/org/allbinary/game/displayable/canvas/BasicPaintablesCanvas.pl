% Generated Code Do Not Modify

jclass('JcBasicPaintablesCanvas', 'JcGameCommandCanvas', [], [f_paintableArray = null, f_colorFillPaintable = null], [], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcBasicPaintablesCanvas', s, jclinit, [],
    [nop,
        do(scall('JcGameCommandCanvas', jclinit, []))]).

    
jmethod('JcBasicPaintablesCanvas', s, jnew, [l_cmdListener, l_name, l_allBinaryGameLayerManager, l_paintableArray],
    [ret(alloc('JcBasicPaintablesCanvas', jinit_JcBasicPaintablesCanvas, [l_cmdListener, l_name, l_allBinaryGameLayerManager, l_paintableArray], false))]).

jmethod('JcBasicPaintablesCanvas', i, jinit_JcBasicPaintablesCanvas, [l_cmdListener, l_name, l_allBinaryGameLayerManager, l_paintableArray],
    [nop,
        do(nv(this, 'JcGameCommandCanvas', jinit_JcGameCommandCanvas, [l_cmdListener, l_name, send(l_allBinaryGameLayerManager, jm_getBackgroundBasicColor, []), send(l_allBinaryGameLayerManager, jm_getForegroundBasicColor, [])])),
        set(fld(this, f_paintableArray), l_paintableArray),
        set(fld(this, f_colorFillPaintable), send(scall('JcColorFillPaintableFactory', jm_getInstance, []), jm_getInstance, [send(l_allBinaryGameLayerManager, jm_getBackgroundBasicColor, []), false]))]).

    
jmethod('JcBasicPaintablesCanvas', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcGameCommandCanvas', jm_paint, [l_graphics]))], []),
        do(send(fld(this, f_colorFillPaintable), jm_paint, [l_graphics])),
        do(send(l_graphics, jm_setColor, [fld(this, f_foregroundColor)])),
        for([local(l_index, bin(i, sub, alen(fld(this, f_paintableArray)), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            do(send(idx(fld(this, f_paintableArray), l_index), jm_paint, [l_graphics]))]),
        do(sup(this, 'JcGameCommandCanvas', jm_paint, [l_graphics]))]).

