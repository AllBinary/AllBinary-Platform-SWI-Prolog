% Generated Code Do Not Modify

jclass('JcAllBinaryNoFlickerAndroidImageRotationAnimation', 'JcImageBaseRotationAnimation', [], [f_imageModifierUtil = null, f_androidImageUtil = null, f_matrix = null, f_halfWidth = 0, f_halfHeight = 0, f_increment = 0, f_originalImage = null, f_twoImages = null, f_imageToShow = null, f_bufferedImageIndex = 0], [], 'org.allbinary.animation.image', class).

jmethod('JcAllBinaryNoFlickerAndroidImageRotationAnimation', s, jclinit, [],
    [nop,
        do(scall('JcImageBaseRotationAnimation', jclinit, []))]).

    
jmethod('JcAllBinaryNoFlickerAndroidImageRotationAnimation', s, jnew, [l_originalImage, l_image, l_angleInfo, l_totalAngle, l_animationBehavior],
    [ret(alloc('JcAllBinaryNoFlickerAndroidImageRotationAnimation', jinit_JcAllBinaryNoFlickerAndroidImageRotationAnimation, [l_originalImage, l_image, l_angleInfo, l_totalAngle, l_animationBehavior], false))]).

jmethod('JcAllBinaryNoFlickerAndroidImageRotationAnimation', i, jinit_JcAllBinaryNoFlickerAndroidImageRotationAnimation, [l_originalImage, l_image, l_angleInfo, l_totalAngle, l_animationBehavior],
    [nop,
        do(nv(this, 'JcImageBaseRotationAnimation', jinit_JcImageBaseRotationAnimation, [l_image, l_angleInfo, l_totalAngle, l_animationBehavior])),
        set(fld(this, f_imageModifierUtil), scall('JcImageModifierUtil', jm_getInstanceOrCreate, [])),
        set(fld(this, f_androidImageUtil), scall('JcAndroidImageUtil', jm_getInstance, [])),
        set(fld(this, f_matrix), new('JcMatrix', [])),
        set(fld(this, f_twoImages), newarr([2], null)),
        set(fld(this, f_originalImage), l_originalImage),
        set(fld(this, f_halfWidth), bin(i, shr, send(l_image, jm_getWidth, []), 1)),
        set(fld(this, f_halfHeight), bin(i, shr, send(l_image, jm_getHeight, []), 1)),
        set(fld(this, f_increment), send(send(fld(this, f_angleInfo), jm_getAngleIncrementInfo, []), jm_getAngleIncrement, [])),
        set(fld(this, f_imageToShow), l_image),
        set(idx(fld(this, f_twoImages), 0), l_image),
        set(idx(fld(this, f_twoImages), 1), send(scall('JcImageCopyUtil', jm_getInstance, []), jm_createImage, [l_image]))]).

    
jmethod('JcAllBinaryNoFlickerAndroidImageRotationAnimation', i, jm_setBasicColorP, [l_basicColor],
    [nop,
        local(l_changed, false),
        if(or(eq(send(this, jm_getBasicColorP, []), null), ne(send(send(this, jm_getBasicColorP, []), jm_intValue, []), send(l_basicColor, jm_intValue, []))), [
            do(send(fld(this, f_imageModifierUtil), jm_setColor, [fld(this, f_originalImage), fld(this, f_imageToShow), 0, l_basicColor])),
            set(l_changed, true)], []),
        do(sup(this, 'JcImageBaseRotationAnimation', jm_setBasicColorP, [l_basicColor])),
        if(l_changed, [
            do(send(fld(this, f_matrix), jm_setRotate, [0.0, conv(d, fld(this, f_halfWidth)), conv(d, fld(this, f_halfHeight))])),
            do(send(this, jm_updateImage, []))], [])]).

    
jmethod('JcAllBinaryNoFlickerAndroidImageRotationAnimation', i, jm_changeBasicColor, [l_basicColor],
    [nop,
        do(send(this, jm_setBasicColorP, [l_basicColor]))]).

    
