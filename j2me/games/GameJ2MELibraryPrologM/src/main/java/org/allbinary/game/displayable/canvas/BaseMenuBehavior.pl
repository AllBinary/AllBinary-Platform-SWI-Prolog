% Generated Code Do Not Modify

jclass('JcBaseMenuBehavior', 'JObject', [], [], ['instance' = null], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcBaseMenuBehavior', s, jclinit, [],
    [nop,
        set(sf('JcBaseMenuBehavior', 'instance'), new('JcBaseMenuBehavior', []))]).

jmethod('JcBaseMenuBehavior', s, jnew, [],
    [ret(alloc('JcBaseMenuBehavior', jinit_JcBaseMenuBehavior, [], false))]).

jmethod('JcBaseMenuBehavior', i, jinit_JcBaseMenuBehavior, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcBaseMenuBehavior', s, jm_getInstance, [],
    [nop,
        ret(sf('JcBaseMenuBehavior', 'instance'))]).

    
jmethod('JcBaseMenuBehavior', i, jm_onDisplayChangeEvent, [l_allBinaryGameCanvas, l_displayChangeEvent],
    [nop]).

    
jmethod('JcBaseMenuBehavior', i, jm_initSpecialPaint, [l_allBinaryGameCanvas],
    [nop,
        do(send(l_allBinaryGameCanvas, jm_setNonBotPaintableP, [scall('JcNullPaintable', jm_getInstance, [])]))]).

    
jmethod('JcBaseMenuBehavior', i, jm_initMenu, [l_allBinaryGameCanvas],
    [nop]).

    
jmethod('JcBaseMenuBehavior', i, jm_updateMenu, [l_allBinaryGameCanvas],
    [nop]).

    
jmethod('JcBaseMenuBehavior', i, jm_popupMenu, [l_allBinaryGameCanvas],
    [nop]).

    
jmethod('JcBaseMenuBehavior', i, jm_closeMenu, [l_allBinaryGameCanvas],
    [nop]).

