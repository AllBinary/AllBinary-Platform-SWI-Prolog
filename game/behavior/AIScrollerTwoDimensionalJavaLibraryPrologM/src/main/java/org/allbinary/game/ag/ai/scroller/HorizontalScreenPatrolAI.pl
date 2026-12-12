% Generated Code Do Not Modify

jclass('JcHorizontalScreenPatrolAI', 'JcBasicAI', [], [f_keyDirection = 0, f_displayInfoSingleton = null, f_firingX = 0, f_firedIndex = 0, f_MAX_FIRE = 0, f_timeDelayHelper = null, f_secondaryPlayerQueue = null, f_sound = null], ['SOUND' = null], 'org.allbinary.game.ag.ai.scroller', class).

jmethod('JcHorizontalScreenPatrolAI', s, jclinit, [],
    [nop,
        do(scall('JcBasicAI', jclinit, [])),
        set(sf('JcHorizontalScreenPatrolAI', 'SOUND'), send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_getAt, [433]))]).

    
jmethod('JcHorizontalScreenPatrolAI', s, jnew, [l_hashtable, l_ownerLayerInterface, l_gameInput],
    [ret(alloc('JcHorizontalScreenPatrolAI', jinit_JcHorizontalScreenPatrolAI, [l_hashtable, l_ownerLayerInterface, l_gameInput], false))]).

jmethod('JcHorizontalScreenPatrolAI', i, jinit_JcHorizontalScreenPatrolAI, [l_hashtable, l_ownerLayerInterface, l_gameInput],
    [nop,
        do(nv(this, 'JcBasicAI', jinit_JcBasicAI, [l_ownerLayerInterface, l_gameInput])),
        set(fld(this, f_keyDirection), sf('JcCanvas', 'LEFT')),
        set(fld(this, f_displayInfoSingleton), scall('JcDisplayInfoSingleton', jm_getInstance, [])),
        set(fld(this, f_firingX), send(fld(this, f_displayInfoSingleton), jm_getLastHalfWidth, [])),
        set(fld(this, f_firedIndex), 0),
        set(fld(this, f_MAX_FIRE), 28),
        set(fld(this, f_timeDelayHelper), new('JcTimeDelayHelper', [240])),
        set(fld(this, f_secondaryPlayerQueue), scall('JcSecondaryPlayerQueueFactory', jm_getInstance, [])),
        set(fld(this, f_sound), send(l_hashtable, jm_get, [sf('JcHorizontalScreenPatrolAI', 'SOUND')])),
        if(eq(fld(this, f_sound), null), [
            throw(new('JcException', ["No Sound Provided!!"]))], [])]).

    
jmethod('JcHorizontalScreenPatrolAI', i, jm_processAI, [l_allBinaryLayerManager],
    [nop,
        if(any([and(ne(l_allBinaryLayerManager, null), not(inst(l_allBinaryLayerManager, 'JcAllBinaryLayerManager')))]), [ret(sup(this, 'JcBasicAI', jm_processAI, [l_allBinaryLayerManager]))], []),
        do(sup(this, 'JcBasicAI', jm_processKeyAI, [fld(this, f_keyDirection)])),
        if(send(fld(this, f_timeDelayHelper), jm_isTimeTNT, []), [
            local(l_layerInterface, send(this, jm_getOwnerLayerInterface, [])),
            local(l_currentOwnerLayerX, send(l_layerInterface, jm_getXP, [])),
            if(cmp(lt, l_currentOwnerLayerX, neg(i, send(l_layerInterface, jm_getWidth, []))), [
                local(l_y, send(scall('JcMyRandomFactory', jm_getInstance, []), jm_getAbsoluteNextIntAllowZero, [50])),
                do(send(l_layerInterface, jm_setPosition, [bin(i, add, bin(i, add, send(fld(this, f_displayInfoSingleton), jm_getLastWidth, []), send(l_layerInterface, jm_getWidth, [])), 50), l_y, send(l_layerInterface, jm_getZP, [])])),
                set(fld(this, f_firedIndex), 0),
                set(fld(this, f_firingX), bin(i, add, send(fld(this, f_displayInfoSingleton), jm_getLastHalfWidth, []), send(scall('JcMyRandomFactory', jm_getInstance, []), jm_getNextInt, [send(fld(this, f_displayInfoSingleton), jm_getLastHalfWidth, [])]))),
                do(send(fld(this, f_secondaryPlayerQueue), jm_add, [fld(this, f_sound)]))], []),
            if(and(cmp(lt, l_currentOwnerLayerX, fld(this, f_firingX)), cmp(gt, l_currentOwnerLayerX, neg(i, send(l_layerInterface, jm_getWidth, [])))), [
                do(sup(this, 'JcBasicAI', jm_processKeyAI, [sf('JcCanvas', 'KEY_NUM1')])),
                local(l_gameLayerManager, l_allBinaryLayerManager),
                local(l_FIRE, bin(i, shr, bin(i, add, send(send(l_gameLayerManager, jm_getGameInfo, []), jm_getCurrentLevel, []), 12), 2)),
                if(cmp(gt, l_FIRE, fld(this, f_MAX_FIRE)), [
                    set(l_FIRE, fld(this, f_MAX_FIRE))], []),
                if(cmp(gt, fld(this, f_firedIndex), l_FIRE), [
                    set(fld(this, f_firedIndex), 0),
                    set(fld(this, f_firingX), sf('JcInteger', 'MIN_VALUE'))], []),
                do(pre(fld(this, f_firedIndex), i, 1))], [])], [])]).

    
jmethod('JcHorizontalScreenPatrolAI', i, jm_nextDirection, [],
    [nop]).

