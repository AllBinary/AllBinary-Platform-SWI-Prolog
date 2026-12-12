% Generated Code Do Not Modify

jclass('JcInitGameProcessor', 'JcProcessor', [], [f_gameCanvas = null], [], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcInitGameProcessor', s, jclinit, [],
    [nop,
        do(scall('JcProcessor', jclinit, []))]).

    
jmethod('JcInitGameProcessor', s, jnew, [l_gameCanvas],
    [ret(alloc('JcInitGameProcessor', jinit_JcInitGameProcessor, [l_gameCanvas], false))]).

jmethod('JcInitGameProcessor', i, jinit_JcInitGameProcessor, [l_gameCanvas],
    [nop,
        do(nv(this, 'JcProcessor', jinit_JcProcessor, [])),
        set(fld(this, f_gameCanvas), l_gameCanvas)]).

    
jmethod('JcInitGameProcessor', i, jm_process, [],
    [nop,
        if(send(scall('JcProgressCanvasFactory', jm_getInstance, []), jm_isInGame, []), [
            do(send(fld(this, f_gameCanvas), jm_setProcessGameProcessorInit, []))], [])]).

