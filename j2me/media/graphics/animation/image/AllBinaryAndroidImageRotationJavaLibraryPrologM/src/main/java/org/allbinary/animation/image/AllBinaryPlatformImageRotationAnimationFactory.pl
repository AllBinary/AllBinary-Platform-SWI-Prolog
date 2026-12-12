% Generated Code Do Not Modify

jclass('JcAllBinaryPlatformImageRotationAnimationFactory', 'JcAllBinaryAndroidImageRotationAnimationFactory', [], [], [], 'org.allbinary.animation.image', class).

jmethod('JcAllBinaryPlatformImageRotationAnimationFactory', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryAndroidImageRotationAnimationFactory', jclinit, []))]).

    
jmethod('JcAllBinaryPlatformImageRotationAnimationFactory', s, jnew, [l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory, l_resizeCanvasForRotation],
    [ret(alloc('JcAllBinaryPlatformImageRotationAnimationFactory', jinit_JcAllBinaryPlatformImageRotationAnimationFactory, [l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory, l_resizeCanvasForRotation], false))]).

jmethod('JcAllBinaryPlatformImageRotationAnimationFactory', i, jinit_JcAllBinaryPlatformImageRotationAnimationFactory, [l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory, l_resizeCanvasForRotation],
    [nop,
        do(nv(this, 'JcAllBinaryAndroidImageRotationAnimationFactory', jinit_JcAllBinaryAndroidImageRotationAnimationFactory, [l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory, l_resizeCanvasForRotation]))]).

