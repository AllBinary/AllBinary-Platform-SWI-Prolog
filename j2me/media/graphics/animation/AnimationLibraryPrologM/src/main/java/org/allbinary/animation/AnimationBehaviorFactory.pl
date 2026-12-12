% Generated Code Do Not Modify

jclass('JcAnimationBehaviorFactory', 'JObject', [], [], ['instance' = null], 'org.allbinary.animation', class).

jmethod('JcAnimationBehaviorFactory', s, jclinit, [],
    [nop,
        set(sf('JcAnimationBehaviorFactory', 'instance'), new('JcAnimationBehaviorFactory', []))]).

jmethod('JcAnimationBehaviorFactory', s, jnew, [],
    [ret(alloc('JcAnimationBehaviorFactory', jinit_JcAnimationBehaviorFactory, [], false))]).

jmethod('JcAnimationBehaviorFactory', i, jinit_JcAnimationBehaviorFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcAnimationBehaviorFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAnimationBehaviorFactory', 'instance'))]).

    
jmethod('JcAnimationBehaviorFactory', i, jm_getOrCreateInstance, [],
    [nop,
        ret(scall('JcAnimationBehavior', jm_getInstance, []))]).

