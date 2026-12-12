% Generated Code Do Not Modify

jclass('JcStopAtEdgeAI', 'JcBasicAI', [], [], [], 'org.allbinary.game.ag.ai', class).

jmethod('JcStopAtEdgeAI', s, jclinit, [],
    [nop,
        do(scall('JcBasicAI', jclinit, []))]).

    
jmethod('JcStopAtEdgeAI', s, jnew, [l_ownerLayerInterface, l_gameInput],
    [ret(alloc('JcStopAtEdgeAI', jinit_JcStopAtEdgeAI, [l_ownerLayerInterface, l_gameInput], false))]).

jmethod('JcStopAtEdgeAI', i, jinit_JcStopAtEdgeAI, [l_ownerLayerInterface, l_gameInput],
    [nop,
        do(nv(this, 'JcBasicAI', jinit_JcBasicAI, [l_ownerLayerInterface, l_gameInput]))]).

    
jmethod('JcStopAtEdgeAI', i, jm_processAI, [l_allBinaryLayerManager],
    [nop,
        if(any([and(ne(l_allBinaryLayerManager, null), not(inst(l_allBinaryLayerManager, 'JcAllBinaryLayerManager')))]), [ret(sup(this, 'JcBasicAI', jm_processAI, [l_allBinaryLayerManager]))], []),
        local(l_ownerLayerInterface, send(this, jm_getOwnerLayerInterface, [])),
        local(l_velocityInterfaceCompositeInterface, l_ownerLayerInterface),
        local(l_velocityProperties, send(l_velocityInterfaceCompositeInterface, jm_getVelocityProperties, [])),
        local(l_x, send(l_ownerLayerInterface, jm_getXP, [])),
        local(l_y, send(l_ownerLayerInterface, jm_getYP, [])),
        local(l_x2, send(l_ownerLayerInterface, jm_getX2, [])),
        local(l_y2, send(l_ownerLayerInterface, jm_getY2, [])),
        local(l_width, send(l_ownerLayerInterface, jm_getWidth, [])),
        local(l_height, send(l_ownerLayerInterface, jm_getHeight, [])),
        local(l_displayInfo, scall('JcDisplayInfoSingleton', jm_getInstance, [])),
        if(cmp(gt, bin(i, add, l_x2, send(send(l_velocityProperties, jm_getVelocityXBasicDecimalP, []), jm_getScaled, [])), send(l_displayInfo, jm_getLastWidth, [])), [
            do(send(l_ownerLayerInterface, jm_setPosition, [bin(i, sub, send(l_displayInfo, jm_getLastWidth, []), l_width), l_y, send(l_ownerLayerInterface, jm_getZP, [])])),
            do(send(send(l_velocityProperties, jm_getVelocityYBasicDecimalP, []), jm_setint, [0]))], []),
        if(cmp(gt, bin(i, add, l_y2, send(send(l_velocityProperties, jm_getVelocityYBasicDecimalP, []), jm_getScaled, [])), send(l_displayInfo, jm_getLastHeight, [])), [
            do(send(l_ownerLayerInterface, jm_setPosition, [l_x, bin(i, sub, send(l_displayInfo, jm_getLastHeight, []), l_height), send(l_ownerLayerInterface, jm_getZP, [])])),
            do(send(send(l_velocityProperties, jm_getVelocityXBasicDecimalP, []), jm_setint, [0]))], []),
        if(cmp(lt, bin(i, add, l_x, send(send(l_velocityProperties, jm_getVelocityXBasicDecimalP, []), jm_getScaled, [])), 0), [
            do(send(l_ownerLayerInterface, jm_setPosition, [0, l_y, send(l_ownerLayerInterface, jm_getZP, [])])),
            do(send(send(l_velocityProperties, jm_getVelocityYBasicDecimalP, []), jm_setint, [0]))], []),
        if(cmp(lt, bin(i, add, l_y, send(send(l_velocityProperties, jm_getVelocityYBasicDecimalP, []), jm_getScaled, [])), 0), [
            do(send(l_ownerLayerInterface, jm_setPosition, [l_x, 0, send(l_ownerLayerInterface, jm_getZP, [])])),
            do(send(send(l_velocityProperties, jm_getVelocityXBasicDecimalP, []), jm_setint, [0]))], [])]).

