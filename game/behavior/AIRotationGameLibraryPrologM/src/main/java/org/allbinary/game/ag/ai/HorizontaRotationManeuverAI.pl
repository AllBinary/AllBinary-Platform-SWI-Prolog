% Generated Code Do Not Modify

jclass('JcHorizontaRotationManeuverAI', 'JcBasicAI', ['JcArtificialIntelligenceTransitionInterface'], [f_circularIndexUtil = null, f_currentSpeedDivisor = 0, f_rotationAnimationInterface = null, f_baseVelocityInterface = null, f_velocityInterface = null], [], 'org.allbinary.game.ag.ai', class).

jmethod('JcHorizontaRotationManeuverAI', s, jclinit, [],
    [nop,
        do(scall('JcBasicAI', jclinit, []))]).

    
jmethod('JcHorizontaRotationManeuverAI', s, jnew, [l_ownerLayerInterface, l_gameInput],
    [ret(alloc('JcHorizontaRotationManeuverAI', jinit_JcHorizontaRotationManeuverAI, [l_ownerLayerInterface, l_gameInput], false))]).

jmethod('JcHorizontaRotationManeuverAI', i, jinit_JcHorizontaRotationManeuverAI, [l_ownerLayerInterface, l_gameInput],
    [nop,
        do(nv(this, 'JcBasicAI', jinit_JcBasicAI, [l_ownerLayerInterface, l_gameInput])),
        set(fld(this, f_circularIndexUtil), scall('JcCircularIndexUtil', jm_createInstanceAt, [10, sf('JcInteger', 'MAX_VALUE')])),
        set(fld(this, f_currentSpeedDivisor), 5),
        local(l_rotationAnimationInterfaceCompositeInterface, send(this, jm_getOwnerLayerInterface, [])),
        set(fld(this, f_rotationAnimationInterface), send(l_rotationAnimationInterfaceCompositeInterface, jm_getRotationAnimationInterface, [])),
        local(l_velocityInterfaceCompositeInterface, send(this, jm_getOwnerLayerInterface, [])),
        set(fld(this, f_baseVelocityInterface), send(l_velocityInterfaceCompositeInterface, jm_getVelocityProperties, [])),
        set(fld(this, f_velocityInterface), fld(this, f_baseVelocityInterface)),
        local(l_rotationAnimationInterface, fld(this, f_rotationAnimationInterface)),
        local(l_angleIncrementInfo, send(send(l_rotationAnimationInterface, jm_getAngleInfoP, []), jm_getAngleIncrementInfo, [])),
        do(send(l_rotationAnimationInterfaceCompositeInterface, jm_setFrame, [send(fld(l_angleIncrementInfo, f_RIGHT_FRAME), jm_intValue, [])]))]).

    
jmethod('JcHorizontaRotationManeuverAI', i, jm_transition, [],
    [nop,
        local(l_rotationAnimationInterface, fld(this, f_rotationAnimationInterface)),
        local(l_angleIncrementInfo, send(send(l_rotationAnimationInterface, jm_getAngleInfoP, []), jm_getAngleIncrementInfo, [])),
        local(l_rotationAnimationInterfaceCompositeInterface, send(this, jm_getOwnerLayerInterface, [])),
        do(send(l_rotationAnimationInterfaceCompositeInterface, jm_setFrame, [send(fld(l_angleIncrementInfo, f_RIGHT_FRAME), jm_intValue, [])])),
        local(l_allbinaryLayer, send(this, jm_getOwnerLayerInterface, [])),
        do(send(l_allbinaryLayer, jm_setPosition, [send(l_allbinaryLayer, jm_getXP, []), 1, send(l_allbinaryLayer, jm_getZP, [])]))]).

    
