% Generated Code Do Not Modify

jclass('JcPickupBehavior', 'JObject', ['JcPickupBehaviorInterface'], [f_logUtil = null, f_countedIndex = 0, f_ownerLayerInterface = null], ['NULL_PICKUP_BEHAVIOR' = null], 'org.allbinary.game.layer.pickup', class).

jmethod('JcPickupBehavior', s, jclinit, [],
    [nop,
        set(sf('JcPickupBehavior', 'NULL_PICKUP_BEHAVIOR'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcPickupBehavior', s, jm_getNullInstance, [],
    [nop,
        if(eq(sf('JcPickupBehavior', 'NULL_PICKUP_BEHAVIOR'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcPickupBehavior', 'NULL_PICKUP_BEHAVIOR'), new('JcPickupBehavior', [scall('JcCollidableCompositeLayer', jm_getNullInstance, []), 0]))], []),
        ret(sf('JcPickupBehavior', 'NULL_PICKUP_BEHAVIOR'))]).

    
jmethod('JcPickupBehavior', s, jnew, [l_ownerLayerInterface, l_countedIndex],
    [ret(alloc('JcPickupBehavior', jinit_JcPickupBehavior, [l_ownerLayerInterface, l_countedIndex], false))]).

jmethod('JcPickupBehavior', i, jinit_JcPickupBehavior, [l_ownerLayerInterface, l_countedIndex],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_ownerLayerInterface), l_ownerLayerInterface),
        set(fld(this, f_countedIndex), l_countedIndex)]).

    
jmethod('JcPickupBehavior', i, jm_doPickup, [l_pickupProcessorInterface],
    [nop,
        try([
            local(l_healthInterfaceCompositeInterface, fld(this, f_ownerLayerInterface)),
            if(send(send(l_healthInterfaceCompositeInterface, jm_getHealthInterface, []), jm_isAlive, []), [
                do(send(l_pickupProcessorInterface, jm_process, [fld(this, f_ownerLayerInterface)]))], [])], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, "doPickup", l_e]))])], none)]).

    
jmethod('JcPickupBehavior', i, jm_doPickupLayer, [l_pickupLayerInterface],
    [nop,
        try([
            local(l_pickedUpLayerInterfaceFactoryInterface, send(l_pickupLayerInterface, jm_getPickedUpLayerInterfaceFactoryInterface, [])),
            local(l_pickedUpLayerType, send(l_pickedUpLayerInterfaceFactoryInterface, jm_getPickedUpLayerType, [])),
            local(l_pickedUpLayerTypeFactory, scall('JcPickedUpLayerTypeFactory', jm_getInstance, [])),
            if(or(or(or(eq(l_pickedUpLayerType, fld(l_pickedUpLayerTypeFactory, f_BEAM)), eq(l_pickedUpLayerType, fld(l_pickedUpLayerTypeFactory, f_MINE))), eq(l_pickedUpLayerType, fld(l_pickedUpLayerTypeFactory, f_PROJECTILE))), eq(l_pickedUpLayerType, fld(l_pickedUpLayerTypeFactory, f_ENHANCEMENT))), [
                do(send(this, jm_add, [l_pickedUpLayerInterfaceFactoryInterface]))], [
                if(eq(send(l_pickedUpLayerInterfaceFactoryInterface, jm_getPickedUpLayerType, []), fld(l_pickedUpLayerTypeFactory, f_PART)), [
                local(l_collidableDestroyableDamageableLayer, fld(this, f_ownerLayerInterface)),
                do(send(l_collidableDestroyableDamageableLayer, jm_addPart, [l_pickedUpLayerInterfaceFactoryInterface]))], [
                if(eq(l_pickedUpLayerType, fld(l_pickedUpLayerTypeFactory, f_NONE)), [], [
                local(l_pickupProcessorInterface, l_pickedUpLayerInterfaceFactoryInterface),
                do(send(this, jm_doPickup, [l_pickupProcessorInterface]))])])]),
            do(send(l_pickupLayerInterface, jm_setPickedUp, []))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(scall('JcPreLogUtil', jm_putOE, [fld(l_commonStrings, f_EXCEPTION), this, "doPickup", l_e]))])], none)]).

    
