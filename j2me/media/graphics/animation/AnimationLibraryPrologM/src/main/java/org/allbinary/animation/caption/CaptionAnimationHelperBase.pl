% Generated Code Do Not Modify

jclass('JcCaptionAnimationHelperBase', 'JcAnimation', [], [], ['INSTANCE' = null], 'org.allbinary.animation.caption', class).

jmethod('JcCaptionAnimationHelperBase', s, jclinit, [],
    [nop,
        do(scall('JcAnimation', jclinit, [])),
        set(sf('JcCaptionAnimationHelperBase', 'INSTANCE'), new('JcCaptionAnimationHelperBase', []))]).

jmethod('JcCaptionAnimationHelperBase', s, jnew, [],
    [ret(alloc('JcCaptionAnimationHelperBase', jinit_JcCaptionAnimationHelperBase, [], false))]).

jmethod('JcCaptionAnimationHelperBase', i, jinit_JcCaptionAnimationHelperBase, [],
    [do(nv(this, 'JcAnimation', jinit_JcAnimation, []))]).

    
jmethod('JcCaptionAnimationHelperBase', i, jm_isShowing, [],
    [nop,
        ret(false)]).

    
jmethod('JcCaptionAnimationHelperBase', i, jm_tick, [],
    [nop]).

    
jmethod('JcCaptionAnimationHelperBase', i, jm_update, [l_message, l_basicColor],
    [nop]).

    
jmethod('JcCaptionAnimationHelperBase', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcAnimation', jm_paintXY, [l_graphics, l_x, l_y]))], [])]).

