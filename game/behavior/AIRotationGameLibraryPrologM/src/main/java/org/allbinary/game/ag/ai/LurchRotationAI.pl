% Generated Code Do Not Modify

jclass('JcLurchRotationAI', 'JcLurchAI', [], [f_rotationAnimationInterface = null], [], 'org.allbinary.game.ag.ai', class).

jmethod('JcLurchRotationAI', s, jclinit, [],
    [nop,
        do(scall('JcLurchAI', jclinit, []))]).

    
jmethod('JcLurchRotationAI', s, jnew, [l_ownerLayerInterface, l_gameInput],
    [ret(alloc('JcLurchRotationAI', jinit_JcLurchRotationAI, [l_ownerLayerInterface, l_gameInput], false))]).

jmethod('JcLurchRotationAI', i, jinit_JcLurchRotationAI, [l_ownerLayerInterface, l_gameInput],
    [nop,
        do(nv(this, 'JcLurchAI', jinit_JcLurchAI, [l_ownerLayerInterface, l_gameInput])),
        local(l_rotationAnimationInterfaceCompositeInterface, send(this, jm_getOwnerLayerInterface, [])),
        set(fld(this, f_rotationAnimationInterface), send(l_rotationAnimationInterfaceCompositeInterface, jm_getRotationAnimationInterface, [])),
        do(send(this, jm_update, []))]).

    
jmethod('JcLurchRotationAI', i, jm_reverse, [],
    [nop,
        do(sup(this, 'JcLurchAI', jm_reverse, [])),
        do(send(this, jm_update, []))]).

    
jmethod('JcLurchRotationAI', i, jm_update, [],
    [nop,
        if(eq(fld(this, f_currentRelativeAngle), 0), [
            local(l_rotationAnimationInterface, fld(this, f_rotationAnimationInterface)),
            local(l_angleIncrementInfo, send(send(l_rotationAnimationInterface, jm_getAngleInfoP, []), jm_getAngleIncrementInfo, [])),
            local(l_rotationAnimationInterfaceCompositeInterface, send(this, jm_getOwnerLayerInterface, [])),
            do(send(l_rotationAnimationInterfaceCompositeInterface, jm_setFrame, [send(fld(l_angleIncrementInfo, f_RIGHT_FRAME), jm_intValue, [])]))], [
            if(eq(fld(this, f_currentRelativeAngle), 180), [
            local(l_rotationAnimationInterface, fld(this, f_rotationAnimationInterface)),
            local(l_angleIncrementInfo, send(send(l_rotationAnimationInterface, jm_getAngleInfoP, []), jm_getAngleIncrementInfo, [])),
            local(l_rotationAnimationInterfaceCompositeInterface, send(this, jm_getOwnerLayerInterface, [])),
            do(send(l_rotationAnimationInterfaceCompositeInterface, jm_setFrame, [send(fld(l_angleIncrementInfo, f_LEFT_FRAME), jm_intValue, [])]))], [])])]).

