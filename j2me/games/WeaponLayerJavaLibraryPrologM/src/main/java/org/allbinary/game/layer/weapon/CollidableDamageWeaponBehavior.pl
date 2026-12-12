% Generated Code Do Not Modify

jclass('JcCollidableDamageWeaponBehavior', 'JcCollidableDestroyableDamageableBehavior', [], [f_collided = false, f_collisionHelper = null], [], 'org.allbinary.game.layer.weapon', class).

jmethod('JcCollidableDamageWeaponBehavior', s, jclinit, [],
    [nop,
        do(scall('JcCollidableDestroyableDamageableBehavior', jclinit, []))]).

    
jmethod('JcCollidableDamageWeaponBehavior', s, jnew, [l_collidable],
    [ret(alloc('JcCollidableDamageWeaponBehavior', jinit_JcCollidableDamageWeaponBehavior, [l_collidable], false))]).

jmethod('JcCollidableDamageWeaponBehavior', i, jinit_JcCollidableDamageWeaponBehavior, [l_collidable],
    [nop,
        do(nv(this, 'JcCollidableDestroyableDamageableBehavior', jinit_JcCollidableDestroyableDamageableBehavior, [l_collidable])),
        do(send(this, jm_setCollided, [false])),
        do(send(this, jm_setCollidable, [true])),
        set(fld(this, f_collisionHelper), scall('JcCollidableHelperFactory', jm_getInstance, []))]).

    
jmethod('JcCollidableDamageWeaponBehavior', i, jm_init, [l_sourceLayerInterface],
    [nop,
        do(send(this, jm_setCollided, [false])),
        do(send(fld(this, f_collisionHelper), jm_setOwnerLayerInterface, [l_sourceLayerInterface]))]).

    
jmethod('JcCollidableDamageWeaponBehavior', i, jm_isCollision, [l_ownerLayer, l_collisionLayer],
    [nop,
        if(any([and(ne(l_ownerLayer, null), not(inst(l_ownerLayer, 'JcCollidableCompositeLayer'))), and(ne(l_collisionLayer, null), not(inst(l_collisionLayer, 'JcCollidableCompositeLayer')))]), [ret(sup(this, 'JcCollidableDestroyableDamageableBehavior', jm_isCollision, [l_ownerLayer, l_collisionLayer]))], []),
        if(send(fld(this, f_collisionHelper), jm_isCollidable, [l_collisionLayer]), [
            if(ne(idx(send(l_ownerLayer, jm_getGroupInterface, []), 0), idx(send(l_collisionLayer, jm_getGroupInterface, []), 0)), [
                ret(sup(this, 'JcCollidableDestroyableDamageableBehavior', jm_isCollision, [l_ownerLayer, l_collisionLayer]))], [])], []),
        ret(false)]).

    
jmethod('JcCollidableDamageWeaponBehavior', i, jm_collide, [l_ownerLayer, l_collisionLayer],
    [nop,
        if(any([and(ne(l_ownerLayer, null), not(inst(l_ownerLayer, 'JcCollidableCompositeLayer'))), and(ne(l_collisionLayer, null), not(inst(l_collisionLayer, 'JcCollidableCompositeLayer')))]), [ret(sup(this, 'JcCollidableDestroyableDamageableBehavior', jm_collide, [l_ownerLayer, l_collisionLayer]))], []),
        do(sup(this, 'JcCollidableDestroyableDamageableBehavior', jm_collide, [l_ownerLayer, l_collisionLayer])),
        set(fld(this, f_collided), true)]).

    
jmethod('JcCollidableDamageWeaponBehavior', i, jm_isCollisionInterface, [l_ownerLayer, l_collidableInterfaceCompositeInterface],
    [nop,
        if(any([and(ne(l_ownerLayer, null), not(inst(l_ownerLayer, 'JcCollidableCompositeLayer')))]), [ret(sup(this, 'JcCollidableDestroyableDamageableBehavior', jm_isCollisionInterface, [l_ownerLayer, l_collidableInterfaceCompositeInterface]))], []),
        if(send(fld(this, f_collisionHelper), jm_isCollidable, [l_collidableInterfaceCompositeInterface]), [
            local(l_layerInterface, l_collidableInterfaceCompositeInterface),
            if(ne(idx(send(l_ownerLayer, jm_getGroupInterface, []), 0), idx(send(l_layerInterface, jm_getGroupInterface, []), 0)), [
                if(send(fld(this, f_layerCollisionUtil), jm_isCollision, [l_ownerLayer, l_layerInterface]), [
                    ret(true)], [])], [])], []),
        ret(false)]).

    
jmethod('JcCollidableDamageWeaponBehavior', i, jm_collideInterface, [l_ownerLayer, l_collidableInterfaceCompositeInterface],
    [nop,
        if(any([and(ne(l_ownerLayer, null), not(inst(l_ownerLayer, 'JcCollidableCompositeLayer')))]), [ret(sup(this, 'JcCollidableDestroyableDamageableBehavior', jm_collideInterface, [l_ownerLayer, l_collidableInterfaceCompositeInterface]))], []),
        do(send(fld(this, f_damageUtil), jm_process, [l_ownerLayer, l_collidableInterfaceCompositeInterface])),
        set(fld(this, f_collided), true)]).

    
jmethod('JcCollidableDamageWeaponBehavior', i, jm_getCollisionTypeWith, [l_layerInterface],
    [nop,
        ret(fld(scall('JcCollisionTypeFactory', jm_getInstance, []), f_COLLISION))]).

    
jmethod('JcCollidableDamageWeaponBehavior', i, jm_isCollided, [],
    [nop,
        ret(fld(this, f_collided))]).

    
jmethod('JcCollidableDamageWeaponBehavior', i, jm_setCollided, [l_collided],
    [nop,
        set(fld(this, f_collided), l_collided)]).

