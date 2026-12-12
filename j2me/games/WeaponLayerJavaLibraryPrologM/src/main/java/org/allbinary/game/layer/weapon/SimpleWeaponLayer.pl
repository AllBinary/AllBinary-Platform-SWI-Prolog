% Generated Code Do Not Modify

jclass('JcSimpleWeaponLayer', 'JcWeaponLayer', [], [], [], 'org.allbinary.game.layer.weapon', class).

jmethod('JcSimpleWeaponLayer', s, jclinit, [],
    [nop,
        do(scall('JcWeaponLayer', jclinit, []))]).

    
jmethod('JcSimpleWeaponLayer', s, jm_createDestroyed, [],
    [nop,
        ret(send(send(scall('JcFeaturedAnimationInterfaceFactoryInterfaceFactory', jm_getInstance, []), jm_getProcedural, [fld(scall('JcExplosionResources', jm_getInstance, []), f_THIRD_EXPLOSION_RESOURCE)]), jm_getInstanceAnimation, [send(scall('JcNullIndexedAnimationFactory', jm_getFactoryInstance, []), jm_getInstance, [0])]))]).

    
jmethod('JcSimpleWeaponLayer', s, jnew, [l_name, l_remoteInfo, l_multiPlayerType, l_movement, l_animationInterface, l_destroyedAnimationInterface, l_rectangle, l_viewPosition],
    [ret(alloc('JcSimpleWeaponLayer', jinit_JcSimpleWeaponLayer, [l_name, l_remoteInfo, l_multiPlayerType, l_movement, l_animationInterface, l_destroyedAnimationInterface, l_rectangle, l_viewPosition], false))]).

jmethod('JcSimpleWeaponLayer', i, jinit_JcSimpleWeaponLayer, [l_name, l_remoteInfo, l_multiPlayerType, l_movement, l_animationInterface, l_destroyedAnimationInterface, l_rectangle, l_viewPosition],
    [nop,
        do(nv(this, 'JcWeaponLayer', jinit_JcWeaponLayer, [l_name, l_remoteInfo, l_multiPlayerType, l_movement, l_animationInterface, l_destroyedAnimationInterface, l_rectangle, l_viewPosition])),
        do(send(this, jm_setCollidableInferface, [new('JcCollidableWeaponBehavior', [true])]))]).

