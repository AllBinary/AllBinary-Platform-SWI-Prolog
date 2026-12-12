% Generated Code Do Not Modify

jclass('JcMultiplayerBehavior', 'JObject', [], [], ['NULL_MULTIPLAYER_BEHAVIOR' = null], 'org.allbinary.game.multiplayer.layer', class).

jmethod('JcMultiplayerBehavior', s, jclinit, [],
    [nop,
        set(sf('JcMultiplayerBehavior', 'NULL_MULTIPLAYER_BEHAVIOR'), new('JcMultiplayerBehavior', [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]))]).

    
jmethod('JcMultiplayerBehavior', s, jnew, [l_username],
    [ret(alloc('JcMultiplayerBehavior', jinit_JcMultiplayerBehavior, [l_username], false))]).

jmethod('JcMultiplayerBehavior', i, jinit_JcMultiplayerBehavior, [l_username],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcMultiplayerBehavior', i, jm_startTick, [],
    [nop]).

    
jmethod('JcMultiplayerBehavior', i, jm_endTick, [],
    [nop]).

    
jmethod('JcMultiplayerBehavior', i, jm_getApproximateElapsed, [],
    [nop,
        ret(0)]).

