% Generated Code Do Not Modify

jclass('JcWaypointLayer', 'JcAdvancedRTSGameLayer', [], [], [], 'org.allbinary.game.layer.waypoint', class).

jmethod('JcWaypointLayer', s, jclinit, [],
    [nop,
        do(scall('JcAdvancedRTSGameLayer', jclinit, []))]).

    
jmethod('JcWaypointLayer', s, jnew, [l_remoteInfo, l_parentLayer, l_groupInterface, l_rootName, l_name, l_animationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFactoryInterface, l_rectangle, l_x, l_y],
    [ret(alloc('JcWaypointLayer', jinit_JcWaypointLayer, [l_remoteInfo, l_parentLayer, l_groupInterface, l_rootName, l_name, l_animationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFactoryInterface, l_rectangle, l_x, l_y], false))]).

jmethod('JcWaypointLayer', i, jinit_JcWaypointLayer, [l_remoteInfo, l_parentLayer, l_groupInterface, l_rootName, l_name, l_animationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFactoryInterface, l_rectangle, l_x, l_y],
    [nop,
        do(nv(this, 'JcAdvancedRTSGameLayer', jinit_JcAdvancedRTSGameLayer, [l_remoteInfo, l_parentLayer, scall('JcAdvancedRTSProperties', jm_createProperties, []), l_groupInterface, l_rootName, l_name, new('JcHealth', [1000]), scall('JcNullRTSFormInputFactory', jm_getInstance, []), l_animationInterfaceFactoryInterface, l_animationInterfaceFactoryInterface, l_animationInterfaceFactoryInterface, l_animationInterfaceFactoryInterface, l_animationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFactoryInterface, l_rectangle, l_x, l_y, new('JcTileLayerPositionIntoViewPosition', [])])),
        do(send(this, jm_setCollidableInferface, [new('JcCollidableWaypointBehavior', [true])])),
        do(send(send(this, jm_getWaypointBehavior, []), jm_setWaypoint, [new('JcWaypoint', [this, scall('JcAttackSound', jm_getInstance, [])])])),
        do(send(this, jm_setAnimationInterface, [fld(this, f_indexedButShouldBeRotationAnimationInterface)]))]).

    
jmethod('JcWaypointLayer', i, jm_construct, [l_rtsPlayerLayerInterface],
    [nop,
        set(fld(this, f_percentCompleteP), 100),
        do(send(this, jm_initVisibility, [l_rtsPlayerLayerInterface]))]).

    
jmethod('JcWaypointLayer', i, jm_paint, [l_graphics],
    [nop,
        if(send(this, jm_isVisible, []), [
            do(sup(this, 'JcAdvancedRTSGameLayer', jm_paint, [l_graphics]))], [])]).

    
jmethod('JcWaypointLayer', i, jm_processTick, [l_allBinaryLayerManager],
    [nop,
        try([
            do(send(fld(this, f_indexedButShouldBeRotationAnimationInterface), jm_nextFrame, []))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "processTick", l_e]))])], none)]).

    
jmethod('JcWaypointLayer', i, jm_damage, [l_damage, l_damageType],
    [nop]).

    
jmethod('JcWaypointLayer', i, jm_getDamage, [l_damageType],
    [nop,
        ret(0)]).

    
jmethod('JcWaypointLayer', i, jm_setDestroyed, [l_destroyed],
    [nop,
        do(sup(this, 'JcAdvancedRTSGameLayer', jm_setDestroyed, [l_destroyed])),
        if(send(this, jm_isDestroyed, []), [
            do(send(scall('JcWaypointCellPositionHistory', jm_getInstance, []), jm_removeLayer, [this]))], [])]).

    
jmethod('JcWaypointLayer', i, jm_getType, [],
    [nop,
        ret(scall('JcWaypointLayer', jm_getStaticType, []))]).

    
jmethod('JcWaypointLayer', s, jm_getStaticType, [],
    [nop,
        ret(4)]).

    
jmethod('JcWaypointLayer', i, jm_isSelfUpgradeable, [],
    [nop,
        ret(false)]).

