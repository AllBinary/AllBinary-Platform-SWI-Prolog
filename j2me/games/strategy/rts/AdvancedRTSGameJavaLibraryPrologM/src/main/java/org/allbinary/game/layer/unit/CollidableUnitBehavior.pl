% Generated Code Do Not Modify

jclass('JcCollidableUnitBehavior', 'JcCollidableRTSBehavior', [], [f_layerPartialCellPositionsUtil = null, f_simpleSteeringVisitor = null], [], 'org.allbinary.game.layer.unit', class).

jclass('JcCollidableUnitBehavior_SimpleSteeringVisitor', 'JcSteeringVisitor', [], [], [], 'org.allbinary.game.layer.unit', class).

jmethod('JcCollidableUnitBehavior_SimpleSteeringVisitor', s, jclinit, [],
    [nop,
        do(scall('JcSteeringVisitor', jclinit, []))]).

jmethod('JcCollidableUnitBehavior_SimpleSteeringVisitor', s, jnew, [],
    [ret(alloc('JcCollidableUnitBehavior_SimpleSteeringVisitor', jinit_JcCollidableUnitBehavior_SimpleSteeringVisitor, [], true))]).

jmethod('JcCollidableUnitBehavior_SimpleSteeringVisitor', i, jinit_JcCollidableUnitBehavior_SimpleSteeringVisitor, [],
    [do(nv(this, 'JcSteeringVisitor', jinit_JcSteeringVisitor, []))]).

        
jmethod('JcCollidableUnitBehavior_SimpleSteeringVisitor', i, jm_visit, [l_anyType],
    [nop,
            local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
            try([
                local(l_ownerLayer, l_anyType),
                if(cmp(gt, send(send(this, jm_getList, []), jm_size, []), 0), [
                    local(l_allbinaryLayer, send(send(this, jm_getList, []), jm_get, [0])),
                    local(l_clear, send(enc('JcCollidableUnitBehavior'), jm_steer, [l_ownerLayer, l_allbinaryLayer])),
                    if(l_clear, [
                        do(send(send(this, jm_getList, []), jm_clear, [])),
                        ret(fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))], []),
                    ret(fld(scall('JcBooleanFactory', jm_getInstance, []), f_TRUE))], []),
                ret(fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))], [c(['JcException'], l_e, [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), this, "visit", l_e])),
                ret(fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))])], none)]).

jmethod('JcCollidableUnitBehavior', s, jclinit, [],
    [nop,
        do(scall('JcCollidableRTSBehavior', jclinit, []))]).

    
jmethod('JcCollidableUnitBehavior', s, jnew, [l_collidable],
    [ret(alloc('JcCollidableUnitBehavior', jinit_JcCollidableUnitBehavior, [l_collidable], false))]).

jmethod('JcCollidableUnitBehavior', i, jinit_JcCollidableUnitBehavior, [l_collidable],
    [nop,
        do(nv(this, 'JcCollidableRTSBehavior', jinit_JcCollidableRTSBehavior, [l_collidable])),
        set(fld(this, f_layerPartialCellPositionsUtil), scall('JcLayerPartialCellPositionsUtil', jm_getInstance, [])),
        set(fld(this, f_simpleSteeringVisitor), newouter(this, 'JcCollidableUnitBehavior_SimpleSteeringVisitor', []))]).

    
jmethod('JcCollidableUnitBehavior', i, jm_collideNone, [l_ownerLayer, l_collidableInterfaceCompositeInterface],
    [nop,
        if(any([and(ne(l_ownerLayer, null), not(inst(l_ownerLayer, 'JcCollidableCompositeLayer'))), and(ne(l_collidableInterfaceCompositeInterface, null), not(inst(l_collidableInterfaceCompositeInterface, 'JcCollidableCompositeLayer')))]), [ret(sup(this, 'JcCollidableRTSBehavior', jm_collideNone, [l_ownerLayer, l_collidableInterfaceCompositeInterface]))], []),
        do(send(this, jm_chase, [l_ownerLayer, l_collidableInterfaceCompositeInterface])),
        local(l_rtsLayer, l_collidableInterfaceCompositeInterface),
        if(eq(send(l_rtsLayer, jm_getType, []), scall('JcUnitLayer', jm_getStaticType, [])), [
            do(send(this, jm_collideUnit, [l_ownerLayer, l_rtsLayer]))], [])]).

    
