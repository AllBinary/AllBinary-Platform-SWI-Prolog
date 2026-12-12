% Generated Code Do Not Modify

jclass('JcRemoteInfo', 'JObject', [], [], ['NEW_PLAYER_ID' = 0, 'REMOTE_INFO' = null], 'org.allbinary.game.multiplayer.layer', class).

jmethod('JcRemoteInfo', s, jclinit, [],
    [nop,
        set(sf('JcRemoteInfo', 'NEW_PLAYER_ID'), 0),
        set(sf('JcRemoteInfo', 'REMOTE_INFO'), new('JcRemoteInfo', [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), neg(i, 1), neg(i, 1), sf('JcRemoteInfo', 'NEW_PLAYER_ID')]))]).

    
jmethod('JcRemoteInfo', s, jnew, [l_username, l_actorSessionId, l_playerInputId, l_id],
    [ret(alloc('JcRemoteInfo', jinit_JcRemoteInfo, [l_username, l_actorSessionId, l_playerInputId, l_id], false))]).

jmethod('JcRemoteInfo', i, jinit_JcRemoteInfo, [l_username, l_actorSessionId, l_playerInputId, l_id],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

