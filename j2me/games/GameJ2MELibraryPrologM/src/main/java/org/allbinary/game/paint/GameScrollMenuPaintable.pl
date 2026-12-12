% Generated Code Do Not Modify

jclass('JcGameScrollMenuPaintable', 'JcBasicGameDemoPaintable', ['JcColorChangeListener'], [], [], 'org.allbinary.game.paint', class).

jmethod('JcGameScrollMenuPaintable', s, jclinit, [],
    [nop,
        do(scall('JcBasicGameDemoPaintable', jclinit, []))]).

    
jmethod('JcGameScrollMenuPaintable', s, jnew, [l_mainDemoStatePaintable, l_ownershipPaintable, l_helpPaintableInterface, l_basicColor],
    [ret(alloc('JcGameScrollMenuPaintable', jinit_JcGameScrollMenuPaintable, [l_mainDemoStatePaintable, l_ownershipPaintable, l_helpPaintableInterface, l_basicColor], false))]).

jmethod('JcGameScrollMenuPaintable', i, jinit_JcGameScrollMenuPaintable, [l_mainDemoStatePaintable, l_ownershipPaintable, l_helpPaintableInterface, l_basicColor],
    [nop,
        do(nv(this, 'JcBasicGameDemoPaintable', jinit_JcBasicGameDemoPaintable, [l_mainDemoStatePaintable, l_ownershipPaintable, l_helpPaintableInterface])),
        do(send(this, jm_setColor, [l_basicColor])),
        do(send(scall('JcColorChangeEventHandler', jm_getInstance, []), jm_addListenerInterface, [this]))]).

    
jmethod('JcGameScrollMenuPaintable', i, jm_setState, [l_state],
    [nop,
        do(send(this, jm_setCurrentStatePaintable, [send(this, jm_getMainDemoStatePaintable, [])]))]).

    
jmethod('JcGameScrollMenuPaintable', i, jm_onEvent, [l_eventObject],
    [nop]).

    
jmethod('JcGameScrollMenuPaintable', i, jm_setColor, [l_basicColor],
    [nop,
        local(l_mainGameDemoStatePaintable, send(this, jm_getMainDemoStatePaintable, [])),
        local(l_formPaintable, send(l_mainGameDemoStatePaintable, jm_getMenuPaintableInterface, [])),
        local(l_scrollSelectionForm, send(l_formPaintable, jm_getForm, [])),
        do(send(send(l_mainGameDemoStatePaintable, jm_getOwnershipPaintableInterface, []), jm_setBasicColorP, [l_basicColor])),
        do(send(l_scrollSelectionForm, jm_setButtonBasicColor, [l_basicColor])),
        local(l_item, null),
        local(l_stringComponent, null),
        for([local(l_index, bin(i, sub, send(l_scrollSelectionForm, jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            set(l_item, send(l_scrollSelectionForm, jm_get, [l_index])),
            set(l_stringComponent, send(l_item, jm_getLabelStringComponent, [])),
            if(ne(l_stringComponent, null), [
                do(send(l_stringComponent, jm_setForegroundBasicColor, [l_basicColor]))], [])])]).

