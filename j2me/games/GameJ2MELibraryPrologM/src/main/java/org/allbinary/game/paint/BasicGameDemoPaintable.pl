% Generated Code Do Not Modify

jclass('JcBasicGameDemoPaintable', 'JcStatePaintable', [], [f_mainDemoStatePaintable = null, f_ownershipPaintable = null, f_helpPaintableInterface = null, f_currentStatePaintable = null], [], 'org.allbinary.game.paint', class).

jmethod('JcBasicGameDemoPaintable', s, jclinit, [],
    [nop,
        do(scall('JcStatePaintable', jclinit, []))]).

    
jmethod('JcBasicGameDemoPaintable', s, jnew, [l_mainDemoStatePaintable, l_ownershipPaintable, l_helpPaintableInterface],
    [ret(alloc('JcBasicGameDemoPaintable', jinit_JcBasicGameDemoPaintable, [l_mainDemoStatePaintable, l_ownershipPaintable, l_helpPaintableInterface], false))]).

jmethod('JcBasicGameDemoPaintable', i, jinit_JcBasicGameDemoPaintable, [l_mainDemoStatePaintable, l_ownershipPaintable, l_helpPaintableInterface],
    [nop,
        do(nv(this, 'JcStatePaintable', jinit_JcStatePaintable, [])),
        set(fld(this, f_currentStatePaintable), scall('JcNullPaintable', jm_getInstance, [])),
        set(fld(this, f_mainDemoStatePaintable), l_mainDemoStatePaintable),
        do(send(this, jm_setCurrentStatePaintable, [scall('JcNullPaintable', jm_getInstance, [])])),
        set(fld(this, f_ownershipPaintable), l_ownershipPaintable),
        set(fld(this, f_helpPaintableInterface), l_helpPaintableInterface)]).

    
jmethod('JcBasicGameDemoPaintable', i, jm_setState, [l_state],
    [nop,
        if(eq(l_state, 0), [
            do(send(this, jm_setCurrentStatePaintable, [send(this, jm_getMainDemoStatePaintable, [])]))], [
            if(eq(l_state, 1), [
            do(send(this, jm_setCurrentStatePaintable, [fld(this, f_helpPaintableInterface)]))], [
            do(send(this, jm_setCurrentStatePaintable, [fld(this, f_ownershipPaintable)]))])])]).

    
jmethod('JcBasicGameDemoPaintable', i, jm_paint, [l_graphics],
    [nop,
        do(send(send(this, jm_getCurrentStatePaintable, []), jm_paint, [l_graphics]))]).

    
jmethod('JcBasicGameDemoPaintable', i, jm_getHelpPaintableInterface, [],
    [nop,
        ret(fld(this, f_helpPaintableInterface))]).

    
jmethod('JcBasicGameDemoPaintable', i, jm_setCurrentStatePaintable, [l_currentStatePaintable],
    [nop,
        set(fld(this, f_currentStatePaintable), l_currentStatePaintable)]).

    
jmethod('JcBasicGameDemoPaintable', i, jm_getCurrentStatePaintable, [],
    [nop,
        ret(fld(this, f_currentStatePaintable))]).

    
jmethod('JcBasicGameDemoPaintable', i, jm_getMainDemoStatePaintable, [],
    [nop,
        ret(fld(this, f_mainDemoStatePaintable))]).

