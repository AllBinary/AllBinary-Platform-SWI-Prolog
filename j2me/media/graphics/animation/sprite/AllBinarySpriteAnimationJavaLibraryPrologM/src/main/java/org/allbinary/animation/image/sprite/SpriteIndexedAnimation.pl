% Generated Code Do Not Modify

jclass('JcSpriteIndexedAnimation', 'JcIndexedAnimation', ['JcColorCompositeInterface'], [f_sprite = null, f_image = null, f_basicColorArray = null], [], 'org.allbinary.animation.image.sprite', class).

jmethod('JcSpriteIndexedAnimation', s, jclinit, [],
    [nop,
        do(scall('JcIndexedAnimation', jclinit, []))]).

    
jmethod('JcSpriteIndexedAnimation', s, jnew, [l_sprite, l_image, l_basicColorArray, l_animationBehavior],
    [ret(alloc('JcSpriteIndexedAnimation', jinit_JcSpriteIndexedAnimation, [l_sprite, l_image, l_basicColorArray, l_animationBehavior], false))]).

jmethod('JcSpriteIndexedAnimation', i, jinit_JcSpriteIndexedAnimation, [l_sprite, l_image, l_basicColorArray, l_animationBehavior],
    [nop,
        do(nv(this, 'JcIndexedAnimation', jinit_JcIndexedAnimation, [l_animationBehavior])),
        set(fld(this, f_sprite), l_sprite),
        set(fld(this, f_image), l_image),
        set(fld(this, f_basicColorArray), l_basicColorArray),
        if(and(ne(alen(fld(this, f_basicColorArray)), 0), ne(send(this, jm_getSize, []), alen(fld(this, f_basicColorArray)))), [
            throw(new('JcException', [send(send(send(send(send(new('JcStringMaker', []), jm_append, [fld(scall('JcCommonLabels', jm_getInstance, []), f_TOTAL_LABEL)]), jm_appendint, [send(this, jm_getSize, [])]), jm_append, ["!="]), jm_appendint, [alen(fld(this, f_basicColorArray))]), jm_toString, [])]))], [])]).

    
jmethod('JcSpriteIndexedAnimation', i, jm_getAnimationSize, [],
    [nop,
        ret(send(this, jm_getSize, []))]).

    
jmethod('JcSpriteIndexedAnimation', i, jm_setBasicColorP, [l_basicColor],
    [nop,
        for([local(l_index, 0)], cmp(lt, l_index, alen(fld(this, f_basicColorArray))), [do(pre(l_index, i, 1))], [
            if(eq(l_basicColor, idx(fld(this, f_basicColorArray), l_index)), [
                do(send(this, jm_setFrame, [l_index])),
                break], [])])]).

    
jmethod('JcSpriteIndexedAnimation', i, jm_getBasicColorP, [],
    [nop,
        if(cmp(lt, alen(fld(this, f_basicColorArray)), send(this, jm_getFrame, [])), [
            ret(idx(fld(this, f_basicColorArray), send(this, jm_getFrame, [])))], [
            ret(fld(scall('JcBasicColorFactory', jm_getInstance, []), f_WHITE))])]).

    
jmethod('JcSpriteIndexedAnimation', i, jm_paintFrame, [l_graphics, l_frame, l_x, l_y],
    [nop,
        do(send(this, jm_setFrame, [l_frame])),
        do(send(fld(this, f_sprite), jm_setPosition, [l_x, l_y])),
        do(send(fld(this, f_sprite), jm_paint, [l_graphics]))]).

    
jmethod('JcSpriteIndexedAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        do(send(fld(this, f_sprite), jm_setPosition, [l_x, l_y])),
        do(send(fld(this, f_sprite), jm_paint, [l_graphics]))]).

    
jmethod('JcSpriteIndexedAnimation', i, jm_paint, [l_graphics],
    [nop,
        do(send(fld(this, f_sprite), jm_paint, [l_graphics]))]).

    
jmethod('JcSpriteIndexedAnimation', i, jm_nextFrame, [],
    [nop,
        do(send(fld(this, f_sprite), jm_nextFrame, []))]).

    
jmethod('JcSpriteIndexedAnimation', i, jm_previousFrame, [],
    [nop,
        do(send(fld(this, f_sprite), jm_prevFrame, []))]).

    
jmethod('JcSpriteIndexedAnimation', i, jm_getSize, [],
    [nop,
        ret(send(fld(this, f_sprite), jm_getRawFrameCount, []))]).

    
jmethod('JcSpriteIndexedAnimation', i, jm_setFrame, [l_frame],
    [nop,
        do(send(fld(this, f_sprite), jm_setFrame, [l_frame]))]).

    
jmethod('JcSpriteIndexedAnimation', i, jm_getFrame, [],
    [nop,
        ret(send(fld(this, f_sprite), jm_getFrame, []))]).

    
jmethod('JcSpriteIndexedAnimation', i, jm_isLastFrame, [],
    [nop,
        if(eq(send(fld(this, f_sprite), jm_getFrame, []), bin(i, sub, send(this, jm_getSize, []), 1)), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcSpriteIndexedAnimation', i, jm_getLastFrame, [],
    [nop,
        ret(send(this, jm_getSize, []))]).

    
jmethod('JcSpriteIndexedAnimation', i, jm_setSequence, [l_sequence],
    [nop]).

    
jmethod('JcSpriteIndexedAnimation', i, jm_getSequence, [],
    [nop,
        ret(scall('JcPrimitiveIntUtil', jm_getArrayInstance, []))]).

    
jmethod('JcSpriteIndexedAnimation', i, jm_close, [],
    [nop]).

    
jmethod('JcSpriteIndexedAnimation', i, jm_finalize, [],
    [nop]).