jmethod('JcAllBinaryNoFlickerAndroidImageRotationAnimation', i, jm_setAlpha, [l_alpha],
    [nop,
        local(l_changed, false),
        if(ne(fld(this, f_alphaP), l_alpha), [
            set(l_changed, true)], []),
        do(sup(this, 'JcImageBaseRotationAnimation', jm_setAlpha, [l_alpha])),
        do(send(fld(this, f_imageModifierUtil), jm_setAlpha, [fld(this, f_originalImage), fld(this, f_imageToShow), 0, fld(this, f_alphaP)])),
        if(l_changed, [
            do(send(fld(this, f_matrix), jm_setRotate, [0.0, conv(d, fld(this, f_halfWidth)), conv(d, fld(this, f_halfHeight))])),
            do(send(this, jm_updateImage, []))], [])]).

    
jmethod('JcAllBinaryNoFlickerAndroidImageRotationAnimation', i, jm_nextRotation, [],
    [nop,
        do(sup(this, 'JcImageBaseRotationAnimation', jm_nextRotation, [])),
        do(send(fld(this, f_matrix), jm_setRotate, [conv(d, fld(this, f_increment)), conv(d, fld(this, f_halfWidth)), conv(d, fld(this, f_halfHeight))])),
        do(send(this, jm_updateImage, []))]).

    
jmethod('JcAllBinaryNoFlickerAndroidImageRotationAnimation', i, jm_previousRotation, [],
    [nop,
        do(sup(this, 'JcImageBaseRotationAnimation', jm_previousRotation, [])),
        do(send(fld(this, f_matrix), jm_setRotate, [conv(d, neg(i, fld(this, f_increment))), conv(d, fld(this, f_halfWidth)), conv(d, fld(this, f_halfHeight))])),
        do(send(this, jm_updateImage, []))]).

    
jmethod('JcAllBinaryNoFlickerAndroidImageRotationAnimation', i, jm_updateImage, [],
    [nop,
        do(send(fld(this, f_androidImageUtil), jm_rotate, [idx(fld(this, f_twoImages), fld(this, f_bufferedImageIndex)), fld(this, f_originalImage), fld(this, f_matrix), fld(fld(this, f_imageModifierUtil), f_paint)])),
        do(send(this, jm_swap, []))]).

    
jmethod('JcAllBinaryNoFlickerAndroidImageRotationAnimation', i, jm_setFrame, [l_index],
    [nop,
        local(l_currentFrame, send(fld(this, f_circularIndexUtil), jm_getIndex, [])),
        do(send(fld(this, f_circularIndexUtil), jm_setIndex, [l_index])),
        local(l_newFrame, send(fld(this, f_circularIndexUtil), jm_getIndex, [])),
        do(send(fld(this, f_angleInfo), jm_adjustAngle, [l_newFrame])),
        do(send(fld(this, f_matrix), jm_setRotate, [bin(d, mul, conv(d, bin(i, sub, l_newFrame, l_currentFrame)), conv(d, fld(this, f_increment))), conv(d, fld(this, f_halfWidth)), conv(d, fld(this, f_halfHeight))])),
        do(send(this, jm_updateImage, []))]).

    
jmethod('JcAllBinaryNoFlickerAndroidImageRotationAnimation', i, jm_swap, [],
    [nop,
        set(fld(this, f_imageToShow), idx(fld(this, f_twoImages), fld(this, f_bufferedImageIndex))),
        if(eq(fld(this, f_bufferedImageIndex), 0), [
            set(fld(this, f_bufferedImageIndex), 1)], [
            set(fld(this, f_bufferedImageIndex), 0)])]).

    
jmethod('JcAllBinaryNoFlickerAndroidImageRotationAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcImageBaseRotationAnimation', jm_paintXY, [l_graphics, l_x, l_y]))], []),
        do(send(l_graphics, jm_drawImage, [fld(this, f_imageToShow), l_x, l_y, fld(this, f_anchor)]))]).

