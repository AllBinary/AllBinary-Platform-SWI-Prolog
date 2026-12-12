% Generated Code Do Not Modify

jclass('JcImageArrayBaseRotationAnimation', 'JcRotationAnimation', [], [f_imageModifierUtil = null, f_originalImageArray = null, f_imageArray = null, f_currentImage = null, f_totalFrames = 0, f_anchor = 0], [], 'org.allbinary.animation.image', class).

jmethod('JcImageArrayBaseRotationAnimation', s, jclinit, [],
    [nop,
        do(scall('JcRotationAnimation', jclinit, []))]).

    
jmethod('JcImageArrayBaseRotationAnimation', s, jnew, [l_originalImageArray, l_angleInfo, l_animationBehavior],
    [ret(alloc('JcImageArrayBaseRotationAnimation', jinit_JcImageArrayBaseRotationAnimation, [l_originalImageArray, l_angleInfo, l_animationBehavior], false))]).

jmethod('JcImageArrayBaseRotationAnimation', i, jinit_JcImageArrayBaseRotationAnimation, [l_originalImageArray, l_angleInfo, l_animationBehavior],
    [nop,
        do(nv(this, 'JcRotationAnimation', jinit_JcRotationAnimation, [l_angleInfo, scall('JcCircularIndexUtil', jm_createInstance, [bin(i, div, 360, conv(i, send(send(l_angleInfo, jm_getAngleIncrementInfo, []), jm_getAngleIncrement, [])))]), l_animationBehavior])),
        set(fld(this, f_imageModifierUtil), scall('JcImageModifierUtil', jm_getInstanceOrCreate, [])),
        set(fld(this, f_imageArray), sf('JcNullImage', 'NULL_IMAGE_ARRAY')),
        set(fld(this, f_anchor), sf('JcAnchor', 'TOP_LEFT')),
        set(fld(this, f_originalImageArray), l_originalImageArray),
        do(send(this, jm_setImageArray, [send(fld(this, f_imageModifierUtil), jm_getImageArray, [l_originalImageArray])])),
        set(fld(this, f_currentImage), idx(fld(this, f_imageArray), send(fld(this, f_circularIndexUtil), jm_getIndex, [])))]).

    
jmethod('JcImageArrayBaseRotationAnimation', i, jm_getAnimationSize, [],
    [nop,
        ret(send(this, jm_getSize, []))]).

    
jmethod('JcImageArrayBaseRotationAnimation', i, jm_setAlpha, [l_alpha],
    [nop,
        if(ne(fld(this, f_alphaP), l_alpha), [
            do(sup(this, 'JcRotationAnimation', jm_setAlpha, [l_alpha])),
            do(send(fld(this, f_imageModifierUtil), jm_reset, [])),
            local(l_index, send(fld(this, f_circularIndexUtil), jm_getIndex, [])),
            do(send(fld(this, f_imageModifierUtil), jm_setAlpha, [idx(fld(this, f_originalImageArray), l_index), idx(fld(this, f_imageArray), l_index), l_index, fld(this, f_alphaP)]))], [])]).

    
jmethod('JcImageArrayBaseRotationAnimation', i, jm_nextRotation, [],
    [nop,
        do(sup(this, 'JcRotationAnimation', jm_nextRotation, [])),
        local(l_index, send(fld(this, f_circularIndexUtil), jm_getIndex, [])),
        do(send(fld(this, f_imageModifierUtil), jm_setAlpha, [idx(fld(this, f_originalImageArray), l_index), idx(fld(this, f_imageArray), l_index), l_index, fld(this, f_alphaP)])),
        set(fld(this, f_currentImage), idx(fld(this, f_imageArray), l_index))]).

    
jmethod('JcImageArrayBaseRotationAnimation', i, jm_previousRotation, [],
    [nop,
        do(sup(this, 'JcRotationAnimation', jm_previousRotation, [])),
        local(l_index, send(fld(this, f_circularIndexUtil), jm_getIndex, [])),
        do(send(fld(this, f_imageModifierUtil), jm_setAlpha, [idx(fld(this, f_originalImageArray), l_index), idx(fld(this, f_imageArray), l_index), l_index, fld(this, f_alphaP)])),
        set(fld(this, f_currentImage), idx(fld(this, f_imageArray), l_index))]).

    
jmethod('JcImageArrayBaseRotationAnimation', i, jm_setFrame, [l_index2],
    [nop,
        do(sup(this, 'JcRotationAnimation', jm_setFrame, [l_index2])),
        local(l_index, send(fld(this, f_circularIndexUtil), jm_getIndex, [])),
        do(send(fld(this, f_imageModifierUtil), jm_setAlpha, [idx(fld(this, f_originalImageArray), l_index), idx(fld(this, f_imageArray), l_index), l_index, fld(this, f_alphaP)])),
        set(fld(this, f_currentImage), idx(fld(this, f_imageArray), l_index))]).

    
jmethod('JcImageArrayBaseRotationAnimation', i, jm_setSequence, [l_sequence],
    [nop]).

    
jmethod('JcImageArrayBaseRotationAnimation', i, jm_getSequence, [],
    [nop,
        ret(scall('JcPrimitiveIntUtil', jm_getArrayInstance, []))]).

    
jmethod('JcImageArrayBaseRotationAnimation', i, jm_setImageArray, [l_imageArray],
    [nop,
        set(fld(this, f_imageArray), l_imageArray),
        set(fld(this, f_totalFrames), alen(l_imageArray)),
        set(fld(this, f_circularIndexUtil), scall('JcCircularIndexUtil', jm_createInstance, [fld(this, f_totalFrames)]))]).

    
jmethod('JcImageArrayBaseRotationAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        do(send(l_graphics, jm_drawImage, [fld(this, f_currentImage), l_x, l_y, fld(this, f_anchor)]))]).

    
jmethod('JcImageArrayBaseRotationAnimation', i, jm_close, [],
    [nop,
        local(l_disposalUtil, scall('JcDisposalUtil', jm_getInstance, [])),
        local(l_size2, alen(fld(this, f_imageArray))),
        for([local(l_index, 0)], cmp(lt, l_index, l_size2), [do(pre(l_index, i, 1))], [
            do(send(l_disposalUtil, jm_disposeImage, [idx(fld(this, f_imageArray), l_index)]))]),
        local(l_size, alen(fld(this, f_originalImageArray))),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            do(send(l_disposalUtil, jm_disposeImage, [idx(fld(this, f_originalImageArray), l_index)]))]),
        do(send(l_disposalUtil, jm_disposeImage, [fld(this, f_currentImage)]))]).

    
jmethod('JcImageArrayBaseRotationAnimation', i, jm_finalize, [],
    [nop,
        local(l_disposalUtil, scall('JcDisposalUtil', jm_getInstance, [])),
        local(l_size2, alen(fld(this, f_imageArray))),
        for([local(l_index, 0)], cmp(lt, l_index, l_size2), [do(pre(l_index, i, 1))], [
            do(send(l_disposalUtil, jm_disposeImage, [idx(fld(this, f_imageArray), l_index)]))]),
        local(l_size, alen(fld(this, f_originalImageArray))),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            do(send(l_disposalUtil, jm_disposeImage, [idx(fld(this, f_originalImageArray), l_index)]))]),
        do(send(l_disposalUtil, jm_disposeImage, [fld(this, f_currentImage)]))]).