jmethod('JcCollidableUnitBehavior', i, jm_steer, [l_ownerLayer, l_collidableInterfaceCompositeInterface],
    [nop,
        local(l_ownerUnitLayer, l_ownerLayer),
        local(l_unitLayer, l_collidableInterfaceCompositeInterface),
        local(l_angleInfo2, send(send(l_unitLayer, jm_getRotationAnimationInterface, []), jm_getAngleInfoP, [])),
        local(l_angleInfo, send(send(l_ownerUnitLayer, jm_getRotationAnimationInterface, []), jm_getAngleInfoP, [])),
        local(l_angle, bin(i, sub, send(l_angleInfo, jm_getAngle, []), send(l_angleInfo2, jm_getAngle, []))),
        if(or(cmp(lt, l_angle, 90), cmp(gt, l_angle, 270)), [
            ret(true)], [
            if(or(cmp(ge, l_angle, 90), cmp(le, l_angle, 270)), [
            do(send(send(l_ownerUnitLayer, jm_getGameKeyEventList, []), jm_add, [send(scall('JcGameKeyEventFactory', jm_getInstance, []), jm_getInstanceForKey, [l_ownerUnitLayer, sf('JcCanvas', 'RIGHT')])])),
            ret(false)], [])]),
        throw(new('JcException', ["Error"]))]).

    
jmethod('JcCollidableUnitBehavior', i, jm_chase, [l_ownerLayer, l_collidableInterfaceCompositeInterface],
    [nop,
        local(l_rtsLayer, l_collidableInterfaceCompositeInterface),
        if(eq(send(l_rtsLayer, jm_getType, []), scall('JcUnitLayer', jm_getStaticType, [])), [
            if(not(send(send(fld(this, f_simpleSteeringVisitor), jm_getList, []), jm_contains, [l_collidableInterfaceCompositeInterface])), [
                do(send(send(fld(this, f_simpleSteeringVisitor), jm_getList, []), jm_add, [l_collidableInterfaceCompositeInterface]))], []),
            local(l_ownerUnitLayer, l_ownerLayer),
            local(l_list, send(send(l_ownerUnitLayer, jm_getUnitWaypointBehavior, []), jm_getSteeringVisitorList, [])),
            if(not(send(l_list, jm_contains, [fld(this, f_simpleSteeringVisitor)])), [
                do(send(l_list, jm_add, [fld(this, f_simpleSteeringVisitor)]))], [])], [])]).

    
