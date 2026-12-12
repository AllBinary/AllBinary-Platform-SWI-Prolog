% Generated Code Do Not Modify

jclass('JcShakeAnimationListenerFactory', 'JObject', [], [], [], 'org.allbinary.animation.transition.shake', class).

jmethod('JcShakeAnimationListenerFactory', s, jclinit, [],
    [nop]).

jmethod('JcShakeAnimationListenerFactory', s, jnew, [],
    [ret(alloc('JcShakeAnimationListenerFactory', jinit_JcShakeAnimationListenerFactory, [], false))]).

jmethod('JcShakeAnimationListenerFactory', i, jinit_JcShakeAnimationListenerFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcShakeAnimationListenerFactory', s, jm_getInstance, [],
    [nop,
        ret(new('JcNoShakeAnimationListener', []))]).

