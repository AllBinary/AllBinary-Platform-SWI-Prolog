% Generated Code Do Not Modify

jclass('JcRunAtEndAnimationListener', 'JObject', ['JcAnimationListenerInterface'], [f_runnable = null], [], 'org.allbinary.animation.transition', class).

jmethod('JcRunAtEndAnimationListener', s, jclinit, [],
    [nop]).

    
jmethod('JcRunAtEndAnimationListener', s, jnew, [l_runnable],
    [ret(alloc('JcRunAtEndAnimationListener', jinit_JcRunAtEndAnimationListener, [l_runnable], false))]).

jmethod('JcRunAtEndAnimationListener', i, jinit_JcRunAtEndAnimationListener, [l_runnable],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_runnable), l_runnable)]).

    
jmethod('JcRunAtEndAnimationListener', i, jm_onPlatformAnimationStart, [],
    [nop]).

    
jmethod('JcRunAtEndAnimationListener', i, jm_onPlatformAnimationEnd, [],
    [nop]).

    
jmethod('JcRunAtEndAnimationListener', i, jm_onPlatformAnimationRepeat, [],
    [nop]).

