% Generated Code Do Not Modify

jclass('JcDamageWeaponLayer', 'JcWeaponLayer', [], [], [], 'org.allbinary.game.layer.weapon', class).

jmethod('JcDamageWeaponLayer', s, jclinit, [],
    [nop,
        do(scall('JcWeaponLayer', jclinit, []))]).

    
jmethod('JcDamageWeaponLayer', s, jnew, [l_name, l_remoteInfo, l_movement, l_animationInterface, l_destroyedAnimationInterface, l_rectangle, l_viewPosition, l_username, l_actorSessionId, l_id, l_multiPlayerType],
    [ret(alloc('JcDamageWeaponLayer', jinit_JcDamageWeaponLayer, [l_name, l_remoteInfo, l_movement, l_animationInterface, l_destroyedAnimationInterface, l_rectangle, l_viewPosition, l_username, l_actorSessionId, l_id, l_multiPlayerType], false))]).

jmethod('JcDamageWeaponLayer', i, jinit_JcDamageWeaponLayer, [l_name, l_remoteInfo, l_movement, l_animationInterface, l_destroyedAnimationInterface, l_rectangle, l_viewPosition, l_username, l_actorSessionId, l_id, l_multiPlayerType],
    [nop,
        do(nv(this, 'JcWeaponLayer', jinit_JcWeaponLayer, [l_name, l_remoteInfo, l_multiPlayerType, l_movement, l_animationInterface, l_destroyedAnimationInterface, l_rectangle, l_viewPosition])),
        do(send(this, jm_setCollidableInferface, [new('JcCollidableDamageWeaponBehavior', [true])]))]).

