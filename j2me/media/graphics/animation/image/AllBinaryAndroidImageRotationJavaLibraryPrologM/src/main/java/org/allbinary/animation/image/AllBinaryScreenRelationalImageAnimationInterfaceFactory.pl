% Generated Code Do Not Modify

jclass('JcAllBinaryScreenRelationalImageAnimationInterfaceFactory', 'JcBaseImageAnimationFactory', [], [f_lastImage = null], [], 'org.allbinary.animation.image', class).

jmethod('JcAllBinaryScreenRelationalImageAnimationInterfaceFactory', s, jclinit, [],
    [nop,
        do(scall('JcBaseImageAnimationFactory', jclinit, []))]).

    
jmethod('JcAllBinaryScreenRelationalImageAnimationInterfaceFactory', s, jnew, [l_image, l_animationBehaviorFactory],
    [ret(alloc('JcAllBinaryScreenRelationalImageAnimationInterfaceFactory', jinit_JcAllBinaryScreenRelationalImageAnimationInterfaceFactory, [l_image, l_animationBehaviorFactory], false))]).

jmethod('JcAllBinaryScreenRelationalImageAnimationInterfaceFactory', i, jinit_JcAllBinaryScreenRelationalImageAnimationInterfaceFactory, [l_image, l_animationBehaviorFactory],
    [nop,
        do(nv(this, 'JcBaseImageAnimationFactory', jinit_JcBaseImageAnimationFactory, [l_image, scall('JcPrimitiveIntUtil', jm_getArrayInstance, []), 0, 0, 0, 0, l_animationBehaviorFactory])),
        set(fld(this, f_lastImage), sf('JcNullImage', 'NULL_IMAGE')),
        if(ne(fld(this, f_lastImage), sf('JcNullImage', 'NULL_IMAGE')), [
            local(l_androidImageInterface, fld(this, f_lastImage)),
            do(send(send(l_androidImageInterface, jm_getBitmap, []), jm_recycle, []))], []),
        local(l_scale, send(scall('JcScreenRelationalUtil', jm_getInstance, []), jm_getScaleImage, [l_image])),
        set(fld(this, f_lastImage), send(scall('JcImageScaleUtil', jm_getInstance, []), jm_createImage, [scall('JcGameFeatureImageCacheFactory', jm_getInstance, []), send(this, jm_getImage, []), l_scale, l_scale, false]))]).

    
jmethod('JcAllBinaryScreenRelationalImageAnimationInterfaceFactory', i, jm_getInstance, [l_instanceId],
    [nop,
        ret(new('JcImageAnimation', [fld(this, f_lastImage), send(fld(this, f_animationBehaviorFactory), jm_getOrCreateInstance, [])]))]).

