% Generated Code Do Not Modify

jclass('JcImageAnimation', 'JcIndexedAnimation', [], [f_image = null, f_anchor = 0], [], 'org.allbinary.animation.image', class).

jmethod('JcImageAnimation', s, jclinit, [],
    [nop,
        do(scall('JcIndexedAnimation', jclinit, []))]).

    
jmethod('JcImageAnimation', s, jnew, [l_image, l_animationBehavior],
    [ret(alloc('JcImageAnimation', jinit_JcImageAnimation, [l_image, l_animationBehavior], false))]).

jmethod('JcImageAnimation', i, jinit_JcImageAnimation, [l_image, l_animationBehavior],
    [nop,
        do(nv(this, 'JcIndexedAnimation', jinit_JcIndexedAnimation, [l_animationBehavior])),
        set(fld(this, f_anchor), sf('JcAnchor', 'TOP_LEFT')),
        set(fld(this, f_image), l_image)]).

    
jmethod('JcImageAnimation', i, jm_getAnimationSize, [],
    [nop,
        ret(send(this, jm_getSize, []))]).

    
jmethod('JcImageAnimation', i, jm_nextFrame, [],
    [nop]).

    
jmethod('JcImageAnimation', i, jm_previousFrame, [],
    [nop]).

    
jmethod('JcImageAnimation', i, jm_setFrame, [l_index],
    [nop]).

    
jmethod('JcImageAnimation', i, jm_getFrame, [],
    [nop,
        ret(0)]).

    
jmethod('JcImageAnimation', i, jm_getSize, [],
    [nop,
        ret(1)]).

    
jmethod('JcImageAnimation', i, jm_setSequence, [l_sequence],
    [nop]).

    
jmethod('JcImageAnimation', i, jm_getSequence, [],
    [nop,
        ret(scall('JcPrimitiveIntUtil', jm_getArrayInstance, []))]).

    
jmethod('JcImageAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        do(send(l_graphics, jm_drawImage, [fld(this, f_image), l_x, l_y, fld(this, f_anchor)]))]).

    
jmethod('JcImageAnimation', i, jm_getImage, [],
    [nop,
        ret(fld(this, f_image))]).

    
jmethod('JcImageAnimation', i, jm_close, [],
    [nop,
        do(send(scall('JcDisposalUtil', jm_getInstance, []), jm_disposeImage, [fld(this, f_image)]))]).

    
jmethod('JcImageAnimation', i, jm_finalize, [],
    [nop,
        do(send(scall('JcDisposalUtil', jm_getInstance, []), jm_disposeImage, [fld(this, f_image)]))]).

