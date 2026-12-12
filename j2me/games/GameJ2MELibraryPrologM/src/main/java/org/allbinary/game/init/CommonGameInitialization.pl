% Generated Code Do Not Modify

jclass('JcCommonGameInitialization', 'JcBaseGameInitialization', [], [f_commonStrings = null], [], 'org.allbinary.game.init', class).

jmethod('JcCommonGameInitialization', s, jclinit, [],
    [nop,
        do(scall('JcBaseGameInitialization', jclinit, []))]).

    
jmethod('JcCommonGameInitialization', s, jnew, [l_resourceInitializationArray, l_portion],
    [ret(alloc('JcCommonGameInitialization', jinit_JcCommonGameInitialization, [l_resourceInitializationArray, l_portion], false))]).

jmethod('JcCommonGameInitialization', i, jinit_JcCommonGameInitialization, [l_resourceInitializationArray, l_portion],
    [nop,
        do(nv(this, 'JcBaseGameInitialization', jinit_JcBaseGameInitialization, [l_resourceInitializationArray, l_portion])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, []))]).

    
jmethod('JcCommonGameInitialization', i, jm_init, [l_abeClientInformation, l_commandListener, l_level],
    [nop,
        do(sup(this, 'JcBaseGameInitialization', jm_init, [l_abeClientInformation, l_commandListener, l_level])),
        local(l_resourceLoadingLevelFactory, scall('JcResourceLoadingLevelFactory', jm_getInstance, [])),
        if(and(not(send(this, jm_isGameInitialized, [])), eq(l_level, send(fld(l_resourceLoadingLevelFactory, f_LOAD_ALL), jm_getLevel, []))), [
            do(send(this, jm_setGameInitialized, [true])),
            local(l_progressCanvas, scall('JcProgressCanvasFactory', jm_getInstance, [])),
            do(send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_init, [])),
            do(send(l_progressCanvas, jm_addNormalPortion, [50, "Integers"])),
            do(send(scall('JcPointFactory', jm_getInstance, []), jm_init, [])),
            do(send(l_progressCanvas, jm_addNormalPortion, [50, "Points"])),
            do(scall('JcAngleFactory', jm_getInstance, [])),
            do(send(l_progressCanvas, jm_addNormalPortion, [50, "Angles"])),
            do(send(this, jm_initGame, [])),
            do(send(idx(fld(this, f_resourceInitializationArray), fld(this, f_GAME_RESOURCES)), jm_init, []))], []),
        do(sup(this, 'JcBaseGameInitialization', jm_resourceInitialization, [l_level]))]).

    
jmethod('JcCommonGameInitialization', i, jm_initGame, [],
    [nop,
        throw(new('JcException', [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED)]))]).

