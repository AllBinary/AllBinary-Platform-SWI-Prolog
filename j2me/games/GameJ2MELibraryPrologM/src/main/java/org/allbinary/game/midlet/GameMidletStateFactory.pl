% Generated Code Do Not Modify

jclass('JcGameMidletStateFactory', 'JObject', [], [f_logUtil = null, f_currentGameState = null], ['INSTANCE' = null], 'org.allbinary.game.midlet', class).

jmethod('JcGameMidletStateFactory', s, jclinit, [],
    [nop,
        set(sf('JcGameMidletStateFactory', 'INSTANCE'), new('JcGameMidletStateFactory', []))]).

    
jmethod('JcGameMidletStateFactory', s, jnew, [],
    [ret(alloc('JcGameMidletStateFactory', jinit_JcGameMidletStateFactory, [], false))]).

jmethod('JcGameMidletStateFactory', i, jinit_JcGameMidletStateFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_currentGameState), fld(scall('JcGameStateFactory', jm_getInstance, []), f_NO_GAME_STATE))]).

    
jmethod('JcGameMidletStateFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGameMidletStateFactory', 'INSTANCE'))]).

    
jmethod('JcGameMidletStateFactory', i, jm_getCurrentGameState, [],
    [nop,
        ret(fld(this, f_currentGameState))]).

    
jmethod('JcGameMidletStateFactory', i, jm_setCurrentGameState, [l_currentGameState],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(new('JcStringMaker', []), jm_append, [fld(scall('JcCommonLabels', jm_getInstance, []), f_CURRENT)]), jm_append, [" GameState: "]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_currentGameState])]), jm_toString, []), this, "setCurrentGameState"])),
        set(fld(this, f_currentGameState), l_currentGameState)]).

