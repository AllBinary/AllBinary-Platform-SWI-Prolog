% Generated Code Do Not Modify

jclass('JcHighScore', 'JObject', [], [f_id = 0, f_name = null, f_gameInfo = null, f_score = 0, f_scoreString = null], [], 'org.allbinary.game.score', class).

jmethod('JcHighScore', s, jclinit, [],
    [nop]).

    
jmethod('JcHighScore', s, jnew, [l_id, l_name, l_gameInfo, l_score],
    [ret(alloc('JcHighScore', jinit_JcHighScore, [l_id, l_name, l_gameInfo, l_score], false))]).

jmethod('JcHighScore', i, jinit_JcHighScore, [l_id, l_name, l_gameInfo, l_score],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_id), l_id),
        set(fld(this, f_name), l_name),
        set(fld(this, f_gameInfo), l_gameInfo),
        set(fld(this, f_score), l_score),
        set(fld(this, f_scoreString), str(fld(this, f_score)))]).

    
jmethod('JcHighScore', i, jm_getId, [],
    [nop,
        ret(fld(this, f_id))]).

    
jmethod('JcHighScore', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcHighScore', i, jm_getScore, [],
    [nop,
        ret(fld(this, f_score))]).

    
jmethod('JcHighScore', i, jm_getAsBytes, [],
    [nop,
        local(l_byteArrayOutputStream, new('JcByteArrayOutputStream', [])),
        local(l_outputStream, new('JcDataOutputStream', [l_byteArrayOutputStream])),
        do(send(l_outputStream, jm_writeUTF, [send(this, jm_getName, [])])),
        do(send(l_outputStream, jm_writeLong, [send(this, jm_getScore, [])])),
        ret(send(l_byteArrayOutputStream, jm_toByteArray, []))]).

    
jmethod('JcHighScore', i, jm_getGameInfo, [],
    [nop,
        ret(fld(this, f_gameInfo))]).

    
jmethod('JcHighScore', i, jm_getScoreString, [],
    [nop,
        ret(fld(this, f_scoreString))]).

    
jmethod('JcHighScore', i, jm_setName, [l_name],
    [nop,
        set(fld(this, f_name), l_name)]).

    
jmethod('JcHighScore', i, jm_toString, [],
    [nop,
        local(l_commonSeps, scall('JcCommonSeps', jm_getInstance, [])),
        ret(send(send(send(send(send(send(new('JcStringMaker', []), jm_append, [fld(this, f_name)]), jm_append, [fld(l_commonSeps, f_COLON)]), jm_appendlong, [fld(this, f_score)]), jm_append, [fld(l_commonSeps, f_FORWARD_SLASH)]), jm_append, [fld(this, f_scoreString)]), jm_toString, []))]).

