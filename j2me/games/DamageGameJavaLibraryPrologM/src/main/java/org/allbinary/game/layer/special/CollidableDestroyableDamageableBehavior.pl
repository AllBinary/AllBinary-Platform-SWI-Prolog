% Generated Code Do Not Modify

jclass('JcCollidableDestroyableDamageableBehavior', 'JcCollidableBaseBehavior', [], [f_damageUtil = null], [], 'org.allbinary.game.layer.special', class).

jmethod('JcCollidableDestroyableDamageableBehavior', s, jclinit, [],
    [nop,
        do(scall('JcCollidableBaseBehavior', jclinit, []))]).

    
jmethod('JcCollidableDestroyableDamageableBehavior', s, jnew, [l_collidable],
    [ret(alloc('JcCollidableDestroyableDamageableBehavior', jinit_JcCollidableDestroyableDamageableBehavior, [l_collidable], false))]).

jmethod('JcCollidableDestroyableDamageableBehavior', i, jinit_JcCollidableDestroyableDamageableBehavior, [l_collidable],
    [nop,
        do(nv(this, 'JcCollidableBaseBehavior', jinit_JcCollidableBaseBehavior, [l_collidable])),
        set(fld(this, f_damageUtil), scall('JcDamageUtil', jm_getInstance, []))]).

    
jmethod('JcCollidableDestroyableDamageableBehavior', i, jm_isCollision, [l_ownerLayer, l_collisionLayer],
    [nop,
        if(any([and(ne(l_ownerLayer, null), not(inst(l_ownerLayer, 'JcCollidableCompositeLayer'))), and(ne(l_collisionLayer, null), not(inst(l_collisionLayer, 'JcCollidableCompositeLayer')))]), [ret(sup(this, 'JcCollidableBaseBehavior', jm_isCollision, [l_ownerLayer, l_collisionLayer]))], []),
        if(ne(idx(send(l_ownerLayer, jm_getGroupInterface, []), 0), idx(send(l_collisionLayer, jm_getGroupInterface, []), 0)), [
            ret(sup(this, 'JcCollidableBaseBehavior', jm_isCollision, [l_ownerLayer, l_collisionLayer]))], []),
        ret(false)]).

    
jmethod('JcCollidableDestroyableDamageableBehavior', i, jm_collide, [l_ownerLayer, l_collidableInterfaceCompositeInterface],
    [nop,
        if(any([and(ne(l_ownerLayer, null), not(inst(l_ownerLayer, 'JcCollidableCompositeLayer'))), and(ne(l_collidableInterfaceCompositeInterface, null), not(inst(l_collidableInterfaceCompositeInterface, 'JcCollidableCompositeLayer')))]), [ret(sup(this, 'JcCollidableBaseBehavior', jm_collide, [l_ownerLayer, l_collidableInterfaceCompositeInterface]))], []),
        local(l_ownerCollidableDestroyableDamageableLayer, l_ownerLayer),
        local(l_collidableDestroyableDamageableLayer, l_collidableInterfaceCompositeInterface),
        do(send(l_ownerCollidableDestroyableDamageableLayer, jm_damage, [send(l_collidableDestroyableDamageableLayer, jm_getDamage, [0]), 0]))]).

    
jmethod('JcCollidableDestroyableDamageableBehavior', i, jm_isCollisionInterface, [l_ownerLayer, l_collidableInterfaceCompositeInterface],
    [nop,
        if(any([and(ne(l_ownerLayer, null), not(inst(l_ownerLayer, 'JcCollidableCompositeLayer')))]), [ret(sup(this, 'JcCollidableBaseBehavior', jm_isCollisionInterface, [l_ownerLayer, l_collidableInterfaceCompositeInterface]))], []),
        do(scall('JcForcedLogUtil', jm_log, ["No Longer Used", this])),
        ret(false)]).

    
jmethod('JcCollidableDestroyableDamageableBehavior', i, jm_collideInterface, [l_ownerLayer, l_collidableInterfaceCompositeInterface],
    [nop,
        if(any([and(ne(l_ownerLayer, null), not(inst(l_ownerLayer, 'JcCollidableCompositeLayer')))]), [ret(sup(this, 'JcCollidableBaseBehavior', jm_collideInterface, [l_ownerLayer, l_collidableInterfaceCompositeInterface]))], []),
        do(scall('JcForcedLogUtil', jm_log, ["No Longer Used", this]))]).

