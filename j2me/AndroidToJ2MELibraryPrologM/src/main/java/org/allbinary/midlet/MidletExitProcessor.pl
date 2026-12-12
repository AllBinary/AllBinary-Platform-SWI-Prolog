% Generated Code Do Not Modify

jclass('JcMidletExitProcessor', 'JcProcessor', [], [f_midlet = null], [], 'org.allbinary.midlet', class).

jmethod('JcMidletExitProcessor', s, jclinit, [],
    [nop,
        do(scall('JcProcessor', jclinit, []))]).

    
jmethod('JcMidletExitProcessor', s, jnew, [l_midlet],
    [ret(alloc('JcMidletExitProcessor', jinit_JcMidletExitProcessor, [l_midlet], false))]).

jmethod('JcMidletExitProcessor', i, jinit_JcMidletExitProcessor, [l_midlet],
    [nop,
        do(nv(this, 'JcProcessor', jinit_JcProcessor, [])),
        set(fld(this, f_midlet), l_midlet)]).

    
jmethod('JcMidletExitProcessor', i, jm_process, [],
    [nop,
        do(send(fld(this, f_midlet), jm_exit, []))]).

