% Generated Code Do Not Modify

jclass('JcNullIndexedAnimationInner', 'JcNullIndexedAnimation', [], [], [], 'org.allbinary.animation', class).

jmethod('JcNullIndexedAnimationInner', s, jclinit, [],
    [nop,
        do(scall('JcNullIndexedAnimation', jclinit, []))]).

    
jmethod('JcNullIndexedAnimationInner', s, jnew, [],
    [ret(alloc('JcNullIndexedAnimationInner', jinit_JcNullIndexedAnimationInner, [], false))]).

jmethod('JcNullIndexedAnimationInner', i, jinit_JcNullIndexedAnimationInner, [],
    [nop,
        do(nv(this, 'JcNullIndexedAnimation', jinit_JcNullIndexedAnimation, [new('JcIndexedAnimationBehavior', [1, 250])]))]).

    
jmethod('JcNullIndexedAnimationInner', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop]).

