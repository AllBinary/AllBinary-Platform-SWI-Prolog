% Generated Code Do Not Modify

jclass('JcFlockingAI', 'JcBasicAI', [], [f_allowedDistance = 0], [], 'org.allbinary.game.ag.ai.scroller', class).

jmethod('JcFlockingAI', s, jclinit, [],
    [nop,
        do(scall('JcBasicAI', jclinit, []))]).

    
jmethod('JcFlockingAI', s, jnew, [l_hashtable, l_ownerLayerInterface, l_gameInput],
    [ret(alloc('JcFlockingAI', jinit_JcFlockingAI, [l_hashtable, l_ownerLayerInterface, l_gameInput], false))]).

jmethod('JcFlockingAI', i, jinit_JcFlockingAI, [l_hashtable, l_ownerLayerInterface, l_gameInput],
    [nop,
        do(nv(this, 'JcBasicAI', jinit_JcBasicAI, [l_ownerLayerInterface, l_gameInput])),
        local(l_allowedDistance, send(l_hashtable, jm_get, [sf('JcBasePatrolAI', 'MAX_DISTANCE')])),
        set(fld(this, f_allowedDistance), send(l_allowedDistance, jm_intValue, []))]).

    
jmethod('JcFlockingAI', i, jm_processAI, [l_allBinaryLayerManager],
    [nop,
        if(any([and(ne(l_allBinaryLayerManager, null), not(inst(l_allBinaryLayerManager, 'JcAllBinaryLayerManager')))]), [ret(sup(this, 'JcBasicAI', jm_processAI, [l_allBinaryLayerManager]))], []),
        local(l_maxDistance, 0),
        local(l_farAllbinaryLayer, sf('JcAllBinaryLayer', 'NULL_ALLBINARY_LAYER')),
        local(l_groupLayerManagerListener, scall('JcGroupLayerManagerListener', jm_getInstance, [])),
        local(l_list, send(l_groupLayerManagerListener, jm_getList, [fld(scall('JcBasicGroupFactory', jm_getInstance, []), f_ENEMY)])),
        local(l_size, send(l_list, jm_size, [])),
        local(l_allBinaryLayer, null),
        local(l_ownerLayerInterface, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_allBinaryLayer, send(l_list, jm_get, [l_index])),
            if(ne(send(l_allBinaryLayer, jm_getType, []), scall('JcWeaponLayer', jm_getStaticType, [])), [
                local(l_distance, send(this, jm_getXYDistance, [l_allBinaryLayer])),
                if(cmp(gt, l_distance, l_maxDistance), [
                    set(l_maxDistance, l_distance),
                    set(l_farAllbinaryLayer, l_allBinaryLayer),
                    if(cmp(gt, l_distance, fld(this, f_allowedDistance)), [
                        break], [])], [])], [])]),
        if(cmp(gt, l_maxDistance, fld(this, f_allowedDistance)), [
            if(ne(l_farAllbinaryLayer, sf('JcAllBinaryLayer', 'NULL_ALLBINARY_LAYER')), [
                set(l_ownerLayerInterface, send(this, jm_getOwnerLayerInterface, [])),
                if(cmp(lt, send(l_farAllbinaryLayer, jm_getXP, []), send(l_ownerLayerInterface, jm_getXP, [])), [
                    do(send(this, jm_processKeyAI, [sf('JcCanvas', 'LEFT')]))], [
                    if(cmp(gt, send(l_farAllbinaryLayer, jm_getXP, []), send(l_ownerLayerInterface, jm_getXP, [])), [
                    do(send(this, jm_processKeyAI, [sf('JcCanvas', 'RIGHT')]))], [
                    if(cmp(gt, send(l_farAllbinaryLayer, jm_getYP, []), send(l_ownerLayerInterface, jm_getYP, [])), [
                    do(send(this, jm_processKeyAI, [sf('JcCanvas', 'UP')]))], [
                    if(cmp(lt, send(l_farAllbinaryLayer, jm_getYP, []), send(l_ownerLayerInterface, jm_getYP, [])), [
                    do(send(this, jm_processKeyAI, [sf('JcCanvas', 'DOWN')]))], [])])])])], [])], [])]).

    
jmethod('JcFlockingAI', i, jm_getXYDistance, [l_allBinaryLayer],
    [nop,
        local(l_ownerLayerInterface, send(this, jm_getOwnerLayerInterface, [])),
        local(l_xTotalDistance, bin(i, sub, bin(i, add, send(l_allBinaryLayer, jm_getXP, []), send(l_allBinaryLayer, jm_getHalfWidth, [])), bin(i, add, send(l_ownerLayerInterface, jm_getXP, []), send(l_ownerLayerInterface, jm_getHalfWidth, [])))),
        local(l_yTotalDistance, bin(i, sub, bin(i, add, send(l_allBinaryLayer, jm_getYP, []), send(l_allBinaryLayer, jm_getHalfHeight, [])), bin(i, add, send(l_ownerLayerInterface, jm_getYP, []), send(l_ownerLayerInterface, jm_getHalfHeight, [])))),
        local(l_mathUtil, scall('JcMathUtil', jm_getInstance, [])),
        local(l_totalDistance, bin(i, add, send(l_mathUtil, jm_abs, [l_xTotalDistance]), send(l_mathUtil, jm_abs, [l_yTotalDistance]))),
        ret(l_totalDistance)]).

