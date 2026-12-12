% Generated Code Do Not Modify

jclass('JcCollidableCharacterNoDamageBehavior', 'JcCollidableDestroyableDamageableBehavior', [], [], [], 'org.allbinary.game.layer.special', class).

jmethod('JcCollidableCharacterNoDamageBehavior', s, jclinit, [],
    [nop,
        do(scall('JcCollidableDestroyableDamageableBehavior', jclinit, []))]).

    
jmethod('JcCollidableCharacterNoDamageBehavior', s, jnew, [l_collidable],
    [ret(alloc('JcCollidableCharacterNoDamageBehavior', jinit_JcCollidableCharacterNoDamageBehavior, [l_collidable], false))]).

jmethod('JcCollidableCharacterNoDamageBehavior', i, jinit_JcCollidableCharacterNoDamageBehavior, [l_collidable],
    [nop,
        do(nv(this, 'JcCollidableDestroyableDamageableBehavior', jinit_JcCollidableDestroyableDamageableBehavior, [l_collidable]))]).

    
jmethod('JcCollidableCharacterNoDamageBehavior', i, jm_collide, [l_ownerLayer, l_collidableInterfaceCompositeInterface],
    [nop,
        if(any([and(ne(l_ownerLayer, null), not(inst(l_ownerLayer, 'JcCollidableCompositeLayer'))), and(ne(l_collidableInterfaceCompositeInterface, null), not(inst(l_collidableInterfaceCompositeInterface, 'JcCollidableCompositeLayer')))]), [ret(sup(this, 'JcCollidableDestroyableDamageableBehavior', jm_collide, [l_ownerLayer, l_collidableInterfaceCompositeInterface]))], []),
        local(l_collisionTypeFactory, scall('JcCollisionTypeFactory', jm_getInstance, [])),
        local(l_collisionType, send(send(l_collidableInterfaceCompositeInterface, jm_getCollidableInferface, []), jm_getCollisionTypeWith, [l_ownerLayer])),
        if(eq(l_collisionType, fld(l_collisionTypeFactory, f_PICKUP)), [
            local(l_collidableDestroyableDamageableLayer, l_ownerLayer),
            do(send(send(l_collidableDestroyableDamageableLayer, jm_getPickupBehavior, []), jm_doPickupLayer, [l_collidableInterfaceCompositeInterface]))], [])]).

    
jmethod('JcCollidableCharacterNoDamageBehavior', i, jm_collideInterface, [l_ownerLayer, l_collidableInterfaceCompositeInterface],
    [nop,
        if(any([and(ne(l_ownerLayer, null), not(inst(l_ownerLayer, 'JcCollidableCompositeLayer')))]), [ret(sup(this, 'JcCollidableDestroyableDamageableBehavior', jm_collideInterface, [l_ownerLayer, l_collidableInterfaceCompositeInterface]))], []),
        do(scall('JcForcedLogUtil', jm_log, [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED), this]))]).

