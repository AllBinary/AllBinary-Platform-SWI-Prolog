% Generated Code Do Not Modify

jclass('JcCollidableDestroyableDamageableLayer', 'JcCollidableCompositeLayer', ['JcDestroyableInterface', 'JcDamageableInterface', 'JcPickupCompositeInterface', 'JcSpecialGameInputInterface'], [f_groupInterface = null, f_readyForExplosion = false, f_initWidth = 0, f_initHeight = 0, f_initX = 0, f_initY = 0, f_initZ = 0, f_partInterfaceArrayP = null, f_pickupBehavior = null, f_allBinaryGameLayerManagerP = null, f_isDraggable = false, f_isDragged = false, f_isDropped = false], ['NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER' = null, 'READYFOREXPLOSION' = null], 'org.allbinary.game.layer.special', class).

jmethod('JcCollidableDestroyableDamageableLayer', s, jclinit, [],
    [nop,
        do(scall('JcCollidableCompositeLayer', jclinit, [])),
        set(sf('JcCollidableDestroyableDamageableLayer', 'NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)),
        set(sf('JcCollidableDestroyableDamageableLayer', 'READYFOREXPLOSION'), "ReadyForExplosion: ")]).

    
jmethod('JcCollidableDestroyableDamageableLayer', s, jm_getNullInstance, [],
    [nop,
        if(eq(sf('JcCollidableDestroyableDamageableLayer', 'NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcCollidableDestroyableDamageableLayer', 'NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER'), new('JcCollidableDestroyableDamageableLayer', [fld(scall('JcBasicGroupFactory', jm_getInstance, []), f_NONE_ARRAY), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcRectangleFactory', 'SINGLETON'), sf('JcViewPositionBase', 'NULL_VIEW_POSITION')]))], []),
        ret(sf('JcCollidableDestroyableDamageableLayer', 'NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER'))]).

    
jmethod('JcCollidableDestroyableDamageableLayer', s, jnew, [l_groupInterface, l_name, l_layerInfo, l_viewPosition],
    [ret(alloc('JcCollidableDestroyableDamageableLayer', jinit_JcCollidableDestroyableDamageableLayer, [l_groupInterface, l_name, l_layerInfo, l_viewPosition], false))]).

jmethod('JcCollidableDestroyableDamageableLayer', i, jinit_JcCollidableDestroyableDamageableLayer, [l_groupInterface, l_name, l_layerInfo, l_viewPosition],
    [nop,
        do(nv(this, 'JcCollidableCompositeLayer', jinit_JcCollidableCompositeLayer, [l_name, l_layerInfo, l_viewPosition, scall('JcCollidableNeverCollideBehaviorFactory', jm_getInstance, [])])),
        set(fld(this, f_partInterfaceArrayP), scall('JcPartInterfaceUtil', jm_getZeroArray, [])),
        set(fld(this, f_allBinaryGameLayerManagerP), scall('JcAllBinaryGameLayerManager', jm_getNullInstance, [])),
        set(fld(this, f_isDraggable), false),
        set(fld(this, f_isDragged), false),
        set(fld(this, f_isDropped), false),
        set(fld(this, f_initWidth), send(l_layerInfo, jm_getWidth, [])),
        set(fld(this, f_initHeight), send(l_layerInfo, jm_getHeight, [])),
        set(fld(this, f_groupInterface), l_groupInterface),
        set(fld(this, f_pickupBehavior), scall('JcPickupBehavior', jm_getNullInstance, []))]).

    
jmethod('JcCollidableDestroyableDamageableLayer', i, jm_initPosition, [],
    [nop,
        do(send(this, jm_setPosition, [fld(this, f_initX), fld(this, f_initY), fld(this, f_initZ)]))]).

    
jmethod('JcCollidableDestroyableDamageableLayer', i, jm_initPositionXYZ, [l_x, l_y, l_z],
    [nop,
        set(fld(this, f_initX), l_x),
        set(fld(this, f_initY), l_y),
        set(fld(this, f_initZ), l_z)]).

    
jmethod('JcCollidableDestroyableDamageableLayer', i, jm_paint, [l_graphics],
    [nop,
        do(sup(this, 'JcCollidableCompositeLayer', jm_paint, [l_graphics]))]).

    
jmethod('JcCollidableDestroyableDamageableLayer', i, jm_damage, [l_damage, l_damageType],
    [nop,
        throw(new('JcException', [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED)]))]).

    
jmethod('JcCollidableDestroyableDamageableLayer', i, jm_getDamage, [l_damageType],
    [nop,
        throw(new('JcException', [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED)]))]).

    
jmethod('JcCollidableDestroyableDamageableLayer', i, jm_isDestroyed, [],
    [nop,
        throw(new('JcException', [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED)]))]).

    
jmethod('JcCollidableDestroyableDamageableLayer', i, jm_getGroupInterface, [],
    [nop,
        ret(fld(this, f_groupInterface))]).

    
jmethod('JcCollidableDestroyableDamageableLayer', i, jm_setGroupInterface, [l_teamInterface],
    [nop,
        set(fld(this, f_groupInterface), l_teamInterface)]).

    
jmethod('JcCollidableDestroyableDamageableLayer', i, jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager],
    [nop,
        set(fld(this, f_allBinaryGameLayerManagerP), l_allBinaryGameLayerManager),
        if(eq(fld(this, f_allBinaryGameLayerManagerP), null), [
            throw(new('JcRuntimeException', []))], [])]).

    
jmethod('JcCollidableDestroyableDamageableLayer', i, jm_isReadyForExplosion, [],
    [nop,
        ret(fld(this, f_readyForExplosion))]).

    
jmethod('JcCollidableDestroyableDamageableLayer', i, jm_setReadyForExplosion, [l_isReadyForExplosion],
    [nop,
        set(fld(this, f_readyForExplosion), l_isReadyForExplosion)]).

    
jmethod('JcCollidableDestroyableDamageableLayer', i, jm_getInitWidth, [],
    [nop,
        ret(fld(this, f_initWidth))]).

    
jmethod('JcCollidableDestroyableDamageableLayer', i, jm_getInitHeight, [],
    [nop,
        ret(fld(this, f_initHeight))]).

    
jmethod('JcCollidableDestroyableDamageableLayer', i, jm_getInitX, [],
    [nop,
        ret(fld(this, f_initX))]).

    
jmethod('JcCollidableDestroyableDamageableLayer', i, jm_getInitY, [],
    [nop,
        ret(fld(this, f_initY))]).

    
jmethod('JcCollidableDestroyableDamageableLayer', i, jm_up, [],
    [nop]).

    
jmethod('JcCollidableDestroyableDamageableLayer', i, jm_down, [],
    [nop]).

    
jmethod('JcCollidableDestroyableDamageableLayer', i, jm_right, [],
    [nop]).

    
jmethod('JcCollidableDestroyableDamageableLayer', i, jm_left, [],
    [nop]).

    
jmethod('JcCollidableDestroyableDamageableLayer', i, jm_strafeLeft, [],
    [nop]).

    
jmethod('JcCollidableDestroyableDamageableLayer', i, jm_strafeRight, [],
    [nop]).

    
jmethod('JcCollidableDestroyableDamageableLayer', i, jm_fire, [l_layerManager, l_gameKeyEvent],
    [nop]).

    
jmethod('JcCollidableDestroyableDamageableLayer', i, jm_special1, [l_layerManager, l_gameKeyEvent],
    [nop]).

    
jmethod('JcCollidableDestroyableDamageableLayer', i, jm_special2, [l_layerManager, l_gameKeyEvent],
    [nop]).

    
jmethod('JcCollidableDestroyableDamageableLayer', i, jm_special3, [l_layerManager, l_gameKeyEvent],
    [nop]).

    
jmethod('JcCollidableDestroyableDamageableLayer', i, jm_special4, [l_layerManager, l_gameKeyEvent],
    [nop]).

    
jmethod('JcCollidableDestroyableDamageableLayer', i, jm_special5, [l_layerManager, l_gameKeyEvent],
    [nop]).

    
jmethod('JcCollidableDestroyableDamageableLayer', i, jm_upAnalog, [l_yAnalogValue],
    [nop]).

    
jmethod('JcCollidableDestroyableDamageableLayer', i, jm_downAnalog, [l_yAnalogValue],
    [nop]).

    
jmethod('JcCollidableDestroyableDamageableLayer', i, jm_rightAnalog, [l_xAnalogValue],
    [nop]).

    
jmethod('JcCollidableDestroyableDamageableLayer', i, jm_leftAnalog, [l_xAnalogValue],
    [nop]).

    
jmethod('JcCollidableDestroyableDamageableLayer', i, jm_rightTrigger, [l_layerManager, l_gameKeyEvent, l_xAnalogValue],
    [nop]).

    
jmethod('JcCollidableDestroyableDamageableLayer', i, jm_leftTrigger, [l_layerManager, l_gameKeyEvent, l_xAnalogValue],
    [nop]).

    
jmethod('JcCollidableDestroyableDamageableLayer', i, jm_onDestroyed, [l_destroyedEvent],
    [nop]).

    
jmethod('JcCollidableDestroyableDamageableLayer', i, jm_getPickupBehavior, [],
    [nop,
        ret(fld(this, f_pickupBehavior))]).

    
jmethod('JcCollidableDestroyableDamageableLayer', i, jm_setPickupBehavior, [l_pickupBehavior],
    [nop,
        set(fld(this, f_pickupBehavior), l_pickupBehavior)]).

    
jmethod('JcCollidableDestroyableDamageableLayer', i, jm_addPart, [l_pickedUpLayerInterfaceFactoryInterface],
    [nop]).

    
jmethod('JcCollidableDestroyableDamageableLayer', i, jm_setPartInterfaceArray, [l_partInterfaceArray],
    [nop,
        set(fld(this, f_partInterfaceArrayP), l_partInterfaceArray)]).

    
jmethod('JcCollidableDestroyableDamageableLayer', i, jm_getPartInterfaceArray, [],
    [nop,
        ret(fld(this, f_partInterfaceArrayP))]).

    
jmethod('JcCollidableDestroyableDamageableLayer', i, jm_toStringAppend, [l_stringBuffer],
    [nop,
        if(any([and(ne(l_stringBuffer, null), not(inst(l_stringBuffer, 'JcStringMaker')))]), [ret(sup(this, 'JcCollidableCompositeLayer', jm_toStringAppend, [l_stringBuffer]))], []),
        local(l_commonSeps, scall('JcCommonSeps', jm_getInstance, [])),
        local(l_positionStrings, scall('JcPositionStrings', jm_getInstance, [])),
        do(sup(this, 'JcCollidableCompositeLayer', jm_toStringAppend, [l_stringBuffer])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_NEW_LINE)])),
        local(l_groupInterfaceArray, send(this, jm_getGroupInterface, [])),
        local(l_size, alen(l_groupInterfaceArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            do(send(l_stringBuffer, jm_append, [send(idx(l_groupInterfaceArray, l_index), jm_toString, [])])),
            do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_COMMA)]))]),
        local(l_pickupBehavior, send(this, jm_getPickupBehavior, [])),
        if(ne(l_pickupBehavior, null), [
            do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_NEW_LINE)])),
            do(send(l_stringBuffer, jm_append, [send(l_pickupBehavior, jm_toString, [])]))], []),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_NEW_LINE)])),
        do(send(l_stringBuffer, jm_append, [sf('JcCollidableDestroyableDamageableLayer', 'READYFOREXPLOSION')])),
        do(send(l_stringBuffer, jm_appendboolean, [fld(this, f_readyForExplosion)])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_NEW_LINE)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonStrings), f_INIT)])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [fld(l_positionStrings, f_X_LABEL)])),
        do(send(l_stringBuffer, jm_appendint, [fld(this, f_initX)])),
        do(send(l_stringBuffer, jm_append, [fld(l_positionStrings, f_Y_LABEL)])),
        do(send(l_stringBuffer, jm_appendint, [fld(this, f_initX)])),
        do(send(l_stringBuffer, jm_append, [fld(l_positionStrings, f_Z_LABEL)])),
        do(send(l_stringBuffer, jm_appendint, [fld(this, f_initZ)]))]).

    
jmethod('JcCollidableDestroyableDamageableLayer', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(this, jm_toStringAppend, [l_stringBuffer])),
        ret(send(l_stringBuffer, jm_toString, []))]).

