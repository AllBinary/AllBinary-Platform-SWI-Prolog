% Generated Code Do Not Modify

jclass('JcFrameLog', 'JObject', [], [f_frame = null, f_infoStringBuffer = null, f_actionsStringBuffer = null], ['frameBytes' = null, 'info' = null, 'actions' = null], 'org.allbinary.input.automation.log', class).

jmethod('JcFrameLog', s, jclinit, [],
    [nop,
        set(sf('JcFrameLog', 'frameBytes'), send(rt(newString, ["Frame: "]), jm_getBytes, [])),
        set(sf('JcFrameLog', 'info'), send(rt(newString, [jesc("Info: \\n")]), jm_getBytes, [])),
        set(sf('JcFrameLog', 'actions'), send(rt(newString, [jesc("Actions: \\n")]), jm_getBytes, []))]).

    
jmethod('JcFrameLog', s, jnew, [l_frame],
    [ret(alloc('JcFrameLog', jinit_JcFrameLog, [l_frame], false))]).

jmethod('JcFrameLog', i, jinit_JcFrameLog, [l_frame],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_infoStringBuffer), new('JcStringMaker', [])),
        set(fld(this, f_actionsStringBuffer), new('JcStringMaker', [])),
        set(fld(this, f_frame), l_frame)]).

    
jmethod('JcFrameLog', i, jm_addInfo, [l_infoString],
    [nop,
        do(send(fld(this, f_infoStringBuffer), jm_append, [l_infoString]))]).

    
jmethod('JcFrameLog', i, jm_addActions, [l_vectorOfStrings],
    [nop,
        local(l_size, send(l_vectorOfStrings, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            do(send(this, jm_addAction, [send(l_vectorOfStrings, jm_get, [l_index])]))])]).

    
jmethod('JcFrameLog', i, jm_addAction, [l_action],
    [nop,
        do(send(fld(this, f_actionsStringBuffer), jm_append, [l_action])),
        do(send(fld(this, f_actionsStringBuffer), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_NEW_LINE)]))]).

    
jmethod('JcFrameLog', i, jm_write, [],
    [nop,
        local(l_filePathStringBuffer, new('JcStringMaker', [])),
        do(send(l_filePathStringBuffer, jm_append, [sf('JcImageOutputData', 'SAVE_PATH')])),
        do(send(l_filePathStringBuffer, jm_append, [scall('JcLongUtil', jm_fillIn, [send(fld(this, f_frame), jm_toString, [])])])),
        do(send(l_filePathStringBuffer, jm_append, [".txt"])),
        local(l_filePath, send(l_filePathStringBuffer, jm_toString, [])),
        local(l_fileOutputStream, new('JcFileOutputStream', [new('JcFile', [l_filePath])])),
        do(send(l_fileOutputStream, jm_write, [sf('JcFrameLog', 'frameBytes')])),
        do(send(l_fileOutputStream, jm_write, [send(send(send(this, jm_getFrame, []), jm_toString, []), jm_getBytes, [])])),
        do(sendh(l_fileOutputStream, jm_write, [10], ['C'])),
        do(send(l_fileOutputStream, jm_write, [sf('JcFrameLog', 'info')])),
        do(send(l_fileOutputStream, jm_write, [send(send(fld(this, f_infoStringBuffer), jm_toString, []), jm_getBytes, [])])),
        do(sendh(l_fileOutputStream, jm_write, [10], ['C'])),
        do(send(l_fileOutputStream, jm_write, [sf('JcFrameLog', 'actions')])),
        do(send(l_fileOutputStream, jm_write, [send(send(fld(this, f_actionsStringBuffer), jm_toString, []), jm_getBytes, [])])),
        do(send(l_fileOutputStream, jm_close, []))]).

    
jmethod('JcFrameLog', i, jm_getFrame, [],
    [nop,
        ret(fld(this, f_frame))]).

