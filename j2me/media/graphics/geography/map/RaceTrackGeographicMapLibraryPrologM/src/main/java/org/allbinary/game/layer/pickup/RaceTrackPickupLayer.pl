% Generated Code Do Not Modify

jclass('JcRaceTrackPickupLayer', 'JcPickupLayer', [], [f_viewPositionEventHandler = null], ['NAME' = null], 'org.allbinary.game.layer.pickup', class).

jmethod('JcRaceTrackPickupLayer', s, jclinit, [],
    [nop,
        do(scall('JcPickupLayer', jclinit, [])),
        set(sf('JcRaceTrackPickupLayer', 'NAME'), "RaceTrackPickupLayer")]).

    
jmethod('JcRaceTrackPickupLayer', s, jnew, [],
    [ret(alloc('JcRaceTrackPickupLayer', jinit_JcRaceTrackPickupLayer, [], false))]).

jmethod('JcRaceTrackPickupLayer', i, jinit_JcRaceTrackPickupLayer, [],
    [nop,
        do(nv(this, 'JcPickupLayer', jinit_JcPickupLayer, [sf('JcRaceTrackPickupLayer', 'NAME'), sf('JcRemoteInfo', 'REMOTE_INFO'), 0, sf('JcCountedPickedUpLayerInterfaceFactory', 'NULL_COUNTED_PICKUP_LAYER_FACTORY'), send(scall('JcNullAnimationFactory', jm_getFactoryInstance, []), jm_getInstance, [0]), new('JcRectangle', [fld(scall('JcPointFactory', jm_getInstance, []), f_ZERO_ZERO), 0, 0]), new('JcTileLayerPositionIntoViewPosition', [])])),
        set(fld(this, f_viewPositionEventHandler), scall('JcViewPositionEventHandler', jm_getInstance, []))]).

    
jmethod('JcRaceTrackPickupLayer', i, jm_setTiledLayer, [l_tiledLayer],
    [nop,
        local(l_viewPosition, send(this, jm_getViewPosition, [])),
        do(send(l_viewPosition, jm_setTiledLayer, [l_tiledLayer])),
        do(send(fld(this, f_viewPositionEventHandler), jm_addListener, [this]))]).

    
jmethod('JcRaceTrackPickupLayer', i, jm_setDestroyed, [l_destroyed],
    [nop,
        do(sup(this, 'JcPickupLayer', jm_setDestroyed, [l_destroyed])),
        if(send(this, jm_isDestroyed, []), [
            do(send(fld(this, f_viewPositionEventHandler), jm_removeListener, [this]))], [])]).

