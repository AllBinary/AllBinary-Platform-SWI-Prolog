% Generated Code Do Not Modify

jclass('JcActivityFractureUtilAPI16', 'JcActivityFractureUtilAPI5', [], [], ['instance16' = null], 'org.allbinary.android.api16', class).

jmethod('JcActivityFractureUtilAPI16', s, jclinit, [],
    [nop,
        do(scall('JcActivityFractureUtilAPI5', jclinit, [])),
        set(sf('JcActivityFractureUtilAPI16', 'instance16'), new('JcActivityFractureUtilAPI16', []))]).

jmethod('JcActivityFractureUtilAPI16', s, jnew, [],
    [ret(alloc('JcActivityFractureUtilAPI16', jinit_JcActivityFractureUtilAPI16, [], false))]).

jmethod('JcActivityFractureUtilAPI16', i, jinit_JcActivityFractureUtilAPI16, [],
    [do(nv(this, 'JcActivityFractureUtilAPI5', jinit_JcActivityFractureUtilAPI5, []))]).

    
jmethod('JcActivityFractureUtilAPI16', s, jm_getInstance, [],
    [nop,
        ret(sf('JcActivityFractureUtilAPI16', 'instance16'))]).

    
jmethod('JcActivityFractureUtilAPI16', i, jm_setFullScreen, [l_activity],
    [nop,
        local(l_decorView, send(send(l_activity, jm_getWindow, []), jm_getDecorView, [])),
        local(l_visibility, bin(i, or, sf('JcView', 'SYSTEM_UI_FLAG_HIDE_NAVIGATION'), sf('JcView', 'SYSTEM_UI_FLAG_FULLSCREEN'))),
        do(send(l_decorView, jm_setSystemUiVisibility, [l_visibility]))]).

