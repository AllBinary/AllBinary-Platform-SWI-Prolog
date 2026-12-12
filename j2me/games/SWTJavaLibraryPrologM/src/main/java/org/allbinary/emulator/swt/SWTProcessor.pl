% Generated Code Do Not Modify

jclass('JcSWTProcessor', 'JObject', [], [f_runnable = null], ['instance' = null], 'org.allbinary.emulator.swt', class).

jmethod('JcSWTProcessor', s, jclinit, [],
    [nop,
        set(sf('JcSWTProcessor', 'instance'), new('JcSWTProcessor', []))]).

    
jmethod('JcSWTProcessor', s, jm_getInstance, [],
    [nop,
        ret(sf('JcSWTProcessor', 'instance'))]).

    
jmethod('JcSWTProcessor', s, jnew, [],
    [ret(alloc('JcSWTProcessor', jinit_JcSWTProcessor, [], false))]).

jmethod('JcSWTProcessor', i, jinit_JcSWTProcessor, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_runnable), scall('JcNullRunnable', jm_getInstance, []))]).

    
jmethod('JcSWTProcessor', i, jm_process, [l_display],
    [nop,
        do(send(l_display, jm_sleep, []))]).

