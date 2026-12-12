% Generated Code Do Not Modify

jclass('JcScreenRepaintProcessor', 'JcProcessor', [], [f_displayable = null], [], 'org.allbinary.graphics.displayable.screen', class).

jmethod('JcScreenRepaintProcessor', s, jclinit, [],
    [nop,
        do(scall('JcProcessor', jclinit, []))]).

    
jmethod('JcScreenRepaintProcessor', s, jnew, [l_displayable],
    [ret(alloc('JcScreenRepaintProcessor', jinit_JcScreenRepaintProcessor, [l_displayable], false))]).

jmethod('JcScreenRepaintProcessor', i, jinit_JcScreenRepaintProcessor, [l_displayable],
    [nop,
        do(nv(this, 'JcProcessor', jinit_JcProcessor, [])),
        set(fld(this, f_displayable), l_displayable)]).

    
jmethod('JcScreenRepaintProcessor', i, jm_process, [],
    [nop,
        do(scall('JcScreenRepaintUtil', jm_repaint, [fld(this, f_displayable)]))]).

