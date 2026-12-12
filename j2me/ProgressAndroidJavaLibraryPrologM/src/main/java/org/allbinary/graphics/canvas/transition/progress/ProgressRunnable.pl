% Generated Code Do Not Modify

jclass('JcProgressRunnable', 'JcARunnable', [], [f_midletActivity = null, f_progressCanvas = null], [], 'org.allbinary.graphics.canvas.transition.progress', class).

jmethod('JcProgressRunnable', s, jclinit, [],
    [nop,
        do(scall('JcARunnable', jclinit, []))]).

    
jmethod('JcProgressRunnable', s, jnew, [l_midletActivity, l_progressCanvas],
    [ret(alloc('JcProgressRunnable', jinit_JcProgressRunnable, [l_midletActivity, l_progressCanvas], false))]).

jmethod('JcProgressRunnable', i, jinit_JcProgressRunnable, [l_midletActivity, l_progressCanvas],
    [nop,
        do(nv(this, 'JcARunnable', jinit_JcARunnable, [])),
        local(l_midletActivity2, l_midletActivity),
        set(fld(this, f_midletActivity), l_midletActivity2),
        set(fld(this, f_progressCanvas), l_progressCanvas)]).

    
jmethod('JcProgressRunnable', i, jm_run, [],
    [nop]).

