% Generated Code Do Not Modify

jclass('JcVisualWaypointLayer', 'JcWaypointLayer', [], [], [], 'org.allbinary.game.layer.waypoint', class).

jmethod('JcVisualWaypointLayer', s, jclinit, [],
    [nop,
        do(scall('JcWaypointLayer', jclinit, []))]).

    
jmethod('JcVisualWaypointLayer', s, jnew, [l_remoteInfo, l_parentLayer, l_groupInterface, l_rootName, l_name, l_animationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFactoryInterface, l_rectangle, l_x, l_y],
    [ret(alloc('JcVisualWaypointLayer', jinit_JcVisualWaypointLayer, [l_remoteInfo, l_parentLayer, l_groupInterface, l_rootName, l_name, l_animationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFactoryInterface, l_rectangle, l_x, l_y], false))]).

jmethod('JcVisualWaypointLayer', i, jinit_JcVisualWaypointLayer, [l_remoteInfo, l_parentLayer, l_groupInterface, l_rootName, l_name, l_animationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFactoryInterface, l_rectangle, l_x, l_y],
    [nop,
        do(nv(this, 'JcWaypointLayer', jinit_JcWaypointLayer, [l_remoteInfo, l_parentLayer, l_groupInterface, l_rootName, l_name, l_animationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFactoryInterface, l_rectangle, l_x, l_y]))]).

    
jmethod('JcVisualWaypointLayer', i, jm_createHudPaintable, [],
    [nop,
        local(l_rtsLayerHudPaintable, scall('JcWaypointInfoHudPaintableSingleton', jm_getInstance, [])),
        do(send(l_rtsLayerHudPaintable, jm_setBasicColorP, [send(fld(this, f_allBinaryGameLayerManagerP), jm_getForegroundBasicColor, [])])),
        do(send(l_rtsLayerHudPaintable, jm_setRtsLayer, [this])),
        ret(l_rtsLayerHudPaintable)]).

    
jmethod('JcVisualWaypointLayer', i, jm_getHudPaintable, [],
    [nop,
        local(l_rtsLayerHudPaintable, scall('JcWaypointInfoHudPaintableSingleton', jm_getInstance, [])),
        ret(l_rtsLayerHudPaintable)]).

