% Generated Code Do Not Modify

jclass('JcNoShakeAnimationListener', 'JcShakeAnimationListener', [], [], ['NO_SHAKE_ANIMATION_LISTENER' = null], 'org.allbinary.animation.transition.shake', class).

jmethod('JcNoShakeAnimationListener', s, jclinit, [],
    [nop,
        do(scall('JcShakeAnimationListener', jclinit, [])),
        set(sf('JcNoShakeAnimationListener', 'NO_SHAKE_ANIMATION_LISTENER'), new('JcNoShakeAnimationListener', []))]).

jmethod('JcNoShakeAnimationListener', s, jnew, [],
    [ret(alloc('JcNoShakeAnimationListener', jinit_JcNoShakeAnimationListener, [], false))]).

jmethod('JcNoShakeAnimationListener', i, jinit_JcNoShakeAnimationListener, [],
    [do(nv(this, 'JcShakeAnimationListener', jinit_JcShakeAnimationListener, []))]).

