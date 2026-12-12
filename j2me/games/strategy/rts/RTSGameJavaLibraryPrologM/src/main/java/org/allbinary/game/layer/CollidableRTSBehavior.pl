% Generated Code Do Not Modify

jclass('JcCollidableRTSBehavior', 'JcCollidableDestroyableDamageableBehavior', [], [], [], 'org.allbinary.game.layer', class).

jmethod('JcCollidableRTSBehavior', s, jclinit, [],
    [nop,
        do(scall('JcCollidableDestroyableDamageableBehavior', jclinit, []))]).

    
jmethod('JcCollidableRTSBehavior', s, jnew, [l_collidable],
    [ret(alloc('JcCollidableRTSBehavior', jinit_JcCollidableRTSBehavior, [l_collidable], false))]).

jmethod('JcCollidableRTSBehavior', i, jinit_JcCollidableRTSBehavior, [l_collidable],
    [nop,
        do(nv(this, 'JcCollidableDestroyableDamageableBehavior', jinit_JcCollidableDestroyableDamageableBehavior, [l_collidable]))]).

    
jmethod('JcCollidableRTSBehavior', i, jm_isCollision, [l_ownerLayer, l_collidableInterfaceCompositeInterface],
    [nop,
        if(any([and(ne(l_ownerLayer, null), not(inst(l_ownerLayer, 'JcCollidableCompositeLayer'))), and(ne(l_collidableInterfaceCompositeInterface, null), not(inst(l_collidableInterfaceCompositeInterface, 'JcCollidableCompositeLayer')))]), [ret(sup(this, 'JcCollidableDestroyableDamageableBehavior', jm_isCollision, [l_ownerLayer, l_collidableInterfaceCompositeInterface]))], []),
        local(l_collisionTypeFactory, scall('JcCollisionTypeFactory', jm_getInstance, [])),
        local(l_collisionType, send(send(l_collidableInterfaceCompositeInterface, jm_getCollidableInferface, []), jm_getCollisionTypeWith, [l_ownerLayer])),
        if(eq(l_collisionType, fld(l_collisionTypeFactory, f_PICKUP)), [], [
            if(eq(l_collisionType, fld(l_collisionTypeFactory, f_COLLISION)), [
            ret(sup(this, 'JcCollidableDestroyableDamageableBehavior', jm_isCollision, [l_ownerLayer, l_collidableInterfaceCompositeInterface]))], [
            if(or(or(or(cmp(le, send(l_collidableInterfaceCompositeInterface, jm_getX2, []), send(l_ownerLayer, jm_getXP, [])), cmp(le, send(l_collidableInterfaceCompositeInterface, jm_getY2, []), send(l_ownerLayer, jm_getYP, []))), cmp(ge, send(l_collidableInterfaceCompositeInterface, jm_getYP, []), send(l_ownerLayer, jm_getY2, []))), cmp(ge, send(l_collidableInterfaceCompositeInterface, jm_getXP, []), send(l_ownerLayer, jm_getX2, []))), [
                ret(false)], [
                ret(true)])])]),
        ret(false)]).

    
jmethod('JcCollidableRTSBehavior', i, jm_collide, [l_ownerLayer, l_collidableInterfaceCompositeInterface],
    [nop,
        if(any([and(ne(l_ownerLayer, null), not(inst(l_ownerLayer, 'JcCollidableCompositeLayer'))), and(ne(l_collidableInterfaceCompositeInterface, null), not(inst(l_collidableInterfaceCompositeInterface, 'JcCollidableCompositeLayer')))]), [ret(sup(this, 'JcCollidableDestroyableDamageableBehavior', jm_collide, [l_ownerLayer, l_collidableInterfaceCompositeInterface]))], []),
        local(l_collisionTypeFactory, scall('JcCollisionTypeFactory', jm_getInstance, [])),
        local(l_collisionType, send(send(l_collidableInterfaceCompositeInterface, jm_getCollidableInferface, []), jm_getCollisionTypeWith, [l_ownerLayer])),
        if(eq(l_collisionType, fld(l_collisionTypeFactory, f_PICKUP)), [], [
            if(eq(l_collisionType, fld(l_collisionTypeFactory, f_COLLISION)), [
            do(sup(this, 'JcCollidableDestroyableDamageableBehavior', jm_collide, [l_ownerLayer, l_collidableInterfaceCompositeInterface]))], [
            do(send(this, jm_collideNone, [l_ownerLayer, l_collidableInterfaceCompositeInterface]))])])]).

    
jmethod('JcCollidableRTSBehavior', i, jm_collideNone, [l_ownerLayer, l_collidableInterface],
    [nop]).

