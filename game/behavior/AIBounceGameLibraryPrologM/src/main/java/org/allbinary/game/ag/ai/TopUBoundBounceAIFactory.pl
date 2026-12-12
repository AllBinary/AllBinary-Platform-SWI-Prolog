% Generated Code Do Not Modify

jclass('JcTopUBoundBounceAIFactory', 'JObject', ['JcArtificialIntelligenceInterfaceFactoryInterface'], [], [], 'org.allbinary.game.ag.ai', class).

jmethod('JcTopUBoundBounceAIFactory', s, jclinit, [],
    [nop]).

jmethod('JcTopUBoundBounceAIFactory', s, jnew, [],
    [ret(alloc('JcTopUBoundBounceAIFactory', jinit_JcTopUBoundBounceAIFactory, [], false))]).

jmethod('JcTopUBoundBounceAIFactory', i, jinit_JcTopUBoundBounceAIFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcTopUBoundBounceAIFactory', i, jm_getInstance, [l_hashtable, l_ownerLayerInterface, l_gameInput],
    [nop,
        local(l_velocityInterfaceCompositeInterface, l_ownerLayerInterface),
        local(l_velocityInterface, send(l_velocityInterfaceCompositeInterface, jm_getVelocityProperties, [])),
        local(l_maxDistancePerTick, bin(i, shr, send(l_velocityInterface, jm_getMaxForwardVelocity, []), send(send(l_velocityInterface, jm_getVelocityXBasicDecimalP, []), jm_getScaledFactor, []))),
        local(l_halfWidth, bin(i, add, bin(i, add, bin(i, mul, send(l_ownerLayerInterface, jm_getWidth, []), 2), l_maxDistancePerTick), 1)),
        local(l_halfHeight, bin(i, add, bin(i, add, bin(i, mul, send(l_ownerLayerInterface, jm_getHeight, []), 2), l_maxDistancePerTick), 1)),
        local(l_point, send(scall('JcPointFactory', jm_getInstance, []), jm_createXY, [l_halfWidth, bin(i, add, l_halfHeight, 60)])),
        local(l_displayInfo, scall('JcDisplayInfoSingleton', jm_getInstance, [])),
        local(l_rectangle, new('JcRectangle', [l_point, bin(i, sub, bin(i, sub, send(l_displayInfo, jm_getLastWidth, []), l_halfWidth), send(l_point, jm_getX, [])), bin(i, sub, bin(i, sub, send(l_displayInfo, jm_getLastHeight, []), l_halfHeight), send(l_point, jm_getY, []))])),
        ret(new('JcBoundBounceAI', [l_ownerLayerInterface, l_gameInput, new('JcTopULayerBounds', [l_rectangle]), new('JcReverseVelocityBoundsVisitor', [l_ownerLayerInterface])]))]).

