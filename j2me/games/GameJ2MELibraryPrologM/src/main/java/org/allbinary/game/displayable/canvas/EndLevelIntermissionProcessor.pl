% Generated Code Do Not Modify

jclass('JcEndLevelIntermissionProcessor', 'JcProcessor', [], [f_gameCanvas = null], [], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcEndLevelIntermissionProcessor', s, jclinit, [],
    [nop,
        do(scall('JcProcessor', jclinit, []))]).

    
jmethod('JcEndLevelIntermissionProcessor', s, jnew, [l_gameCanvas],
    [ret(alloc('JcEndLevelIntermissionProcessor', jinit_JcEndLevelIntermissionProcessor, [l_gameCanvas], false))]).

jmethod('JcEndLevelIntermissionProcessor', i, jinit_JcEndLevelIntermissionProcessor, [l_gameCanvas],
    [nop,
        do(nv(this, 'JcProcessor', jinit_JcProcessor, [])),
        set(fld(this, f_gameCanvas), l_gameCanvas)]).

    
jmethod('JcEndLevelIntermissionProcessor', i, jm_process, [],
    [nop,
        do(send(fld(this, f_gameCanvas), jm_processEndLevelIntermissionGameState, []))]).

