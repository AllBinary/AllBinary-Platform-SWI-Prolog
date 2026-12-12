% Generated Code Do Not Modify

jclass('JcAnimationCompositePaintable', 'JcInitUpdatePaintable', [], [f_animationInterface = null], [], 'org.allbinary.graphics.paint', class).

jmethod('JcAnimationCompositePaintable', s, jclinit, [],
    [nop,
        do(scall('JcInitUpdatePaintable', jclinit, []))]).

    
jmethod('JcAnimationCompositePaintable', s, jnew, [l_animationInterface],
    [ret(alloc('JcAnimationCompositePaintable', jinit_JcAnimationCompositePaintable, [l_animationInterface], false))]).

jmethod('JcAnimationCompositePaintable', i, jinit_JcAnimationCompositePaintable, [l_animationInterface],
    [nop,
        do(nv(this, 'JcInitUpdatePaintable', jinit_JcInitUpdatePaintable, [])),
        set(fld(this, f_animationInterface), l_animationInterface)]).

    
jmethod('JcAnimationCompositePaintable', i, jm_paint, [l_graphics],
    [nop,
        do(send(fld(this, f_animationInterface), jm_paintXY, [l_graphics, 0, 0]))]).

    
jmethod('JcAnimationCompositePaintable', i, jm_paintThreed, [l_graphics],
    [nop,
        do(send(fld(this, f_animationInterface), jm_paintThreedXYZ, [l_graphics, 0, 0, 0]))]).

