% Generated Code Do Not Modify

jclass('JcHorizontalManeuverAI', 'JcBasicAI', [], [f_currentRelativeAngle = 0, f_currentSpeed = 0], [], 'org.allbinary.game.ag.ai.tactical', class).

jmethod('JcHorizontalManeuverAI', s, jclinit, [],
    [nop,
        do(scall('JcBasicAI', jclinit, []))]).

    
jmethod('JcHorizontalManeuverAI', s, jnew, [l_ownerLayerInterface, l_gameInput],
    [ret(alloc('JcHorizontalManeuverAI', jinit_JcHorizontalManeuverAI, [l_ownerLayerInterface, l_gameInput], false))]).

jmethod('JcHorizontalManeuverAI', i, jinit_JcHorizontalManeuverAI, [l_ownerLayerInterface, l_gameInput],
    [nop,
        do(nv(this, 'JcBasicAI', jinit_JcBasicAI, [l_ownerLayerInterface, l_gameInput])),
        set(fld(this, f_currentRelativeAngle), 0),
        set(fld(this, f_currentSpeed), 5)]).

    
jmethod('JcHorizontalManeuverAI', i, jm_processAI, [l_allBinaryLayerManager],
    [nop,
        if(any([and(ne(l_allBinaryLayerManager, null), not(inst(l_allBinaryLayerManager, 'JcAllBinaryLayerManager')))]), [ret(sup(this, 'JcBasicAI', jm_processAI, [l_allBinaryLayerManager]))], []),
        local(l_ownerLayerInterface, send(this, jm_getOwnerLayerInterface, [])),
        local(l_x, send(l_ownerLayerInterface, jm_getXP, [])),
        if(cmp(le, bin(i, sub, send(l_ownerLayerInterface, jm_getXP, []), fld(this, f_currentSpeed)), 0), [
            do(send(this, jm_reverse, [])),
            do(send(this, jm_drop, []))], []),
        if(cmp(gt, bin(i, add, send(l_ownerLayerInterface, jm_getX2, []), fld(this, f_currentSpeed)), send(scall('JcDisplayInfoSingleton', jm_getInstance, []), jm_getLastWidth, [])), [
            do(send(this, jm_reverse, [])),
            do(send(this, jm_accelerate, [])),
            do(send(this, jm_drop, []))], []),
        if(eq(fld(this, f_currentRelativeAngle), 0), [
            set(l_x, bin(i, add, l_x, fld(this, f_currentSpeed)))], [
            if(eq(fld(this, f_currentRelativeAngle), 180), [
            set(l_x, bin(i, sub, l_x, fld(this, f_currentSpeed)))], [])]),
        do(send(l_ownerLayerInterface, jm_setPosition, [l_x, send(l_ownerLayerInterface, jm_getYP, []), send(l_ownerLayerInterface, jm_getZP, [])])),
        if(eq(fld(this, f_currentRelativeAngle), 0), [
            do(sup(this, 'JcBasicAI', jm_processKeyAI, [sf('JcCanvas', 'KEY_NUM0')]))], [
            if(eq(fld(this, f_currentRelativeAngle), 180), [
            do(sup(this, 'JcBasicAI', jm_processKeyAI, [sf('JcCanvas', 'KEY_POUND')]))], [])])]).

    
jmethod('JcHorizontalManeuverAI', i, jm_reverse, [],
    [nop,
        if(eq(fld(this, f_currentRelativeAngle), 180), [
            set(fld(this, f_currentRelativeAngle), 0)], [
            if(eq(fld(this, f_currentRelativeAngle), 0), [
            set(fld(this, f_currentRelativeAngle), 180)], [])])]).

    
jmethod('JcHorizontalManeuverAI', i, jm_accelerate, [],
    [nop,
        if(cmp(lt, fld(this, f_currentSpeed), 20), [
            do(pre(fld(this, f_currentSpeed), i, 1))], [])]).

    
jmethod('JcHorizontalManeuverAI', i, jm_drop, [],
    [nop,
        local(l_ownerLayerInterface, send(this, jm_getOwnerLayerInterface, [])),
        local(l_y, send(l_ownerLayerInterface, jm_getYP, [])),
        if(cmp(gt, bin(i, add, send(l_ownerLayerInterface, jm_getY2, []), send(l_ownerLayerInterface, jm_getHeight, [])), send(scall('JcDisplayInfoSingleton', jm_getInstance, []), jm_getLastHeight, [])), [
            set(l_y, 0)], [
            set(l_y, bin(i, add, l_y, bin(i, add, send(l_ownerLayerInterface, jm_getHeight, []), 1)))]),
        do(send(l_ownerLayerInterface, jm_setPosition, [send(l_ownerLayerInterface, jm_getXP, []), l_y, send(l_ownerLayerInterface, jm_getZP, [])]))]).

