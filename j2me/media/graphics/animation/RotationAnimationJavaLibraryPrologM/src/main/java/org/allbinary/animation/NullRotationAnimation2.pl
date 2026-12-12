% Generated Code Do Not Modify

jclass('JcNullRotationAnimation2', 'JcNullRotationAnimation', [], [], [], 'org.allbinary.animation', class).

jmethod('JcNullRotationAnimation2', s, jclinit, [],
    [nop,
        do(scall('JcNullRotationAnimation', jclinit, []))]).

    
jmethod('JcNullRotationAnimation2', s, jnew, [],
    [ret(alloc('JcNullRotationAnimation2', jinit_JcNullRotationAnimation2, [], false))]).

jmethod('JcNullRotationAnimation2', i, jinit_JcNullRotationAnimation2, [],
    [nop,
        do(nv(this, 'JcNullRotationAnimation', jinit_JcNullRotationAnimation, [scall('JcAngleInfo', jm_getInstance, [fld(scall('JcAngleFactory', jm_getInstance, []), f_QUARTER_TOTAL_ANGLE)]), scall('JcCircularIndexUtil', jm_createInstance, [4]), new('JcIndexedAnimationBehavior', [1, 250])]))]).

    
jmethod('JcNullRotationAnimation2', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop]).