jmethod('JcPickupBehavior', i, jm_add, [l_countedPickedUpLayerInterfaceFactoryInterface],
    [nop,
        local(l_partIndex, bin(i, add, send(l_countedPickedUpLayerInterfaceFactoryInterface, jm_getId, []), fld(this, f_countedIndex))),
        do(send(this, jm_addAt, [l_countedPickedUpLayerInterfaceFactoryInterface, l_partIndex]))]).

    
jmethod('JcPickupBehavior', i, jm_addAt, [l_countedPickedUpLayerInterfaceFactoryInterface, l_partIndex],
    [nop,
        local(l_collidableDestroyableDamageableLayer, fld(this, f_ownerLayerInterface)),
        local(l_countedLayerInterfaceFactory, idx(send(l_collidableDestroyableDamageableLayer, jm_getPartInterfaceArray, []), l_partIndex)),
        do(send(l_countedLayerInterfaceFactory, jm_setTotal, [bin(i, add, send(l_countedLayerInterfaceFactory, jm_getTotal, []), send(l_countedPickedUpLayerInterfaceFactoryInterface, jm_getTotal, []))]))]).

    
jmethod('JcPickupBehavior', i, jm_getFirstAvailableCountedLayerInterfaceFactory, [l_pickedUpLayerTypeArray],
    [nop,
        local(l_collidableDestroyableDamageableLayer, fld(this, f_ownerLayerInterface)),
        local(l_partInterfaceArray, send(l_collidableDestroyableDamageableLayer, jm_getPartInterfaceArray, [])),
        local(l_size, alen(l_partInterfaceArray)),
        local(l_nextCountedLayerInterfaceFactory, null),
        local(l_countedPickedUpLayerInterfaceFactory, null),
        for([local(l_index, fld(this, f_countedIndex))], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_nextCountedLayerInterfaceFactory, idx(send(l_collidableDestroyableDamageableLayer, jm_getPartInterfaceArray, []), l_index)),
            set(l_countedPickedUpLayerInterfaceFactory, send(l_nextCountedLayerInterfaceFactory, jm_getCountedPickedUpLayerInterfaceFactory, [])),
            for([local(l_index2, alen(l_pickedUpLayerTypeArray))], cmp(ge, pre(l_index2, i, -1), 0), [], [
                if(eq(send(l_countedPickedUpLayerInterfaceFactory, jm_getPickedUpLayerType, []), idx(l_pickedUpLayerTypeArray, l_index2)), [
                    if(cmp(gt, send(l_nextCountedLayerInterfaceFactory, jm_getTotal, []), 0), [
                        ret(l_nextCountedLayerInterfaceFactory)], [])], [])])]),
        ret(sf('JcCountedLayerInterfaceFactoryPart', 'NULL_COUNTED_LAYER_INTERFACE_FACTORY'))]).

    
jmethod('JcPickupBehavior', i, jm_getCountedLayerInterfaceFactoryForSlot, [l_slotIndex],
    [nop,
        local(l_currentSlot, 0),
        local(l_collidableDestroyableDamageableLayer, fld(this, f_ownerLayerInterface)),
        local(l_partInterfaceArray, send(l_collidableDestroyableDamageableLayer, jm_getPartInterfaceArray, [])),
        local(l_size, alen(l_partInterfaceArray)),
        local(l_nextCountedLayerInterfaceFactory, null),
        for([local(l_index, fld(this, f_countedIndex))], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_nextCountedLayerInterfaceFactory, idx(send(l_collidableDestroyableDamageableLayer, jm_getPartInterfaceArray, []), l_index)),
            if(cmp(gt, send(l_nextCountedLayerInterfaceFactory, jm_getTotal, []), 0), [
                if(eq(l_currentSlot, l_slotIndex), [
                    ret(l_nextCountedLayerInterfaceFactory)], [
                    do(pre(l_currentSlot, i, 1))])], [])]),
        ret(sf('JcCountedLayerInterfaceFactoryPart', 'NULL_COUNTED_LAYER_INTERFACE_FACTORY'))]).

    
jmethod('JcPickupBehavior', i, jm_getCountedIndex, [],
    [nop,
        ret(fld(this, f_countedIndex))]).

