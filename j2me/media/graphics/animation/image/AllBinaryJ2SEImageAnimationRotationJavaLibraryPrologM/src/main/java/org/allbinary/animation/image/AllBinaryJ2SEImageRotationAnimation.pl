% Generated Code Do Not Modify

jclass('JcAllBinaryJ2SEImageRotationAnimation', 'JcImageBaseRotationAnimation', [], [f_imageRotationUtil = null, f_imageModifierUtil = null, f_realOriginalImage = null, f_originalImageArray = null, f_twoImages = null, f_imageToShow = null, f_bufferedImageIndex = 0, f_lastScaleX = 0.0, f_lastScaleY = 0.0, f_scaleX = 0.0, f_scaleY = 0.0, f_maxScaleX = 0.0, f_maxScaleY = 0.0, f_alphaProcessor = null, f_setColorProcessor = null, f_changeColorProcessor = null, f_scaleProcessor = null], [], 'org.allbinary.animation.image', class).

jmethod('JcAllBinaryJ2SEImageRotationAnimation', s, jclinit, [],
    [nop,
        do(scall('JcImageBaseRotationAnimation', jclinit, []))]).

    
jmethod('JcAllBinaryJ2SEImageRotationAnimation', s, jnew, [l_originalImage, l_image, l_angleInfo, l_totalAngle, l_animationBehavior],
    [ret(alloc('JcAllBinaryJ2SEImageRotationAnimation', jinit_JcAllBinaryJ2SEImageRotationAnimation, [l_originalImage, l_image, l_angleInfo, l_totalAngle, l_animationBehavior], false))]).

jmethod('JcAllBinaryJ2SEImageRotationAnimation', i, jinit_JcAllBinaryJ2SEImageRotationAnimation, [l_originalImage, l_image, l_angleInfo, l_totalAngle, l_animationBehavior],
    [nop,
        do(nv(this, 'JcImageBaseRotationAnimation', jinit_JcImageBaseRotationAnimation, [l_image, l_angleInfo, l_totalAngle, l_animationBehavior])),
        set(fld(this, f_imageRotationUtil), scall('JcImageRotationUtil', jm_getInstance, [])),
        set(fld(this, f_imageModifierUtil), scall('JcImageModifierUtil', jm_getInstanceOrCreate, [])),
        set(fld(this, f_originalImageArray), newarr([1], null)),
        set(fld(this, f_twoImages), newarr([2], null)),
        set(fld(this, f_lastScaleX), 1.0),
        set(fld(this, f_lastScaleY), 1.0),
        set(fld(this, f_scaleX), 1.0),
        set(fld(this, f_scaleY), 1.0),
        set(fld(this, f_alphaProcessor), scall('JcModifierBaseProcessor', jm_getInstance, [])),
        set(fld(this, f_setColorProcessor), scall('JcModifierBaseProcessor', jm_getInstance, [])),
        set(fld(this, f_changeColorProcessor), scall('JcModifierBaseProcessor', jm_getInstance, [])),
        set(fld(this, f_scaleProcessor), scall('JcScaleProcessor', jm_getInstance, [])),
        set(fld(this, f_realOriginalImage), l_originalImage),
        set(idx(fld(this, f_originalImageArray), 0), l_originalImage),
        set(fld(this, f_imageToShow), l_image),
        set(idx(fld(this, f_twoImages), 0), l_image),
        set(idx(fld(this, f_twoImages), 1), send(scall('JcImageCopyUtil', jm_getInstance, []), jm_createImageForRotation, [l_image]))]).

    
jmethod('JcAllBinaryJ2SEImageRotationAnimation', i, jm_setBasicColorP, [l_basicColor],
    [nop,
        local(l_changed, false),
        if(or(eq(send(this, jm_getBasicColorP, []), null), ne(send(send(this, jm_getBasicColorP, []), jm_intValue, []), send(l_basicColor, jm_intValue, []))), [
            set(l_changed, true)], []),
        do(sup(this, 'JcImageBaseRotationAnimation', jm_setBasicColorP, [l_basicColor])),
        if(l_changed, [
            set(fld(this, f_setColorProcessor), scall('JcSetColorProcessor', jm_getInstance, [])),
            do(send(this, jm_updateImage, []))], [])]).

    
