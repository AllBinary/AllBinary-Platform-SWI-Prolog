% Generated Code Do Not Modify

jclass('JcHealthBarAnimationInterfaceFactory', 'JObject', ['JcAnimationInterfaceFactoryInterface', 'JcProceduralAnimationInterfaceFactoryInterface'], [], [], 'org.allbinary.game.health', class).

jmethod('JcHealthBarAnimationInterfaceFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcHealthBarAnimationInterfaceFactory', s, jnew, [],
    [ret(alloc('JcHealthBarAnimationInterfaceFactory', jinit_JcHealthBarAnimationInterfaceFactory, [], false))]).

jmethod('JcHealthBarAnimationInterfaceFactory', i, jinit_JcHealthBarAnimationInterfaceFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcHealthBarAnimationInterfaceFactory', i, jm_getInstanceByLocation, [l_layerInterface, l_location],
    [nop,
        ret(new('JcHealthBarThreedAnimation', [l_layerInterface, l_location]))]).

    
jmethod('JcHealthBarAnimationInterfaceFactory', i, jm_getInstance, [l_instanceId],
    [nop,
        ret(null)]).

    
jmethod('JcHealthBarAnimationInterfaceFactory', i, jm_getInstanceAnimation, [l_animationInterface],
    [nop,
        ret(null)]).

    
jmethod('JcHealthBarAnimationInterfaceFactory', i, jm_setInitialScale, [l_scaleProperties],
    [nop]).

