% Generated Code Do Not Modify

jclass('JcImageArrayAnimation', 'JcIndexedAnimation', [], [f_imageArray = null, f_totalFrames = 0, f_circularIndexUtil = null, f_anchor = 0], [], 'org.allbinary.animation.image', class).

jmethod('JcImageArrayAnimation', s, jclinit, [],
    [nop,
        do(scall('JcIndexedAnimation', jclinit, []))]).

    
jmethod('JcImageArrayAnimation', s, jnew, [l_imageArray, l_animationBehavior],
    [ret(alloc('JcImageArrayAnimation', jinit_JcImageArrayAnimation, [l_imageArray, l_animationBehavior], false))]).

jmethod('JcImageArrayAnimation', i, jinit_JcImageArrayAnimation, [l_imageArray, l_animationBehavior],
    [nop,
        do(nv(this, 'JcIndexedAnimation', jinit_JcIndexedAnimation, [l_animationBehavior])),
        set(fld(this, f_imageArray), sf('JcNullImage', 'NULL_IMAGE_ARRAY')),
        set(fld(this, f_circularIndexUtil), sf('JcCircularIndexUtil', 'NULL_CIRCULAR_INDEX_UTIL')),
        set(fld(this, f_anchor), sf('JcAnchor', 'TOP_LEFT')),
        do(send(this, jm_setImageArray, [l_imageArray]))]).

    
jmethod('JcImageArrayAnimation', i, jm_getAnimationSize, [],
    [nop,
        ret(send(this, jm_getSize, []))]).

    
jmethod('JcImageArrayAnimation', i, jm_nextFrame, [],
    [nop,
        do(send(fld(this, f_circularIndexUtil), jm_next, []))]).

    
jmethod('JcImageArrayAnimation', i, jm_previousFrame, [],
    [nop,
        do(send(fld(this, f_circularIndexUtil), jm_previous, []))]).

    
jmethod('JcImageArrayAnimation', i, jm_setFrame, [l_index],
    [nop,
        do(send(fld(this, f_circularIndexUtil), jm_setIndex, [l_index]))]).

    
jmethod('JcImageArrayAnimation', i, jm_getFrame, [],
    [nop,
        ret(send(fld(this, f_circularIndexUtil), jm_getIndex, []))]).

    
jmethod('JcImageArrayAnimation', i, jm_getSize, [],
    [nop,
        ret(fld(this, f_totalFrames))]).

    
jmethod('JcImageArrayAnimation', i, jm_setSequence, [l_sequence],
    [nop]).

    
jmethod('JcImageArrayAnimation', i, jm_getSequence, [],
    [nop,
        ret(scall('JcPrimitiveIntUtil', jm_getArrayInstance, []))]).

    
jmethod('JcImageArrayAnimation', i, jm_getImage, [l_index],
    [nop,
        ret(idx(fld(this, f_imageArray), l_index))]).

    
jmethod('JcImageArrayAnimation', i, jm_getImageArray, [],
    [nop,
        ret(fld(this, f_imageArray))]).

    
jmethod('JcImageArrayAnimation', i, jm_setImageArray, [l_imageArray],
    [nop,
        set(fld(this, f_imageArray), l_imageArray),
        set(fld(this, f_totalFrames), alen(l_imageArray)),
        set(fld(this, f_circularIndexUtil), scall('JcCircularIndexUtil', jm_createInstance, [fld(this, f_totalFrames)]))]).

    
jmethod('JcImageArrayAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        do(send(l_graphics, jm_drawImage, [idx(fld(this, f_imageArray), send(fld(this, f_circularIndexUtil), jm_getIndex, [])), l_x, l_y, fld(this, f_anchor)]))]).

