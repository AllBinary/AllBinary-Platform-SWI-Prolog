% Generated Code Do Not Modify

jclass('JcAllBinaryArrayImageRotationAnimationFactory', 'JcBaseImageAnimationFactory', [], [f_imageArray = null, f_angleIncrement = 0], [], 'org.allbinary.animation.image', class).

jmethod('JcAllBinaryArrayImageRotationAnimationFactory', s, jclinit, [],
    [nop,
        do(scall('JcBaseImageAnimationFactory', jclinit, []))]).

    
jmethod('JcAllBinaryArrayImageRotationAnimationFactory', s, jm_createFactory, [l_image, l_dx, l_dy],
    [nop,
        local(l_arrayImageRotationAnimationFactory, new('JcAllBinaryArrayImageRotationAnimationFactory', [l_image, send(l_image, jm_getWidth, []), send(l_image, jm_getHeight, []), bin(i, div, conv(i, fld(scall('JcAngleFactory', jm_getInstance, []), f_TOTAL_ANGLE)), send(scall('JcGameConfigurationCentral', jm_getInstance, []), jm_getGameControlFidelity, [])), scall('JcAnimationBehaviorFactory', jm_getInstance, [])])),
        do(send(l_arrayImageRotationAnimationFactory, jm_initDXY, [l_dx, l_dy])),
        ret(l_arrayImageRotationAnimationFactory)]).

    
jmethod('JcAllBinaryArrayImageRotationAnimationFactory', s, jm_createFactoryA, [l_image, l_dx, l_dy, l_angleIncrement],
    [nop,
        local(l_arrayImageRotationAnimationFactory, new('JcAllBinaryArrayImageRotationAnimationFactory', [l_image, send(l_image, jm_getWidth, []), send(l_image, jm_getHeight, []), l_angleIncrement, scall('JcAnimationBehaviorFactory', jm_getInstance, [])])),
        do(send(l_arrayImageRotationAnimationFactory, jm_initDXY, [l_dx, l_dy])),
        ret(l_arrayImageRotationAnimationFactory)]).

    
jmethod('JcAllBinaryArrayImageRotationAnimationFactory', s, jnew, [l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory],
    [ret(alloc('JcAllBinaryArrayImageRotationAnimationFactory', jinit_JcAllBinaryArrayImageRotationAnimationFactory, [l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory], false))]).

jmethod('JcAllBinaryArrayImageRotationAnimationFactory', i, jinit_JcAllBinaryArrayImageRotationAnimationFactory, [l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory],
    [nop,
        do(nv(this, 'JcBaseImageAnimationFactory', jinit_JcBaseImageAnimationFactory, [l_image, scall('JcPrimitiveIntUtil', jm_getArrayInstance, []), l_width, l_height, 0, 0, l_animationBehaviorFactory])),
        set(fld(this, f_imageArray), sf('JcNullImage', 'NULL_IMAGE_ARRAY')),
        set(fld(this, f_angleIncrement), l_angleIncrement),
        do(send(this, jm_init, []))]).

    
jmethod('JcAllBinaryArrayImageRotationAnimationFactory', i, jm_init, [],
    [nop,
        do(send(this, jm_setImageArray, [send(scall('JcImageToRotationImageArrayUtil', jm_getInstance, []), jm_generate, [send(this, jm_getImage, []), send(this, jm_getAngleIncrement, []), conv(i, fld(scall('JcAngleFactory', jm_getInstance, []), f_TOTAL_ANGLE))])]))]).

    
jmethod('JcAllBinaryArrayImageRotationAnimationFactory', i, jm_initDXY, [l_dx, l_dy],
    [nop,
        set(fld(fld(this, f_animationFactoryInitializationVisitor), f_dx), l_dx),
        set(fld(fld(this, f_animationFactoryInitializationVisitor), f_dy), l_dy),
        set(fld(fld(this, f_animationFactoryInitializationVisitor), f_originalDx), l_dx),
        set(fld(fld(this, f_animationFactoryInitializationVisitor), f_originalDy), l_dy)]).

    
jmethod('JcAllBinaryArrayImageRotationAnimationFactory', i, jm_getInstance, [l_instanceId],
    [nop,
        local(l_scaledImageArray, newarr([alen(fld(this, f_imageArray))], null)),
        local(l_size, alen(l_scaledImageArray)),
        local(l_image, send(this, jm_getImage, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(idx(l_scaledImageArray, l_index), send(fld(this, f_animationFactoryImageScaleUtil), jm_createImage, [l_image, send(l_image, jm_getWidth, []), send(l_image, jm_getHeight, []), fld(fld(this, f_scaleProperties), f_scaleWidth), fld(fld(this, f_scaleProperties), f_scaleHeight)]))]),
        if(or(ne(fld(fld(this, f_animationFactoryInitializationVisitor), f_dx), 0), ne(fld(fld(this, f_animationFactoryInitializationVisitor), f_dy), 0)), [
            do(send(fld(this, f_animationFactoryImageScaleUtil), jm_processAdjust, [this])),
            ret(new('JcAdjustedImageArrayRotationAnimation', [l_scaledImageArray, scall('JcAngleInfo', jm_getInstance, [conv(s, send(this, jm_getAngleIncrement, []))]), conv(i, fld(scall('JcAngleFactory', jm_getInstance, []), f_TOTAL_ANGLE)), fld(fld(this, f_animationFactoryInitializationVisitor), f_dx), fld(fld(this, f_animationFactoryInitializationVisitor), f_dy), send(fld(this, f_animationBehaviorFactory), jm_getOrCreateInstance, [])]))], [
            ret(new('JcImageArrayRotationAnimation', [l_scaledImageArray, scall('JcAngleInfo', jm_getInstance, [conv(s, send(this, jm_getAngleIncrement, []))]), conv(i, fld(scall('JcAngleFactory', jm_getInstance, []), f_TOTAL_ANGLE)), send(fld(this, f_animationBehaviorFactory), jm_getOrCreateInstance, [])]))])]).

    
jmethod('JcAllBinaryArrayImageRotationAnimationFactory', i, jm_setImageArray, [l_imageArray],
    [nop,
        set(fld(this, f_imageArray), l_imageArray)]).

    
jmethod('JcAllBinaryArrayImageRotationAnimationFactory', i, jm_getAngleIncrement, [],
    [nop,
        ret(fld(this, f_angleIncrement))]).

