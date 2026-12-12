% Generated Code Do Not Modify

jclass('JcMainGameDemoStatePaintable', 'JcPaintable', [], [f_ownershipPaintableInterface = null, f_menuPaintableInterface = null], [], 'org.allbinary.game.paint', class).

jmethod('JcMainGameDemoStatePaintable', s, jclinit, [],
    [nop,
        do(scall('JcPaintable', jclinit, []))]).

    
jmethod('JcMainGameDemoStatePaintable', s, jnew, [l_ownershipPaintableInterface, l_menuPaintableInterface],
    [ret(alloc('JcMainGameDemoStatePaintable', jinit_JcMainGameDemoStatePaintable, [l_ownershipPaintableInterface, l_menuPaintableInterface], false))]).

jmethod('JcMainGameDemoStatePaintable', i, jinit_JcMainGameDemoStatePaintable, [l_ownershipPaintableInterface, l_menuPaintableInterface],
    [nop,
        do(nv(this, 'JcPaintable', jinit_JcPaintable, [])),
        set(fld(this, f_ownershipPaintableInterface), l_ownershipPaintableInterface),
        set(fld(this, f_menuPaintableInterface), l_menuPaintableInterface)]).

    
jmethod('JcMainGameDemoStatePaintable', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcPaintable', jm_paint, [l_graphics]))], []),
        do(send(fld(this, f_menuPaintableInterface), jm_paint, [l_graphics])),
        do(send(fld(this, f_ownershipPaintableInterface), jm_paint, [l_graphics]))]).

    
jmethod('JcMainGameDemoStatePaintable', i, jm_getOwnershipPaintableInterface, [],
    [nop,
        ret(fld(this, f_ownershipPaintableInterface))]).

    
jmethod('JcMainGameDemoStatePaintable', i, jm_getMenuPaintableInterface, [],
    [nop,
        ret(fld(this, f_menuPaintableInterface))]).

