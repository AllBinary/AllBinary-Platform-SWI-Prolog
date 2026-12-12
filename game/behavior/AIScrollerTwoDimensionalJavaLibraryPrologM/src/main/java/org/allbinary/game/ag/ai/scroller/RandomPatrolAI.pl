% Generated Code Do Not Modify

jclass('JcRandomPatrolAI', 'JcBasePatrolAI', [], [f_changedDirection = false], [], 'org.allbinary.game.ag.ai.scroller', class).

jmethod('JcRandomPatrolAI', s, jclinit, [],
    [nop,
        do(scall('JcBasePatrolAI', jclinit, []))]).

    
jmethod('JcRandomPatrolAI', s, jnew, [l_hashtable, l_ownerLayerInterface, l_gameInput],
    [ret(alloc('JcRandomPatrolAI', jinit_JcRandomPatrolAI, [l_hashtable, l_ownerLayerInterface, l_gameInput], false))]).

jmethod('JcRandomPatrolAI', i, jinit_JcRandomPatrolAI, [l_hashtable, l_ownerLayerInterface, l_gameInput],
    [nop,
        do(nv(this, 'JcBasePatrolAI', jinit_JcBasePatrolAI, [l_hashtable, l_ownerLayerInterface, l_gameInput])),
        set(fld(this, f_changedDirection), true),
        do(send(this, jm_updateRandomDistance, []))]).

    
jmethod('JcRandomPatrolAI', i, jm_updateRandomDistance, [],
    [nop,
        set(fld(this, f_currentDistance), send(scall('JcMyRandomFactory', jm_getInstance, []), jm_getAbsoluteNextInt, [send(fld(this, f_maxDistance), jm_intValue, [])]))]).

    
jmethod('JcRandomPatrolAI', i, jm_processAI, [l_allBinaryLayerManager],
    [nop,
        do(sup(this, 'JcBasePatrolAI', jm_update, [])),
        do(sup(this, 'JcBasePatrolAI', jm_processKeyAI, [fld(this, f_keyDirection)])),
        if(fld(this, f_changedDirection), [
            do(sup(this, 'JcBasePatrolAI', jm_processKeyAI, [sf('JcCanvas', 'KEY_NUM1')])),
            do(send(this, jm_updateRandomDistance, [])),
            set(fld(this, f_changedDirection), false)], [])]).

    
jmethod('JcRandomPatrolAI', i, jm_nextDirection, [],
    [nop,
        do(sup(this, 'JcBasePatrolAI', jm_nextDirection, [])),
        set(fld(this, f_changedDirection), true)]).

