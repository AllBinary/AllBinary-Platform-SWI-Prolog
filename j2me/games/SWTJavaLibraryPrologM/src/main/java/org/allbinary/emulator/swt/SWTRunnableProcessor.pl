% Generated Code Do Not Modify

jclass('JcSWTRunnableProcessor', 'JcSWTProcessor', [], [], ['instanceR' = null], 'org.allbinary.emulator.swt', class).

jmethod('JcSWTRunnableProcessor', s, jclinit, [],
    [nop,
        do(scall('JcSWTProcessor', jclinit, [])),
        set(sf('JcSWTRunnableProcessor', 'instanceR'), new('JcSWTRunnableProcessor', []))]).

    
jmethod('JcSWTRunnableProcessor', s, jm_getInstance, [],
    [nop,
        ret(sf('JcSWTRunnableProcessor', 'instanceR'))]).

    
jmethod('JcSWTRunnableProcessor', s, jnew, [],
    [ret(alloc('JcSWTRunnableProcessor', jinit_JcSWTRunnableProcessor, [], false))]).

jmethod('JcSWTRunnableProcessor', i, jinit_JcSWTRunnableProcessor, [],
    [nop,
        do(nv(this, 'JcSWTProcessor', jinit_JcSWTProcessor, []))]).

    
jmethod('JcSWTRunnableProcessor', i, jm_process, [l_display],
    [nop,
        if(any([and(ne(l_display, null), not(inst(l_display, 'JcEclipseDisplay')))]), [ret(sup(this, 'JcSWTProcessor', jm_process, [l_display]))], []),
        do(send(fld(this, f_runnable), jm_run, []))]).