jmethod('JcAllBinaryJ2SEImageRotationAnimation', i, jm_changeBasicColor, [l_basicColor],
    [nop,
        local(l_changed, false),
        if(or(eq(send(this, jm_getChangeBasicColor, []), null), ne(send(send(this, jm_getChangeBasicColor, []), jm_intValue, []), send(l_basicColor, jm_intValue, []))), [
            set(l_changed, true)], []),
        do(sup(this, 'JcImageBaseRotationAnimation', jm_changeBasicColor, [l_basicColor])),
        if(l_changed, [
            set(fld(this, f_changeColorProcessor), scall('JcChangeColorProcessor', jm_getInstance, [])),
            do(send(this, jm_updateImage, []))], [])]).

    
jmethod('JcAllBinaryJ2SEImageRotationAnimation', i, jm_setAlpha, [l_alpha],
    [nop,
        local(l_changed, false),
        if(ne(fld(this, f_alphaP), l_alpha), [
            set(l_changed, true)], []),
        do(sup(this, 'JcImageBaseRotationAnimation', jm_setAlpha, [l_alpha])),
        if(l_changed, [
            set(fld(this, f_alphaProcessor), scall('JcAlphaProcessor', jm_getInstance, [])),
            do(send(this, jm_updateImage, []))], [])]).

    
jmethod('JcAllBinaryJ2SEImageRotationAnimation', i, jm_setScale, [l_scaleX, l_scaleY],
    [nop,
        set(fld(this, f_scaleX), l_scaleX),
        set(fld(this, f_scaleY), l_scaleY),
        if(or(ne(fld(this, f_scaleX), fld(this, f_lastScaleX)), ne(fld(this, f_scaleY), fld(this, f_lastScaleY))), [
            do(send(fld(this, f_scaleProcessor), jm_update, [fld(this, f_realOriginalImage), fld(this, f_originalImageArray), fld(this, f_twoImages), fld(this, f_bufferedImageIndex), fld(this, f_scaleX), fld(this, f_scaleY), fld(this, f_maxScaleX), fld(this, f_maxScaleY)])),
            do(send(this, jm_updateImage, []))], []),
        set(fld(this, f_lastScaleX), fld(this, f_scaleX)),
        set(fld(this, f_lastScaleY), fld(this, f_scaleY))]).

    
jmethod('JcAllBinaryJ2SEImageRotationAnimation', i, jm_setMaxScale, [l_maxScaleX, l_maxScaleY],
    [nop,
        set(fld(this, f_maxScaleX), l_maxScaleX),
        set(fld(this, f_maxScaleY), l_maxScaleY),
        do(send(fld(this, f_scaleProcessor), jm_update, [fld(this, f_realOriginalImage), fld(this, f_originalImageArray), fld(this, f_twoImages), fld(this, f_bufferedImageIndex), fld(this, f_scaleX), fld(this, f_scaleY), fld(this, f_maxScaleX), fld(this, f_maxScaleY)])),
        do(send(this, jm_updateImage, []))]).

    
jmethod('JcAllBinaryJ2SEImageRotationAnimation', i, jm_nextRotation, [],
    [nop,
        do(sup(this, 'JcImageBaseRotationAnimation', jm_nextRotation, [])),
        do(send(this, jm_updateImage, []))]).

    
jmethod('JcAllBinaryJ2SEImageRotationAnimation', i, jm_previousRotation, [],
    [nop,
        do(sup(this, 'JcImageBaseRotationAnimation', jm_previousRotation, [])),
        do(send(this, jm_updateImage, []))]).

    
