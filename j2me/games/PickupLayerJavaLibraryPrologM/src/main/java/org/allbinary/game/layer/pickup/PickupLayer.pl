% Generated Code Do Not Modify

jclass('JcPickupLayer', 'JcMultiPlayerGameLayer', ['JcPickedUpLayerInterface', 'JcPickupableInterface'], [f_pickedUpLayerInterfaceFactoryInterface = null, f_destroyed = false, f_animationInterface = null], [], 'org.allbinary.game.layer.pickup', class).

jmethod('JcPickupLayer', s, jclinit, [],
    [nop,
        do(scall('JcMultiPlayerGameLayer', jclinit, []))]).

    
jmethod('JcPickupLayer', s, jnew, [l_name, l_remoteInfo, l_total, l_pickedUpLayerInterfaceFactoryInterface, l_animationInterface, l_rectangle, l_viewPosition],
    [ret(alloc('JcPickupLayer', jinit_JcPickupLayer, [l_name, l_remoteInfo, l_total, l_pickedUpLayerInterfaceFactoryInterface, l_animationInterface, l_rectangle, l_viewPosition], false))]).

jmethod('JcPickupLayer', i, jinit_JcPickupLayer, [l_name, l_remoteInfo, l_total, l_pickedUpLayerInterfaceFactoryInterface, l_animationInterface, l_rectangle, l_viewPosition],
    [nop,
        do(nv(this, 'JcMultiPlayerGameLayer', jinit_JcMultiPlayerGameLayer, [l_remoteInfo, fld(scall('JcBasicGroupFactory', jm_getInstance, []), f_NONE_ARRAY), l_name, l_rectangle, l_viewPosition])),
        set(fld(this, f_pickedUpLayerInterfaceFactoryInterface), sf('JcCountedPickedUpLayerInterfaceFactory', 'NULL_COUNTED_PICKUP_LAYER_FACTORY')),
        set(fld(this, f_animationInterface), send(scall('JcNullAnimationFactory', jm_getFactoryInstance, []), jm_getInstance, [0])),
        do(send(this, jm_setCollidableInferface, [send(scall('JcCollidableAlwaysPickupNeverCollideBehaviorFactory', jm_getInstance, []), jm_createBehavior, [])])),
        do(send(this, jm_setLayerWidth, [10])),
        do(send(this, jm_setLayerHeight, [10])),
        do(send(this, jm_init, [l_pickedUpLayerInterfaceFactoryInterface, l_animationInterface]))]).

    
jmethod('JcPickupLayer', i, jm_init, [l_pickedUpLayerInterfaceFactoryInterface, l_animationInterface],
    [nop,
        set(fld(this, f_pickedUpLayerInterfaceFactoryInterface), l_pickedUpLayerInterfaceFactoryInterface),
        set(fld(this, f_animationInterface), l_animationInterface),
        do(send(this, jm_setDestroyed, [false]))]).

    
jmethod('JcPickupLayer', i, jm_initXYZ, [l_x, l_y, l_z],
    [nop,
        do(send(this, jm_setPosition, [l_x, l_y, l_z]))]).

    
jmethod('JcPickupLayer', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcMultiPlayerGameLayer', jm_paint, [l_graphics]))], []),
        local(l_viewPosition, send(this, jm_getViewPosition, [])),
        local(l_viewX, send(l_viewPosition, jm_getX, [])),
        local(l_viewY, send(l_viewPosition, jm_getY, [])),
        do(send(fld(this, f_animationInterface), jm_paintXY, [l_graphics, l_viewX, l_viewY]))]).

    
jmethod('JcPickupLayer', i, jm_paintThreed, [l_graphics],
    [nop,
        local(l_viewPosition, send(this, jm_getViewPosition, [])),
        local(l_viewX, send(l_viewPosition, jm_getX, [])),
        local(l_viewY, send(l_viewPosition, jm_getY, [])),
        do(send(fld(this, f_animationInterface), jm_paintThreedXYZ, [l_graphics, l_viewX, l_viewY, 3]))]).

    
jmethod('JcPickupLayer', i, jm_getPickedUpLayerInterfaceFactoryInterface, [],
    [nop,
        ret(fld(this, f_pickedUpLayerInterfaceFactoryInterface))]).

    
jmethod('JcPickupLayer', i, jm_setPickedUp, [],
    [nop,
        do(send(this, jm_setDestroyed, [true]))]).

    
jmethod('JcPickupLayer', i, jm_isDestroyed, [],
    [nop,
        ret(fld(this, f_destroyed))]).

    
jmethod('JcPickupLayer', i, jm_setDestroyed, [l_destroyed],
    [nop,
        set(fld(this, f_destroyed), l_destroyed),
        if(send(this, jm_isDestroyed, []), [
            do(send(scall('JcDestroyedLayerProcessor', jm_getInstance, []), jm_add, [this]))], [])]).

    
jmethod('JcPickupLayer', i, jm_damage, [l_damage, l_damageType],
    [nop]).

    
jmethod('JcPickupLayer', i, jm_getDamage, [l_damageType],
    [nop,
        ret(0)]).

    
jmethod('JcPickupLayer', i, jm_set, [l_gl],
    [nop,
        local(l_openGLSurfaceChangedInterface, fld(this, f_animationInterface)),
        do(send(l_openGLSurfaceChangedInterface, jm_set, [l_gl]))]).