jmethod('JcCollidableUnitBehavior', i, jm_collideUnit, [l_ownerLayer, l_unitLayer],
    [nop,
        local(l_ownerUnitLayer, l_ownerLayer),
        local(l_partialPositionList, scall('JcUnitLayer', jm_getPartialpositionlist, [])),
        local(l_geographicMapCompositeInterface, fld(l_ownerUnitLayer, f_allBinaryGameLayerManagerP)),
        local(l_geographicMapInterface, idx(send(l_geographicMapCompositeInterface, jm_getGeographicMapInterface, []), 0)),
        local(l_basicGeographicMap, l_geographicMapInterface),
        local(l_dropCellPositionHistory, scall('JcDropCellPositionHistory', jm_getInstance, [])),
        local(l_tiledLayerUtil, scall('JcTiledLayerUtil', jm_getInstance, [])),
        local(l_tiledLayer, send(l_basicGeographicMap, jm_getAllBinaryTiledLayer, [])),
        if(and(cmp(lt, send(l_ownerLayer, jm_getXP, []), send(l_unitLayer, jm_getXP, [])), cmp(gt, send(l_ownerLayer, jm_getX2, []), send(l_unitLayer, jm_getXP, []))), [
            local(l_diff, bin(i, add, send(l_ownerLayer, jm_getWidth, []), 1)),
            do(send(fld(this, f_layerPartialCellPositionsUtil), jm_getAllDXY, [l_basicGeographicMap, l_ownerLayer, neg(i, l_diff), 0, l_partialPositionList])),
            if(not(send(l_dropCellPositionHistory, jm_anyCellPositionWithDrop, [l_partialPositionList])), [
                local(l_x, bin(i, sub, send(l_unitLayer, jm_getXP, []), l_diff)),
                local(l_y, send(l_ownerLayer, jm_getYP, [])),
                set(l_x, send(l_tiledLayerUtil, jm_keepOnMapX, [l_tiledLayer, l_x, send(l_ownerLayer, jm_getWidth, [])])),
                set(l_y, send(l_tiledLayerUtil, jm_keepOnMapY, [l_tiledLayer, l_y, send(l_ownerLayer, jm_getHeight, [])])),
                do(send(l_ownerLayer, jm_setPosition, [l_x, l_y, send(l_ownerLayer, jm_getZP, [])]))], []),
            do(send(fld(this, f_layerPartialCellPositionsUtil), jm_getAllDXY, [l_basicGeographicMap, l_unitLayer, l_diff, 0, l_partialPositionList])),
            if(not(send(l_dropCellPositionHistory, jm_anyCellPositionWithDrop, [l_partialPositionList])), [
                local(l_x, bin(i, add, send(l_unitLayer, jm_getXP, []), l_diff)),
                local(l_y, send(l_unitLayer, jm_getYP, [])),
                set(l_x, send(l_tiledLayerUtil, jm_keepOnMapX, [l_tiledLayer, l_x, send(l_unitLayer, jm_getWidth, [])])),
                set(l_y, send(l_tiledLayerUtil, jm_keepOnMapY, [l_tiledLayer, l_y, send(l_unitLayer, jm_getHeight, [])])),
                do(send(l_unitLayer, jm_setPosition, [l_x, l_y, send(l_unitLayer, jm_getZP, [])]))], [])], []),
        if(and(cmp(lt, send(l_ownerLayer, jm_getYP, []), send(l_unitLayer, jm_getYP, [])), cmp(gt, send(l_ownerLayer, jm_getY2, []), send(l_unitLayer, jm_getYP, []))), [
            local(l_diff, bin(i, add, send(l_ownerLayer, jm_getHeight, []), 1)),
            do(send(fld(this, f_layerPartialCellPositionsUtil), jm_getAllDXY, [l_basicGeographicMap, l_ownerLayer, 0, neg(i, l_diff), l_partialPositionList])),
            if(not(send(l_dropCellPositionHistory, jm_anyCellPositionWithDrop, [l_partialPositionList])), [
                local(l_x, send(l_ownerLayer, jm_getXP, [])),
                local(l_y, bin(i, sub, send(l_unitLayer, jm_getYP, []), l_diff)),
                set(l_x, send(l_tiledLayerUtil, jm_keepOnMapX, [l_tiledLayer, l_x, send(l_ownerLayer, jm_getWidth, [])])),
                set(l_y, send(l_tiledLayerUtil, jm_keepOnMapY, [l_tiledLayer, l_y, send(l_ownerLayer, jm_getHeight, [])])),
                do(send(l_ownerLayer, jm_setPosition, [l_x, l_y, send(l_ownerLayer, jm_getZP, [])]))], []),
            do(send(fld(this, f_layerPartialCellPositionsUtil), jm_getAllDXY, [l_basicGeographicMap, l_unitLayer, 0, l_diff, l_partialPositionList])),
            if(not(send(l_dropCellPositionHistory, jm_anyCellPositionWithDrop, [l_partialPositionList])), [
                local(l_x, send(l_unitLayer, jm_getXP, [])),
                local(l_y, bin(i, add, send(l_unitLayer, jm_getYP, []), l_diff)),
                set(l_x, send(l_tiledLayerUtil, jm_keepOnMapX, [l_tiledLayer, l_x, send(l_unitLayer, jm_getWidth, [])])),
                set(l_y, send(l_tiledLayerUtil, jm_keepOnMapY, [l_tiledLayer, l_y, send(l_unitLayer, jm_getHeight, [])])),
                do(send(l_unitLayer, jm_setPosition, [l_x, l_y, send(l_unitLayer, jm_getZP, [])]))], [])], [])]).

