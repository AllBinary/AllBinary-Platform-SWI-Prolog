% Generated Code Do Not Modify

jclass('JcActivityFractureUtilAPI30', 'JcActivityFractureUtilAPI5', [], [], ['instance30' = null], 'org.allbinary.android.api30', class).

jmethod('JcActivityFractureUtilAPI30', s, jclinit, [],
    [nop,
        do(scall('JcActivityFractureUtilAPI5', jclinit, [])),
        set(sf('JcActivityFractureUtilAPI30', 'instance30'), new('JcActivityFractureUtilAPI30', []))]).

jmethod('JcActivityFractureUtilAPI30', s, jnew, [],
    [ret(alloc('JcActivityFractureUtilAPI30', jinit_JcActivityFractureUtilAPI30, [], false))]).

jmethod('JcActivityFractureUtilAPI30', i, jinit_JcActivityFractureUtilAPI30, [],
    [do(nv(this, 'JcActivityFractureUtilAPI5', jinit_JcActivityFractureUtilAPI5, []))]).

    
jmethod('JcActivityFractureUtilAPI30', s, jm_getInstance, [],
    [nop,
        ret(sf('JcActivityFractureUtilAPI30', 'instance30'))]).

    
jmethod('JcActivityFractureUtilAPI30', i, jm_setFullScreen, [l_activity],
    [nop,
        local(l_window, send(l_activity, jm_getWindow, [])),
        local(l_windowInsetsController, scall('JcWindowCompat', jm_getInsetsController, [l_window, send(l_window, jm_getDecorView, [])])),
        do(send(l_windowInsetsController, jm_hide, [send(sf('JcWindowInsetsCompat', 'Type'), jm_systemBars, [])])),
        do(send(l_windowInsetsController, jm_setSystemBarsBehavior, [sf('JcWindowInsetsControllerCompat', 'BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE')]))]).

