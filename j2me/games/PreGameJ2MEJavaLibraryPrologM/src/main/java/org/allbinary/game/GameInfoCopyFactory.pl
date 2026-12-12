% Generated Code Do Not Modify

jclass('JcGameInfoCopyFactory', 'JObject', [], [], [], 'org.allbinary.game', class).

jmethod('JcGameInfoCopyFactory', s, jclinit, [],
    [nop]).

jmethod('JcGameInfoCopyFactory', s, jnew, [],
    [ret(alloc('JcGameInfoCopyFactory', jinit_JcGameInfoCopyFactory, [], false))]).

jmethod('JcGameInfoCopyFactory', i, jinit_JcGameInfoCopyFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcGameInfoCopyFactory', s, jm_getInstanceMaxLevel, [l_gameInfo, l_maxLevel],
    [nop,
        ret(new('JcGameInfo', [send(l_gameInfo, jm_getGameType, []), send(l_gameInfo, jm_getGameMode, []), send(l_gameInfo, jm_getPlayerType, []), l_maxLevel, send(l_gameInfo, jm_getCurrentLevel, [])]))]).

    
jmethod('JcGameInfoCopyFactory', s, jm_getInstance, [l_gameInfo],
    [nop,
        ret(new('JcGameInfo', [send(l_gameInfo, jm_getGameType, []), send(l_gameInfo, jm_getGameMode, []), send(l_gameInfo, jm_getPlayerType, []), send(l_gameInfo, jm_getHighestLevel, []), send(l_gameInfo, jm_getCurrentLevel, [])]))]).

