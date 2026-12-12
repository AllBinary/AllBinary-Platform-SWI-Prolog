% Generated Code Do Not Modify

jclass('JcAbFilePath', 'JcAbPath', [], [], [], 'org.allbinary.logic.io.path', class).

jmethod('JcAbFilePath', s, jclinit, [],
    [nop,
        do(scall('JcAbPath', jclinit, []))]).

    
jmethod('JcAbFilePath', s, jnew, [l_aPath],
    [ret(alloc('JcAbFilePath', jinit_JcAbFilePath, [l_aPath], false))]).

jmethod('JcAbFilePath', i, jinit_JcAbFilePath, [l_aPath],
    [nop,
        do(nv(this, 'JcAbPath', jinit_JcAbPath, [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
        local(l_pathData, scall('JcAbPathData', jm_getInstance, [])),
        local(l_abPathUtil, scall('JcPathUtil', jm_getInstance, [])),
        set(fld(this, f_schema), send(this, jm_getSchema, [l_aPath])),
        do(send(this, jm_setName, [send(l_pathData, jm_getNameFromPath, [l_aPath])])),
        do(send(this, jm_setPath, [send(l_abPathUtil, jm_adjust, [send(this, jm_getPathFromPath, [send(send(l_abPathUtil, jm_removeNameFromPath, [l_aPath]), jm_toString, [])])])]))]).

