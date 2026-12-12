% Generated Code Do Not Modify

jclass('JcNullIndexedAnimation', 'JcIndexedAnimation', [], [], [], 'org.allbinary.animation', class).

jmethod('JcNullIndexedAnimation', s, jclinit, [],
    [nop,
        do(scall('JcIndexedAnimation', jclinit, []))]).

    
jmethod('JcNullIndexedAnimation', s, jnew, [l_animationBehavior],
    [ret(alloc('JcNullIndexedAnimation', jinit_JcNullIndexedAnimation, [l_animationBehavior], false))]).

jmethod('JcNullIndexedAnimation', i, jinit_JcNullIndexedAnimation, [l_animationBehavior],
    [nop,
        do(nv(this, 'JcIndexedAnimation', jinit_JcIndexedAnimation, [l_animationBehavior]))]).

    
jmethod('JcNullIndexedAnimation', i, jm_getAnimationSize, [],
    [nop,
        ret(0)]).

