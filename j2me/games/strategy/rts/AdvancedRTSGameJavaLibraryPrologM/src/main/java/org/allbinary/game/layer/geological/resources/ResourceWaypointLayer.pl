% Generated Code Do Not Modify

jclass('JcResourceWaypointLayer', 'JcWaypointLayer', [], [], [], 'org.allbinary.game.layer.geological.resources', class).

jmethod('JcResourceWaypointLayer', s, jclinit, [],
    [nop,
        do(scall('JcWaypointLayer', jclinit, []))]).

    
jmethod('JcResourceWaypointLayer', s, jnew, [l_remoteInfo, l_parentLayer, l_groupInterface, l_rootName, l_name, l_animationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFactoryInterface, l_rectangle, l_x, l_y],
    [ret(alloc('JcResourceWaypointLayer', jinit_JcResourceWaypointLayer, [l_remoteInfo, l_parentLayer, l_groupInterface, l_rootName, l_name, l_animationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFactoryInterface, l_rectangle, l_x, l_y], false))]).

jmethod('JcResourceWaypointLayer', i, jinit_JcResourceWaypointLayer, [l_remoteInfo, l_parentLayer, l_groupInterface, l_rootName, l_name, l_animationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFactoryInterface, l_rectangle, l_x, l_y],
    [nop,
        do(nv(this, 'JcWaypointLayer', jinit_JcWaypointLayer, [l_remoteInfo, l_parentLayer, l_groupInterface, l_rootName, l_name, l_animationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFactoryInterface, l_rectangle, l_x, l_y]))]).

    
jmethod('JcResourceWaypointLayer', i, jm_createHudPaintable, [],
    [nop,
        local(l_rtsLayerHudPaintable, scall('JcGeologicalResourceInfoHudPaintableSingleton', jm_getInstance, [])),
        do(send(l_rtsLayerHudPaintable, jm_setBasicColorP, [send(fld(this, f_allBinaryGameLayerManagerP), jm_getForegroundBasicColor, [])])),
        do(send(l_rtsLayerHudPaintable, jm_setRtsLayer, [this])),
        ret(l_rtsLayerHudPaintable)]).

    
jmethod('JcResourceWaypointLayer', i, jm_getHudPaintable, [],
    [nop,
        local(l_rtsLayerHudPaintable, scall('JcGeologicalResourceInfoHudPaintableSingleton', jm_getInstance, [])),
        ret(l_rtsLayerHudPaintable)]).

