% Generated Code Do Not Modify

jclass('JcRunnableCanvasRefreshHelper', 'JcProcessor', [], [f_runnableCanvas = null], [], 'org.allbinary.canvas', class).

jmethod('JcRunnableCanvasRefreshHelper', s, jclinit, [],
    [nop,
        do(scall('JcProcessor', jclinit, []))]).

    
jmethod('JcRunnableCanvasRefreshHelper', s, jnew, [l_runnableCanvas],
    [ret(alloc('JcRunnableCanvasRefreshHelper', jinit_JcRunnableCanvasRefreshHelper, [l_runnableCanvas], false))]).

jmethod('JcRunnableCanvasRefreshHelper', i, jinit_JcRunnableCanvasRefreshHelper, [l_runnableCanvas],
    [nop,
        do(nv(this, 'JcProcessor', jinit_JcProcessor, [])),
        set(fld(this, f_runnableCanvas), l_runnableCanvas)]).

    
jmethod('JcRunnableCanvasRefreshHelper', i, jm_process, [],
    [nop,
        do(send(fld(this, f_runnableCanvas), jm_repaint, []))]).

