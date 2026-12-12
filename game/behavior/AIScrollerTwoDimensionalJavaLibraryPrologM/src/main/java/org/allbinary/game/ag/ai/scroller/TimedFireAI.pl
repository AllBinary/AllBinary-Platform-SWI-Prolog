% Generated Code Do Not Modify

jclass('JcTimedFireAI', 'JcBasicAI', [], [f_maxFireDelayTimeHelper = null, f_delay = 0], ['TIME' = null], 'org.allbinary.game.ag.ai.scroller', class).

jmethod('JcTimedFireAI', s, jclinit, [],
    [nop,
        do(scall('JcBasicAI', jclinit, [])),
        set(sf('JcTimedFireAI', 'TIME'), send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_getAt, [1]))]).

    
jmethod('JcTimedFireAI', s, jnew, [l_delay, l_ownerLayerInterface, l_gameInput],
    [ret(alloc('JcTimedFireAI', jinit_JcTimedFireAI, [l_delay, l_ownerLayerInterface, l_gameInput], false))]).

jmethod('JcTimedFireAI', i, jinit_JcTimedFireAI, [l_delay, l_ownerLayerInterface, l_gameInput],
    [nop,
        do(nv(this, 'JcBasicAI', jinit_JcBasicAI, [l_ownerLayerInterface, l_gameInput])),
        set(fld(this, f_maxFireDelayTimeHelper), new('JcTimeDelayHelper', [0])),
        set(fld(this, f_delay), l_delay)]).

    
jmethod('JcTimedFireAI', i, jm_processAI, [l_allBinaryLayerManager],
    [nop,
        if(any([and(ne(l_allBinaryLayerManager, null), not(inst(l_allBinaryLayerManager, 'JcAllBinaryLayerManager')))]), [ret(sup(this, 'JcBasicAI', jm_processAI, [l_allBinaryLayerManager]))], []),
        local(l_timeFiredInterface, send(this, jm_getOwnerLayerInterface, [])),
        if(and(send(fld(this, f_maxFireDelayTimeHelper), jm_isTime, [fld(scall('JcGameTickTimeDelayHelperFactory', jm_getInstance, []), f_startTime)]), cmp(lt, bin(l, add, send(l_timeFiredInterface, jm_getLastFireTime, []), fld(fld(this, f_maxFireDelayTimeHelper), f_delay)), send(fld(this, f_maxFireDelayTimeHelper), jm_getStartTime, []))), [
            do(sup(this, 'JcBasicAI', jm_processKeyAI, [sf('JcCanvas', 'KEY_NUM1')])),
            set(fld(fld(this, f_maxFireDelayTimeHelper), f_delay), fld(this, f_delay))], [])]).

