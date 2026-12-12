% Generated Code Do Not Modify

jclass('JcBaseImageAnimationFactory', 'JObject', ['JcAnimationInterfaceFactoryInterface'], [f_animationFactoryImageScaleUtil = null, f_image = null, f_animationBehaviorFactory = null, f_sequenceArray = null, f_animationFactoryInitializationVisitor = null, f_scaleProperties = null], [], 'org.allbinary.animation.image', class).

jmethod('JcBaseImageAnimationFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcBaseImageAnimationFactory', s, jm_createFactoryBase, [l_image, l_sequenceArray, l_width, l_height, l_animationBehaviorFactory],
    [nop,
        ret(new('JcBaseImageAnimationFactory', [l_image, l_sequenceArray, l_width, l_height, 0, 0, l_animationBehaviorFactory]))]).

    
jmethod('JcBaseImageAnimationFactory', s, jnew, [l_image, l_sequenceArray, l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory],
    [ret(alloc('JcBaseImageAnimationFactory', jinit_JcBaseImageAnimationFactory, [l_image, l_sequenceArray, l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory], false))]).

jmethod('JcBaseImageAnimationFactory', i, jinit_JcBaseImageAnimationFactory, [l_image, l_sequenceArray, l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_animationFactoryImageScaleUtil), scall('JcAnimationFactoryImageScaleUtil', jm_getInstance, [])),
        set(fld(this, f_scaleProperties), sf('JcScaleProperties', 'instance')),
        set(fld(this, f_animationFactoryInitializationVisitor), new('JcAnimationFactoryInitializationVisitor', [])),
        set(fld(this, f_image), l_image),
        set(fld(fld(this, f_animationFactoryInitializationVisitor), f_width), l_width),
        set(fld(fld(this, f_animationFactoryInitializationVisitor), f_height), l_height),
        set(fld(this, f_animationBehaviorFactory), l_animationBehaviorFactory),
        set(fld(this, f_sequenceArray), l_sequenceArray),
        set(fld(fld(this, f_animationFactoryInitializationVisitor), f_dx), l_dx),
        set(fld(fld(this, f_animationFactoryInitializationVisitor), f_dy), l_dy)]).

    
jmethod('JcBaseImageAnimationFactory', i, jm_getInstance, [l_instanceId],
    [nop,
        ret(send(scall('JcNullAnimationFactory', jm_getFactoryInstance, []), jm_getInstance, [l_instanceId]))]).

    
jmethod('JcBaseImageAnimationFactory', i, jm_getImage, [],
    [nop,
        ret(fld(this, f_image))]).

    
jmethod('JcBaseImageAnimationFactory', i, jm_getSequenceArray, [],
    [nop,
        ret(fld(this, f_sequenceArray))]).

    
jmethod('JcBaseImageAnimationFactory', i, jm_setInitialScale, [l_scaleProperties],
    [nop,
        set(fld(this, f_scaleProperties), l_scaleProperties),
        if(fld(fld(this, f_scaleProperties), f_shouldScale), [
            set(fld(fld(this, f_scaleProperties), f_scaleWidth), conv(i, bin(d, mul, conv(d, fld(fld(this, f_animationFactoryInitializationVisitor), f_width)), fld(fld(this, f_scaleProperties), f_scaleX)))),
            set(fld(fld(this, f_scaleProperties), f_scaleHeight), conv(i, bin(d, mul, conv(d, fld(fld(this, f_animationFactoryInitializationVisitor), f_height)), fld(fld(this, f_scaleProperties), f_scaleY))))], [])]).

    
jmethod('JcBaseImageAnimationFactory', i, jm_getAnimationFactoryInitializationVisitorP, [],
    [nop,
        ret(fld(this, f_animationFactoryInitializationVisitor))]).

    
jmethod('JcBaseImageAnimationFactory', i, jm_getScalePropertiesP, [],
    [nop,
        ret(fld(this, f_scaleProperties))]).

    
jmethod('JcBaseImageAnimationFactory', i, jm_toString, [],
    [nop,
        local(l_commonSeps, scall('JcCommonSeps', jm_getInstance, [])),
        local(l_commonLabels, scall('JcCommonLabels', jm_getInstance, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [sup(this, 'JObject', jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonLabels, f_HEIGHT_LABEL)])),
        do(send(l_stringBuffer, jm_appendint, [send(fld(this, f_image), jm_getHeight, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_animationFactoryInitializationVisitor), jm_toString, [])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

