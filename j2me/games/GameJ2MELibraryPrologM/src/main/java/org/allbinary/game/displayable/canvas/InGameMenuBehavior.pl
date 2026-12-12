% Generated Code Do Not Modify

jclass('JcInGameMenuBehavior', 'JcBaseMenuBehavior', [], [], ['instanceC' = null], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcInGameMenuBehavior', s, jclinit, [],
    [nop,
        do(scall('JcBaseMenuBehavior', jclinit, [])),
        set(sf('JcInGameMenuBehavior', 'instanceC'), new('JcInGameMenuBehavior', []))]).

jmethod('JcInGameMenuBehavior', s, jnew, [],
    [ret(alloc('JcInGameMenuBehavior', jinit_JcInGameMenuBehavior, [], false))]).

jmethod('JcInGameMenuBehavior', i, jinit_JcInGameMenuBehavior, [],
    [do(nv(this, 'JcBaseMenuBehavior', jinit_JcBaseMenuBehavior, []))]).

    
jmethod('JcInGameMenuBehavior', s, jm_getInstance, [],
    [nop,
        ret(sf('JcInGameMenuBehavior', 'instanceC'))]).

    
jmethod('JcInGameMenuBehavior', i, jm_onDisplayChangeEvent, [l_allBinaryGameCanvas, l_displayChangeEvent],
    [nop,
        if(any([and(ne(l_allBinaryGameCanvas, null), not(inst(l_allBinaryGameCanvas, 'JcAllBinaryGameCanvas'))), and(ne(l_displayChangeEvent, null), not(inst(l_displayChangeEvent, 'JcDisplayChangeEvent')))]), [ret(sup(this, 'JcBaseMenuBehavior', jm_onDisplayChangeEvent, [l_allBinaryGameCanvas, l_displayChangeEvent]))], []),
        do(send(l_allBinaryGameCanvas, jm_updateMenuFromEvent, [l_displayChangeEvent]))]).

    
jmethod('JcInGameMenuBehavior', i, jm_initSpecialPaint, [l_allBinaryGameCanvas],
    [nop,
        if(any([and(ne(l_allBinaryGameCanvas, null), not(inst(l_allBinaryGameCanvas, 'JcAllBinaryGameCanvas')))]), [ret(sup(this, 'JcBaseMenuBehavior', jm_initSpecialPaint, [l_allBinaryGameCanvas]))], []),
        do(send(l_allBinaryGameCanvas, jm_setNonBotPaintableP, [new('JcGameCanvasNonBotPaintable', [l_allBinaryGameCanvas])]))]).

    
jmethod('JcInGameMenuBehavior', i, jm_initMenu, [l_allBinaryGameCanvas],
    [nop,
        if(any([and(ne(l_allBinaryGameCanvas, null), not(inst(l_allBinaryGameCanvas, 'JcAllBinaryGameCanvas')))]), [ret(sup(this, 'JcBaseMenuBehavior', jm_initMenu, [l_allBinaryGameCanvas]))], []),
        do(send(l_allBinaryGameCanvas, jm_initMenu2, []))]).

    
jmethod('JcInGameMenuBehavior', i, jm_updateMenu, [l_allBinaryGameCanvas],
    [nop,
        if(any([and(ne(l_allBinaryGameCanvas, null), not(inst(l_allBinaryGameCanvas, 'JcAllBinaryGameCanvas')))]), [ret(sup(this, 'JcBaseMenuBehavior', jm_updateMenu, [l_allBinaryGameCanvas]))], []),
        do(send(l_allBinaryGameCanvas, jm_initMenu2, []))]).

    
jmethod('JcInGameMenuBehavior', i, jm_popupMenu, [l_allBinaryGameCanvas],
    [nop,
        if(any([and(ne(l_allBinaryGameCanvas, null), not(inst(l_allBinaryGameCanvas, 'JcAllBinaryGameCanvas')))]), [ret(sup(this, 'JcBaseMenuBehavior', jm_popupMenu, [l_allBinaryGameCanvas]))], []),
        do(send(l_allBinaryGameCanvas, jm_popupMenu2, []))]).

    
jmethod('JcInGameMenuBehavior', i, jm_closeMenu, [l_allBinaryGameCanvas],
    [nop,
        if(any([and(ne(l_allBinaryGameCanvas, null), not(inst(l_allBinaryGameCanvas, 'JcAllBinaryGameCanvas')))]), [ret(sup(this, 'JcBaseMenuBehavior', jm_closeMenu, [l_allBinaryGameCanvas]))], []),
        do(send(l_allBinaryGameCanvas, jm_closeMenu2, []))]).