jmethod('JcAllBinaryJ2SEImageRotationAnimation', i, jm_updateImage, [],
    [nop,
        do(send(fld(this, f_imageRotationUtil), jm_rotateImage, [idx(fld(this, f_originalImageArray), 0), idx(fld(this, f_twoImages), fld(this, f_bufferedImageIndex)), bin(i, add, conv(i, send(fld(this, f_angleInfo), jm_getAngle, [])), 90)])),
        do(send(fld(this, f_alphaProcessor), jm_updateAlpha, [fld(this, f_imageModifierUtil), sf('JcNullImage', 'NULL_IMAGE'), idx(fld(this, f_twoImages), fld(this, f_bufferedImageIndex)), 0, fld(this, f_alphaP)])),
        do(send(fld(this, f_setColorProcessor), jm_updateColor, [fld(this, f_imageModifierUtil), sf('JcNullImage', 'NULL_IMAGE'), idx(fld(this, f_twoImages), fld(this, f_bufferedImageIndex)), 0, fld(this, f_basicColor)])),
        do(send(fld(this, f_changeColorProcessor), jm_updateColor, [fld(this, f_imageModifierUtil), sf('JcNullImage', 'NULL_IMAGE'), idx(fld(this, f_twoImages), fld(this, f_bufferedImageIndex)), 0, fld(this, f_changeBasicColorP)])),
        do(send(this, jm_swap, []))]).

    
jmethod('JcAllBinaryJ2SEImageRotationAnimation', i, jm_setFrame, [l_index],
    [nop,
        do(sup(this, 'JcImageBaseRotationAnimation', jm_setFrame, [l_index])),
        do(send(this, jm_updateImage, []))]).

    
jmethod('JcAllBinaryJ2SEImageRotationAnimation', i, jm_swap, [],
    [nop,
        set(fld(this, f_imageToShow), idx(fld(this, f_twoImages), fld(this, f_bufferedImageIndex))),
        if(eq(fld(this, f_bufferedImageIndex), 0), [
            set(fld(this, f_bufferedImageIndex), 1)], [
            set(fld(this, f_bufferedImageIndex), 0)])]).

    
jmethod('JcAllBinaryJ2SEImageRotationAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcImageBaseRotationAnimation', jm_paintXY, [l_graphics, l_x, l_y]))], []),
        do(send(l_graphics, jm_drawImage, [fld(this, f_imageToShow), l_x, l_y, fld(this, f_anchor)]))]).

    
jmethod('JcAllBinaryJ2SEImageRotationAnimation', i, jm_close, [],
    [nop,
        do(sup(this, 'JcImageBaseRotationAnimation', jm_close, [])),
        local(l_disposalUtil, scall('JcDisposalUtil', jm_getInstance, [])),
        local(l_size2, alen(fld(this, f_twoImages))),
        for([local(l_index, 0)], cmp(lt, l_index, l_size2), [do(pre(l_index, i, 1))], [
            do(send(l_disposalUtil, jm_disposeImage, [idx(fld(this, f_twoImages), l_index)]))]),
        local(l_size, alen(fld(this, f_originalImageArray))),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            do(send(l_disposalUtil, jm_disposeImage, [idx(fld(this, f_originalImageArray), l_index)]))]),
        do(send(l_disposalUtil, jm_disposeImage, [fld(this, f_realOriginalImage)])),
        do(send(l_disposalUtil, jm_disposeImage, [fld(this, f_imageToShow)]))]).

    
jmethod('JcAllBinaryJ2SEImageRotationAnimation', i, jm_finalize, [],
    [nop,
        do(sup(this, 'JcImageBaseRotationAnimation', jm_finalize, [])),
        local(l_disposalUtil, scall('JcDisposalUtil', jm_getInstance, [])),
        local(l_size2, alen(fld(this, f_twoImages))),
        for([local(l_index, 0)], cmp(lt, l_index, l_size2), [do(pre(l_index, i, 1))], [
            do(send(l_disposalUtil, jm_disposeImage, [idx(fld(this, f_twoImages), l_index)]))]),
        local(l_size, alen(fld(this, f_originalImageArray))),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            do(send(l_disposalUtil, jm_disposeImage, [idx(fld(this, f_originalImageArray), l_index)]))]),
        do(send(l_disposalUtil, jm_disposeImage, [fld(this, f_realOriginalImage)])),
        do(send(l_disposalUtil, jm_disposeImage, [fld(this, f_imageToShow)]))]).

