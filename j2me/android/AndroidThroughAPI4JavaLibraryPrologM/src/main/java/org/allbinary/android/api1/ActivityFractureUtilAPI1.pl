% Generated Code Do Not Modify

jclass('JcActivityFractureUtilAPI1', 'JcActivityFractureUtil', [], [], ['instance' = null], 'org.allbinary.android.api1', class).

jmethod('JcActivityFractureUtilAPI1', s, jclinit, [],
    [nop,
        do(scall('JcActivityFractureUtil', jclinit, [])),
        set(sf('JcActivityFractureUtilAPI1', 'instance'), new('JcActivityFractureUtilAPI1', []))]).

jmethod('JcActivityFractureUtilAPI1', s, jnew, [],
    [ret(alloc('JcActivityFractureUtilAPI1', jinit_JcActivityFractureUtilAPI1, [], false))]).

jmethod('JcActivityFractureUtilAPI1', i, jinit_JcActivityFractureUtilAPI1, [],
    [do(nv(this, 'JcActivityFractureUtil', jinit_JcActivityFractureUtil, []))]).

    
jmethod('JcActivityFractureUtilAPI1', s, jm_getInstance, [],
    [nop,
        ret(sf('JcActivityFractureUtilAPI1', 'instance'))]).

    
jmethod('JcActivityFractureUtilAPI1', i, jm_process, [l_activity],
    [nop]).

    
jmethod('JcActivityFractureUtilAPI1', i, jm_setFullScreen, [l_activity],
    [nop,
        do(send(send(l_activity, jm_getWindow, []), jm_setFlags, [fld(sf('JcWindowManager', 'LayoutParams'), f_FLAG_FULLSCREEN), fld(sf('JcWindowManager', 'LayoutParams'), f_FLAG_FULLSCREEN)]))]).

