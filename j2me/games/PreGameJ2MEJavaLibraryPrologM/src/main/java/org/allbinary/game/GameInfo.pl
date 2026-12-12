% Generated Code Do Not Modify

jclass('JcGameInfo', 'JObject', [], [f_logUtil = null, f_gameInfoData = null, f_gameType = null, f_gameMode = null, f_playerType = null, f_highestLevel = 0, f_currentLevel = 0, f_NEW_LEVEL = null, f_SET_CURRENT_LEVEL = null, f_NEXT_GAME_LEVEL = null], ['NONE' = null, 'LEVEL_NAME' = null], 'org.allbinary.game', class).

jmethod('JcGameInfo', s, jclinit, [],
    [nop,
        set(sf('JcGameInfo', 'NONE'), new('JcGameInfo', [fld(scall('JcGameTypeFactory', jm_getInstance, []), f_NONE), sf('JcGameMode', 'NONE'), fld(scall('JcPlayerTypesFactory', jm_getInstance, []), f_PLAYER_TYPE_ONE), neg(i, 1), neg(i, 1)])),
        set(sf('JcGameInfo', 'LEVEL_NAME'), "LEVEL")]).

    
jmethod('JcGameInfo', s, jnew, [l_gameType, l_gameMode, l_playerType, l_highestLevel, l_currentLevel],
    [ret(alloc('JcGameInfo', jinit_JcGameInfo, [l_gameType, l_gameMode, l_playerType, l_highestLevel, l_currentLevel], false))]).

jmethod('JcGameInfo', i, jinit_JcGameInfo, [l_gameType, l_gameMode, l_playerType, l_highestLevel, l_currentLevel],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_gameInfoData), scall('JcGameInfoData', jm_getInstance, [])),
        set(fld(this, f_NEW_LEVEL), "New Level: "),
        set(fld(this, f_SET_CURRENT_LEVEL), "setCurrentLevel"),
        set(fld(this, f_NEXT_GAME_LEVEL), "nextGameLevel"),
        set(fld(this, f_gameType), l_gameType),
        set(fld(this, f_gameMode), l_gameMode),
        do(send(this, jm_setHighestLevel, [l_highestLevel])),
        set(fld(this, f_currentLevel), l_currentLevel),
        set(fld(this, f_playerType), l_playerType)]).

    
jmethod('JcGameInfo', i, jm_getGameType, [],
    [nop,
        ret(fld(this, f_gameType))]).

    
jmethod('JcGameInfo', i, jm_getGameMode, [],
    [nop,
        ret(fld(this, f_gameMode))]).

    
jmethod('JcGameInfo', i, jm_getPlayerType, [],
    [nop,
        ret(fld(this, f_playerType))]).

    
jmethod('JcGameInfo', i, jm_getHighestLevel, [],
    [nop,
        ret(fld(this, f_highestLevel))]).

    
jmethod('JcGameInfo', i, jm_setHighestLevel, [l_highestLevel],
    [nop,
        set(fld(this, f_highestLevel), l_highestLevel)]).

    
jmethod('JcGameInfo', i, jm_getCurrentLevel, [],
    [nop,
        ret(fld(this, f_currentLevel))]).

    
jmethod('JcGameInfo', i, jm_setCurrentLevel, [l_currentLevel],
    [nop,
        set(fld(this, f_currentLevel), l_currentLevel),
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(this, f_NEW_LEVEL)]), jm_appendint, [send(this, jm_getCurrentLevel, [])]), jm_toString, []), this, fld(this, f_SET_CURRENT_LEVEL)]))]).

    
jmethod('JcGameInfo', i, jm_nextGameLevel, [],
    [nop,
        if(cmp(lt, send(this, jm_getCurrentLevel, []), send(this, jm_getHighestLevel, [])), [
            do(pre(fld(this, f_currentLevel), i, 1))], []),
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(send(new('JcStringMaker', []), jm_append, [fld(scall('JcCommonLabels', jm_getInstance, []), f_NEXT)]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)]), jm_append, [fld(this, f_NEW_LEVEL)]), jm_appendint, [send(this, jm_getCurrentLevel, [])]), jm_toString, []), this, fld(this, f_NEXT_GAME_LEVEL)]))]).

    
jmethod('JcGameInfo', i, jm_previousGameLevel, [],
    [nop,
        if(cmp(gt, send(this, jm_getCurrentLevel, []), 1), [
            do(pre(fld(this, f_currentLevel), i, -1))], [])]).

    
jmethod('JcGameInfo', i, jm_isLastLevel, [],
    [nop,
        if(cmp(ge, send(this, jm_getCurrentLevel, []), send(this, jm_getHighestLevel, [])), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcGameInfo', i, jm_toHashtable, [],
    [nop,
        local(l_hashtable, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashtable, [])),
        do(send(l_hashtable, jm_put, [fld(fld(this, f_gameInfoData), f_GAME_TYPE), send(send(this, jm_getGameType, []), jm_toString, [])])),
        do(send(l_hashtable, jm_put, [fld(fld(this, f_gameInfoData), f_GAME_MODE), send(fld(this, f_gameMode), jm_toString, [])])),
        do(send(l_hashtable, jm_put, [fld(fld(this, f_gameInfoData), f_PLAYER_TYPE), send(fld(this, f_playerType), jm_toString, [])])),
        do(send(l_hashtable, jm_put, [fld(fld(this, f_gameInfoData), f_HIGHEST_LEVEL), str(send(this, jm_getHighestLevel, []))])),
        do(send(l_hashtable, jm_put, [fld(fld(this, f_gameInfoData), f_CURRENT_LEVEL), str(fld(this, f_currentLevel))])),
        ret(l_hashtable)]).

    
jmethod('JcGameInfo', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_commonSeps, scall('JcCommonSeps', jm_getInstance, [])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_gameInfoData), f_GAME_TYPE)])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_EQUALS)])),
        do(send(l_stringBuffer, jm_append, [send(send(this, jm_getGameType, []), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_COMMA_SEP)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_gameInfoData), f_GAME_MODE)])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_EQUALS)])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_gameMode), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_COMMA_SEP)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_gameInfoData), f_PLAYER_TYPE)])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_EQUALS)])),
        do(send(l_stringBuffer, jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [fld(this, f_playerType)])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_COMMA_SEP)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_gameInfoData), f_HIGHEST_LEVEL)])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_EQUALS)])),
        do(send(l_stringBuffer, jm_appendint, [send(this, jm_getHighestLevel, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_COMMA_SEP)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_gameInfoData), f_CURRENT_LEVEL)])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_EQUALS)])),
        do(send(l_stringBuffer, jm_appendint, [fld(this, f_currentLevel)])),
        ret(send(l_stringBuffer, jm_toString, []))]).

