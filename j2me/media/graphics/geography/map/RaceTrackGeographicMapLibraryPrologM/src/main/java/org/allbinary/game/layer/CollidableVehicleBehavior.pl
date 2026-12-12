% Generated Code Do Not Modify

jclass('JcCollidableVehicleBehavior', 'JcCollidableDestroyableDamageableBehavior', [], [f_totalImpactVelocity = 0, f_halfImpactVelocityX = 0, f_halfImpactVelocityY = 0], [], 'org.allbinary.game.layer', class).

jmethod('JcCollidableVehicleBehavior', s, jclinit, [],
    [nop,
        do(scall('JcCollidableDestroyableDamageableBehavior', jclinit, []))]).

    
jmethod('JcCollidableVehicleBehavior', s, jnew, [l_collidable],
    [ret(alloc('JcCollidableVehicleBehavior', jinit_JcCollidableVehicleBehavior, [l_collidable], false))]).

jmethod('JcCollidableVehicleBehavior', i, jinit_JcCollidableVehicleBehavior, [l_collidable],
    [nop,
        do(nv(this, 'JcCollidableDestroyableDamageableBehavior', jinit_JcCollidableDestroyableDamageableBehavior, [l_collidable])),
        set(fld(this, f_totalImpactVelocity), 0)]).

    
jmethod('JcCollidableVehicleBehavior', i, jm_collide, [l_ownerLayer, l_collidableInterfaceCompositeInterface],
    [nop,
        if(any([and(ne(l_ownerLayer, null), not(inst(l_ownerLayer, 'JcCollidableCompositeLayer'))), and(ne(l_collidableInterfaceCompositeInterface, null), not(inst(l_collidableInterfaceCompositeInterface, 'JcCollidableCompositeLayer')))]), [ret(sup(this, 'JcCollidableDestroyableDamageableBehavior', jm_collide, [l_ownerLayer, l_collidableInterfaceCompositeInterface]))], []),
        local(l_collisionTypeFactory, scall('JcCollisionTypeFactory', jm_getInstance, [])),
        local(l_collisionType, send(send(l_collidableInterfaceCompositeInterface, jm_getCollidableInferface, []), jm_getCollisionTypeWith, [l_ownerLayer])),
        if(eq(l_collisionType, fld(l_collisionTypeFactory, f_PICKUP)), [
            local(l_collidableDestroyableDamageableLayer, l_ownerLayer),
            do(send(send(l_collidableDestroyableDamageableLayer, jm_getPickupBehavior, []), jm_doPickupLayer, [l_collidableInterfaceCompositeInterface]))], [
            if(eq(l_collisionType, fld(l_collisionTypeFactory, f_COLLISION)), [
            do(sup(this, 'JcCollidableDestroyableDamageableBehavior', jm_collide, [l_ownerLayer, l_collidableInterfaceCompositeInterface]))], [
            do(send(this, jm_collideVehicle, [l_ownerLayer, l_collidableInterfaceCompositeInterface]))])])]).

    
jmethod('JcCollidableVehicleBehavior', i, jm_collideInterface, [l_ownerLayer, l_collidableInterfaceCompositeInterface],
    [nop,
        if(any([and(ne(l_ownerLayer, null), not(inst(l_ownerLayer, 'JcCollidableCompositeLayer')))]), [ret(sup(this, 'JcCollidableDestroyableDamageableBehavior', jm_collideInterface, [l_ownerLayer, l_collidableInterfaceCompositeInterface]))], []),
        do(scall('JcForcedLogUtil', jm_log, ["Don't Use Interface Version It Is Slower", this]))]).

    
jmethod('JcCollidableVehicleBehavior', i, jm_collideVehicle, [l_ownerLayer, l_vehiclePropertiesCompositeInterface],
    [nop,
        local(l_ownerVehicleLayerInterface, l_ownerLayer),
        local(l_ownerVehicleProperties, send(l_ownerVehicleLayerInterface, jm_getVehicleProperties, [])),
        local(l_vehicleProperties, send(l_vehiclePropertiesCompositeInterface, jm_getVehicleProperties, [])),
        local(l_impactVelocityX, bin(i, sub, send(send(send(l_ownerVehicleProperties, jm_getVelocityProperties, []), jm_getVelocityXBasicDecimalP, []), jm_getUnscaled, []), send(send(send(l_vehicleProperties, jm_getVelocityProperties, []), jm_getVelocityXBasicDecimalP, []), jm_getUnscaled, []))),
        local(l_impactVelocityY, bin(i, sub, send(send(send(l_ownerVehicleProperties, jm_getVelocityProperties, []), jm_getVelocityYBasicDecimalP, []), jm_getUnscaled, []), send(send(send(l_vehicleProperties, jm_getVelocityProperties, []), jm_getVelocityYBasicDecimalP, []), jm_getUnscaled, []))),
        if(ne(l_impactVelocityX, 0), [
            set(fld(this, f_halfImpactVelocityX), bin(l, shr, l_impactVelocityX, 1)),
            do(send(send(send(l_ownerVehicleProperties, jm_getVelocityProperties, []), jm_getVelocityXBasicDecimalP, []), jm_addlong, [fld(this, f_halfImpactVelocityX)])),
            do(send(send(send(l_vehicleProperties, jm_getVelocityProperties, []), jm_getVelocityXBasicDecimalP, []), jm_addlong, [fld(this, f_halfImpactVelocityX)]))], []),
        if(ne(l_impactVelocityY, 0), [
            set(fld(this, f_halfImpactVelocityY), bin(l, shr, l_impactVelocityY, 1)),
            do(send(send(send(l_ownerVehicleProperties, jm_getVelocityProperties, []), jm_getVelocityYBasicDecimalP, []), jm_addlong, [fld(this, f_halfImpactVelocityY)])),
            do(send(send(send(l_vehicleProperties, jm_getVelocityProperties, []), jm_getVelocityXBasicDecimalP, []), jm_addlong, [fld(this, f_halfImpactVelocityY)]))], []),
        do(send(this, jm_collideFriction, [l_ownerVehicleLayerInterface])),
        do(send(this, jm_collideFriction, [l_vehiclePropertiesCompositeInterface])),
        set(fld(this, f_totalImpactVelocity), bin(l, add, l_impactVelocityX, l_impactVelocityY))]).

    
jmethod('JcCollidableVehicleBehavior', i, jm_collideFriction, [l_vehiclePropertiesCompositeInterface],
    [nop,
        local(l_vehicleFrictionProperties, send(send(l_vehiclePropertiesCompositeInterface, jm_getVehicleProperties, []), jm_getVehicleFrictionProperties, [])),
        do(send(send(send(l_vehiclePropertiesCompositeInterface, jm_getVehicleProperties, []), jm_getVehicleFrictionProperties, []), jm_friction, [send(send(l_vehiclePropertiesCompositeInterface, jm_getVehicleProperties, []), jm_getVelocityProperties, []), send(l_vehicleFrictionProperties, jm_getCrashFrictionNominator, [])]))]).