jmethod('JcHorizontaRotationManeuverAI', i, jm_processAI, [l_allBinaryLayerManager],
    [nop,
        if(any([and(ne(l_allBinaryLayerManager, null), not(inst(l_allBinaryLayerManager, 'JcAllBinaryLayerManager')))]), [ret(sup(this, 'JcBasicAI', jm_processAI, [l_allBinaryLayerManager]))], []),
        local(l_rotationAnimationInterface, fld(this, f_rotationAnimationInterface)),
        local(l_angleIncrementInfo, send(send(l_rotationAnimationInterface, jm_getAngleInfoP, []), jm_getAngleIncrementInfo, [])),
        local(l_frame, send(fld(this, f_rotationAnimationInterface), jm_getFrame, [])),
        local(l_ownerLayerInterface, send(this, jm_getOwnerLayerInterface, [])),
        if(and(cmp(le, bin(i, sub, send(l_ownerLayerInterface, jm_getXP, []), send(l_ownerLayerInterface, jm_getWidth, [])), 0), eq(l_frame, send(fld(l_angleIncrementInfo, f_LEFT_FRAME), jm_intValue, []))), [
            do(send(this, jm_reverse, [])),
            do(send(this, jm_drop, []))], []),
        local(l_displayInfo, scall('JcDisplayInfoSingleton', jm_getInstance, [])),
        if(and(cmp(gt, bin(i, add, send(l_ownerLayerInterface, jm_getX2, []), send(l_ownerLayerInterface, jm_getWidth, [])), send(l_displayInfo, jm_getLastWidth, [])), eq(l_frame, send(fld(l_angleIncrementInfo, f_RIGHT_FRAME), jm_intValue, []))), [
            do(send(this, jm_reverse, [])),
            do(send(this, jm_accelerate, [])),
            do(send(this, jm_drop, []))], []),
        local(l_index, send(fld(this, f_circularIndexUtil), jm_getIndex, [])),
        if(and(eq(bin(i, rem, l_index, fld(this, f_currentSpeedDivisor)), 0), eq(bin(i, rem, l_index, 2), 0)), [
            do(sup(this, 'JcBasicAI', jm_processKeyAI, [sf('JcCanvas', 'UP')])),
            do(send(fld(this, f_velocityInterface), jm_limitMaxXYVelocity, [bin(i, div, send(fld(this, f_velocityInterface), jm_getMaxForwardVelocity, []), fld(this, f_currentSpeedDivisor))]))], []),
        do(send(fld(this, f_circularIndexUtil), jm_next, [])),
        if(eq(l_frame, send(fld(l_angleIncrementInfo, f_LEFT_FRAME), jm_intValue, [])), [
            do(sup(this, 'JcBasicAI', jm_processKeyAI, [sf('JcCanvas', 'KEY_NUM0')]))], [
            if(eq(l_frame, send(fld(l_angleIncrementInfo, f_RIGHT_FRAME), jm_intValue, [])), [
            do(sup(this, 'JcBasicAI', jm_processKeyAI, [sf('JcCanvas', 'KEY_POUND')]))], [])])]).

    
jmethod('JcHorizontaRotationManeuverAI', i, jm_reverse, [],
    [nop,
        local(l_rotationAnimationInterface, fld(this, f_rotationAnimationInterface)),
        local(l_angleIncrementInfo, send(send(l_rotationAnimationInterface, jm_getAngleInfoP, []), jm_getAngleIncrementInfo, [])),
        local(l_frame, send(fld(this, f_rotationAnimationInterface), jm_getFrame, [])),
        if(eq(l_frame, send(fld(l_angleIncrementInfo, f_LEFT_FRAME), jm_intValue, [])), [
            local(l_rotationAnimationInterfaceCompositeInterface, send(this, jm_getOwnerLayerInterface, [])),
            do(send(l_rotationAnimationInterfaceCompositeInterface, jm_setFrame, [send(fld(l_angleIncrementInfo, f_RIGHT_FRAME), jm_intValue, [])])),
            do(send(fld(this, f_baseVelocityInterface), jm_zero, []))], [
            if(eq(l_frame, send(fld(l_angleIncrementInfo, f_RIGHT_FRAME), jm_intValue, [])), [
            local(l_rotationAnimationInterfaceCompositeInterface, send(this, jm_getOwnerLayerInterface, [])),
            do(send(l_rotationAnimationInterfaceCompositeInterface, jm_setFrame, [send(fld(l_angleIncrementInfo, f_LEFT_FRAME), jm_intValue, [])])),
            do(send(fld(this, f_baseVelocityInterface), jm_zero, []))], [])])]).

    
jmethod('JcHorizontaRotationManeuverAI', i, jm_accelerate, [],
    [nop,
        if(cmp(gt, fld(this, f_currentSpeedDivisor), 1), [
            do(pre(fld(this, f_currentSpeedDivisor), i, -1))], [])]).

    
jmethod('JcHorizontaRotationManeuverAI', i, jm_drop, [],
    [nop,
        local(l_displayInfo, scall('JcDisplayInfoSingleton', jm_getInstance, [])),
        local(l_ownerLayerInterface, send(this, jm_getOwnerLayerInterface, [])),
        local(l_y, send(l_ownerLayerInterface, jm_getYP, [])),
        if(cmp(gt, bin(i, add, send(l_ownerLayerInterface, jm_getY2, []), send(l_ownerLayerInterface, jm_getHeight, [])), send(l_displayInfo, jm_getLastHeight, [])), [
            set(l_y, 0)], [
            set(l_y, bin(i, add, l_y, bin(i, add, send(l_ownerLayerInterface, jm_getHeight, []), 1)))]),
        do(send(l_ownerLayerInterface, jm_setPosition, [send(l_ownerLayerInterface, jm_getXP, []), l_y, send(l_ownerLayerInterface, jm_getZP, [])]))]).

    
jmethod('JcHorizontaRotationManeuverAI', i, jm_getId, [],
    [nop,
        ret(sf('JcArtificialIntelligence', 'AI_ID'))]).

