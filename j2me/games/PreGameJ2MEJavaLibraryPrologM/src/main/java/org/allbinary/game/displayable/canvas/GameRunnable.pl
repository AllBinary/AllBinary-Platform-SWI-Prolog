% Generated Code Do Not Modify

jclass('JcGameRunnable', 'JObject', ['JcRunnable'], [f_WAIT = 0, f_FAST = 0, f_waitInMillis = 0], [], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcGameRunnable', s, jclinit, [],
    [nop]).

    
jmethod('JcGameRunnable', s, jnew, [],
    [ret(alloc('JcGameRunnable', jinit_JcGameRunnable, [], false))]).

jmethod('JcGameRunnable', i, jinit_JcGameRunnable, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_WAIT), 240),
        set(fld(this, f_FAST), 60),
        set(fld(this, f_waitInMillis), conv(l, fld(this, f_WAIT)))]).

    
jmethod('JcGameRunnable', i, jm_run, [],
    [nop,
        do(send(scall('JcDisplayInfoSingleton', jm_getInstance, []), jm_process, []))]).

    
jmethod('JcGameRunnable', i, jm_processLoopSleep, [],
    [nop,
        do(scall('JcThread', jm_sleep, [fld(this, f_waitInMillis)]))]).

