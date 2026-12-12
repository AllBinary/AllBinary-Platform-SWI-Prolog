% Generated Code Do Not Modify

jclass('JcAllBinaryFlickerAndroidImageRotationAnimation', 'JcImageBaseRotationAnimation', [], [f_imageModifierUtil = null, f_androidImageUtil = null, f_matrix = null, f_halfWidth = 0, f_halfHeight = 0, f_increment = 0, f_originalImage = null], [], 'org.allbinary.animation.image', class).

jmethod('JcAllBinaryFlickerAndroidImageRotationAnimation', s, jclinit, [],
    [nop,
        do(scall('JcImageBaseRotationAnimation', jclinit, []))]).

    
jmethod('JcAllBinaryFlickerAndroidImageRotationAnimation', s, jnew, [l_originalImage, l_image, l_angleInfo, l_totalAngle, l_animationBehavior],
    [ret(alloc('JcAllBinaryFlickerAndroidImageRotationAnimation', jinit_JcAllBinaryFlickerAndroidImageRotationAnimation, [l_originalImage, l_image, l_angleInfo, l_totalAngle, l_animationBehavior], false))]).

jmethod('JcAllBinaryFlickerAndroidImageRotationAnimation', i, jinit_JcAllBinaryFlickerAndroidImageRotationAnimation, [l_originalImage, l_image, l_angleInfo, l_totalAngle, l_animationBehavior],
    [nop,
        do(nv(this, 'JcImageBaseRotationAnimation', jinit_JcImageBaseRotationAnimation, [l_image, l_angleInfo, l_totalAngle, l_animationBehavior])),
        set(fld(this, f_imageModifierUtil), scall('JcImageModifierUtil', jm_getInstanceOrCreate, [])),
        set(fld(this, f_androidImageUtil), scall('JcAndroidImageUtil', jm_getInstance, [])),
        set(fld(this, f_matrix), new('JcMatrix', [])),
        set(fld(this, f_originalImage), l_originalImage),
        set(fld(this, f_halfWidth), bin(i, shr, send(l_image, jm_getWidth, []), 1)),
        set(fld(this, f_halfHeight), bin(i, shr, send(l_image, jm_getHeight, []), 1)),
        set(fld(this, f_increment), send(send(fld(this, f_angleInfo), jm_getAngleIncrementInfo, []), jm_getAngleIncrement, []))]).

    
jmethod('JcAllBinaryFlickerAndroidImageRotationAnimation', i, jm_setBasicColorP, [l_basicColor],
    [nop,
        local(l_changed, false),
        if(or(eq(send(this, jm_getBasicColorP, []), null), ne(send(send(this, jm_getBasicColorP, []), jm_intValue, []), send(l_basicColor, jm_intValue, []))), [
            do(send(fld(this, f_imageModifierUtil), jm_setColor, [fld(this, f_originalImage), send(this, jm_getImage, []), 0, l_basicColor])),
            set(l_changed, true)], []),
        do(sup(this, 'JcImageBaseRotationAnimation', jm_setBasicColorP, [l_basicColor])),
        if(l_changed, [
            do(send(fld(this, f_matrix), jm_setRotate, [0.0, conv(d, fld(this, f_halfWidth)), conv(d, fld(this, f_halfHeight))])),
            do(send(this, jm_updateImage, []))], [])]).

    
jmethod('JcAllBinaryFlickerAndroidImageRotationAnimation', i, jm_changeBasicColor, [l_basicColor],
    [nop,
        do(send(this, jm_setBasicColorP, [l_basicColor]))]).

    
jmethod('JcAllBinaryFlickerAndroidImageRotationAnimation', i, jm_setAlpha, [l_alpha],
    [nop,
        local(l_changed, false),
        if(ne(fld(this, f_alphaP), l_alpha), [
            set(l_changed, true)], []),
        do(sup(this, 'JcImageBaseRotationAnimation', jm_setAlpha, [l_alpha])),
        do(send(fld(this, f_imageModifierUtil), jm_setAlpha, [fld(this, f_originalImage), send(this, jm_getImage, []), 0, fld(this, f_alphaP)])),
        if(l_changed, [
            do(send(fld(this, f_matrix), jm_setRotate, [0.0, conv(d, fld(this, f_halfWidth)), conv(d, fld(this, f_halfHeight))])),
            do(send(this, jm_updateImage, []))], [])]).

    
jmethod('JcAllBinaryFlickerAndroidImageRotationAnimation', i, jm_nextRotation, [],
    [nop,
        do(sup(this, 'JcImageBaseRotationAnimation', jm_nextRotation, [])),
        do(send(fld(this, f_matrix), jm_setRotate, [conv(d, fld(this, f_increment)), conv(d, fld(this, f_halfWidth)), conv(d, fld(this, f_halfHeight))])),
        do(send(this, jm_updateImage, []))]).

    
jmethod('JcAllBinaryFlickerAndroidImageRotationAnimation', i, jm_previousRotation, [],
    [nop,
        do(sup(this, 'JcImageBaseRotationAnimation', jm_previousRotation, [])),
        do(send(fld(this, f_matrix), jm_setRotate, [conv(d, neg(i, fld(this, f_increment))), conv(d, fld(this, f_halfWidth)), conv(d, fld(this, f_halfHeight))])),
        do(send(this, jm_updateImage, []))]).

    
jmethod('JcAllBinaryFlickerAndroidImageRotationAnimation', i, jm_updateImage, [],
    [nop,
        do(send(fld(this, f_androidImageUtil), jm_rotate, [send(this, jm_getImage, []), fld(this, f_originalImage), fld(this, f_matrix), fld(fld(this, f_imageModifierUtil), f_paint)]))]).

    
jmethod('JcAllBinaryFlickerAndroidImageRotationAnimation', i, jm_setFrame, [l_index],
    [nop,
        local(l_currentFrame, send(fld(this, f_circularIndexUtil), jm_getIndex, [])),
        do(send(fld(this, f_circularIndexUtil), jm_setIndex, [l_index])),
        local(l_newFrame, send(fld(this, f_circularIndexUtil), jm_getIndex, [])),
        do(send(fld(this, f_angleInfo), jm_adjustAngle, [l_newFrame])),
        do(send(fld(this, f_matrix), jm_setRotate, [bin(d, mul, conv(d, bin(i, sub, l_newFrame, l_currentFrame)), conv(d, fld(this, f_increment))), conv(d, fld(this, f_halfWidth)), conv(d, fld(this, f_halfHeight))])),
        do(send(this, jm_updateImage, []))]).

