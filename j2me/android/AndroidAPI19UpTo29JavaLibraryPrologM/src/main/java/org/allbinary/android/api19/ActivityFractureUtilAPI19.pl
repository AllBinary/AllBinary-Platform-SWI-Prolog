% Generated Code Do Not Modify

jclass('JcActivityFractureUtilAPI19', 'JcActivityFractureUtilAPI5', [], [], ['instance19' = null], 'org.allbinary.android.api19', class).

jmethod('JcActivityFractureUtilAPI19', s, jclinit, [],
    [nop,
        do(scall('JcActivityFractureUtilAPI5', jclinit, [])),
        set(sf('JcActivityFractureUtilAPI19', 'instance19'), new('JcActivityFractureUtilAPI19', []))]).

jmethod('JcActivityFractureUtilAPI19', s, jnew, [],
    [ret(alloc('JcActivityFractureUtilAPI19', jinit_JcActivityFractureUtilAPI19, [], false))]).

jmethod('JcActivityFractureUtilAPI19', i, jinit_JcActivityFractureUtilAPI19, [],
    [do(nv(this, 'JcActivityFractureUtilAPI5', jinit_JcActivityFractureUtilAPI5, []))]).

    
jmethod('JcActivityFractureUtilAPI19', s, jm_getInstance, [],
    [nop,
        ret(sf('JcActivityFractureUtilAPI19', 'instance19'))]).

    
jmethod('JcActivityFractureUtilAPI19', i, jm_setFullScreen, [l_activity],
    [nop,
        local(l_decorView, send(send(l_activity, jm_getWindow, []), jm_getDecorView, [])),
        local(l_visibility, bin(i, or, bin(i, or, sf('JcView', 'SYSTEM_UI_FLAG_IMMERSIVE_STICKY'), sf('JcView', 'SYSTEM_UI_FLAG_HIDE_NAVIGATION')), sf('JcView', 'SYSTEM_UI_FLAG_FULLSCREEN'))),
        do(send(l_decorView, jm_setSystemUiVisibility, [l_visibility]))]).

