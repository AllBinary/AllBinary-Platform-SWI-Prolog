% Generated Code Do Not Modify

jclass('JcScrollOverAllowOutsideAtEndAI', 'JcBasicAI', [], [], [], 'org.allbinary.game.ag.ai', class).

jmethod('JcScrollOverAllowOutsideAtEndAI', s, jclinit, [],
    [nop,
        do(scall('JcBasicAI', jclinit, []))]).

    
jmethod('JcScrollOverAllowOutsideAtEndAI', s, jnew, [l_ownerLayerInterface, l_gameInput],
    [ret(alloc('JcScrollOverAllowOutsideAtEndAI', jinit_JcScrollOverAllowOutsideAtEndAI, [l_ownerLayerInterface, l_gameInput], false))]).

jmethod('JcScrollOverAllowOutsideAtEndAI', i, jinit_JcScrollOverAllowOutsideAtEndAI, [l_ownerLayerInterface, l_gameInput],
    [nop,
        do(nv(this, 'JcBasicAI', jinit_JcBasicAI, [l_ownerLayerInterface, l_gameInput]))]).

    
jmethod('JcScrollOverAllowOutsideAtEndAI', i, jm_processAI, [l_allBinaryLayerManager],
    [nop,
        if(any([and(ne(l_allBinaryLayerManager, null), not(inst(l_allBinaryLayerManager, 'JcAllBinaryLayerManager')))]), [ret(sup(this, 'JcBasicAI', jm_processAI, [l_allBinaryLayerManager]))], []),
        local(l_ownerLayerInterface, send(this, jm_getOwnerLayerInterface, [])),
        local(l_x, send(l_ownerLayerInterface, jm_getXP, [])),
        local(l_y, send(l_ownerLayerInterface, jm_getYP, [])),
        local(l_width, send(l_ownerLayerInterface, jm_getWidth, [])),
        local(l_height, send(l_ownerLayerInterface, jm_getHeight, [])),
        local(l_displayInfo, scall('JcDisplayInfoSingleton', jm_getInstance, [])),
        if(cmp(gt, l_x, send(l_displayInfo, jm_getLastWidth, [])), [
            do(send(l_ownerLayerInterface, jm_setPosition, [neg(i, l_width), l_y, send(l_ownerLayerInterface, jm_getZP, [])]))], []),
        if(cmp(gt, l_y, send(l_displayInfo, jm_getLastHeight, [])), [
            do(send(l_ownerLayerInterface, jm_setPosition, [l_x, neg(i, l_height), send(l_ownerLayerInterface, jm_getZP, [])]))], []),
        if(cmp(lt, l_x, neg(i, l_width)), [
            do(send(l_ownerLayerInterface, jm_setPosition, [bin(i, add, send(l_displayInfo, jm_getLastWidth, []), l_width), l_y, send(l_ownerLayerInterface, jm_getZP, [])]))], []),
        if(cmp(lt, l_y, neg(i, l_height)), [
            do(send(l_ownerLayerInterface, jm_setPosition, [l_x, bin(i, add, send(l_displayInfo, jm_getLastHeight, []), l_height), send(l_ownerLayerInterface, jm_getZP, [])]))], [])]).

