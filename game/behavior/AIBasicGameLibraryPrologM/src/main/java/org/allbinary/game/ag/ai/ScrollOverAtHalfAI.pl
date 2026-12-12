% Generated Code Do Not Modify

jclass('JcScrollOverAtHalfAI', 'JcBasicAI', [], [], [], 'org.allbinary.game.ag.ai', class).

jmethod('JcScrollOverAtHalfAI', s, jclinit, [],
    [nop,
        do(scall('JcBasicAI', jclinit, []))]).

    
jmethod('JcScrollOverAtHalfAI', s, jnew, [l_ownerLayerInterface, l_gameInput],
    [ret(alloc('JcScrollOverAtHalfAI', jinit_JcScrollOverAtHalfAI, [l_ownerLayerInterface, l_gameInput], false))]).

jmethod('JcScrollOverAtHalfAI', i, jinit_JcScrollOverAtHalfAI, [l_ownerLayerInterface, l_gameInput],
    [nop,
        do(nv(this, 'JcBasicAI', jinit_JcBasicAI, [l_ownerLayerInterface, l_gameInput]))]).

    
jmethod('JcScrollOverAtHalfAI', i, jm_processAI, [l_allBinaryLayerManager],
    [nop,
        if(any([and(ne(l_allBinaryLayerManager, null), not(inst(l_allBinaryLayerManager, 'JcAllBinaryLayerManager')))]), [ret(sup(this, 'JcBasicAI', jm_processAI, [l_allBinaryLayerManager]))], []),
        local(l_ownerLayerInterface, send(this, jm_getOwnerLayerInterface, [])),
        local(l_x, send(l_ownerLayerInterface, jm_getXP, [])),
        local(l_y, send(l_ownerLayerInterface, jm_getYP, [])),
        local(l_halfWidth, send(l_ownerLayerInterface, jm_getHalfWidth, [])),
        local(l_halfHeight, send(l_ownerLayerInterface, jm_getHalfHeight, [])),
        local(l_displayInfo, scall('JcDisplayInfoSingleton', jm_getInstance, [])),
        if(cmp(gt, l_x, bin(i, sub, send(l_displayInfo, jm_getLastWidth, []), l_halfWidth)), [
            do(send(l_ownerLayerInterface, jm_setPosition, [bin(i, add, l_halfWidth, 1), l_y, send(l_ownerLayerInterface, jm_getZP, [])]))], []),
        if(cmp(gt, l_y, bin(i, sub, send(l_displayInfo, jm_getLastHeight, []), l_halfHeight)), [
            do(send(l_ownerLayerInterface, jm_setPosition, [l_x, bin(i, add, l_halfHeight, 1), send(l_ownerLayerInterface, jm_getZP, [])]))], []),
        if(cmp(lt, l_x, neg(i, l_halfWidth)), [
            do(send(l_ownerLayerInterface, jm_setPosition, [bin(i, sub, send(l_displayInfo, jm_getLastWidth, []), l_halfWidth), l_y, send(l_ownerLayerInterface, jm_getZP, [])]))], []),
        if(cmp(lt, l_y, neg(i, l_halfHeight)), [
            do(send(l_ownerLayerInterface, jm_setPosition, [l_x, bin(i, sub, send(l_displayInfo, jm_getLastHeight, []), l_halfHeight), send(l_ownerLayerInterface, jm_getZP, [])]))], [])]).

