% Generated Code Do Not Modify

jclass('JcGameProcessor', 'JcProcessor', [], [f_gameCanvas = null], [], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcGameProcessor', s, jclinit, [],
    [nop,
        do(scall('JcProcessor', jclinit, []))]).

    
jmethod('JcGameProcessor', s, jnew, [l_gameCanvas],
    [ret(alloc('JcGameProcessor', jinit_JcGameProcessor, [l_gameCanvas], false))]).

jmethod('JcGameProcessor', i, jinit_JcGameProcessor, [l_gameCanvas],
    [nop,
        do(nv(this, 'JcProcessor', jinit_JcProcessor, [])),
        set(fld(this, f_gameCanvas), l_gameCanvas)]).

    
jmethod('JcGameProcessor', i, jm_process, [],
    [nop,
        do(send(fld(this, f_gameCanvas), jm_processPlayingGame, []))]).

