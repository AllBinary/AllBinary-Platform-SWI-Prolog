% Generated Code Do Not Modify

jclass('JcColorLessVectorAnimation', 'JcVectorAnimation', [], [], [], 'org.allbinary.animation', class).

jmethod('JcColorLessVectorAnimation', s, jclinit, [],
    [nop,
        do(scall('JcVectorAnimation', jclinit, []))]).

    
jmethod('JcColorLessVectorAnimation', s, jnew, [l_currentPoints, l_animationBehavior],
    [ret(alloc('JcColorLessVectorAnimation', jinit_JcColorLessVectorAnimation, [l_currentPoints, l_animationBehavior], false))]).

jmethod('JcColorLessVectorAnimation', i, jinit_JcColorLessVectorAnimation, [l_currentPoints, l_animationBehavior],
    [nop,
        do(nv(this, 'JcVectorAnimation', jinit_JcVectorAnimation, [l_currentPoints, fld(scall('JcBasicColorFactory', jm_getInstance, []), f_WHITE), l_animationBehavior]))]).

    
jmethod('JcColorLessVectorAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcVectorAnimation', jm_paintXY, [l_graphics, l_x, l_y]))], []),
        do(send(this, jm_paintVectors, [l_graphics, l_x, l_y]))]).

