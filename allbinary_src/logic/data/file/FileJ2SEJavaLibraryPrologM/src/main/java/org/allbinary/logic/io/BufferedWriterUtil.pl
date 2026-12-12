% Generated Code Do Not Modify

jclass('JcBufferedWriterUtil', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_commonLabels = null, f_REMOVING_OLD = null], ['instance' = null], 'org.allbinary.logic.io', class).

jmethod('JcBufferedWriterUtil', s, jclinit, [],
    [nop,
        set(sf('JcBufferedWriterUtil', 'instance'), new('JcBufferedWriterUtil', []))]).

jmethod('JcBufferedWriterUtil', s, jnew, [],
    [ret(alloc('JcBufferedWriterUtil', jinit_JcBufferedWriterUtil, [], false))]).

jmethod('JcBufferedWriterUtil', i, jinit_JcBufferedWriterUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_commonLabels), scall('JcCommonLabels', jm_getInstance, [])),
        set(fld(this, f_REMOVING_OLD), "Remove old for overwriting: ")]).

    
jmethod('JcBufferedWriterUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcBufferedWriterUtil', 'instance'))]).

    
jmethod('JcBufferedWriterUtil', i, jm_overwrite, [l_path, l_data],
    [ret(overload(this, [jm_overwrite__1, jm_overwrite__2], [['T', 'T'], ['L:JcAbFile', 'T']], [l_path, l_data]))]).

jmethod('JcBufferedWriterUtil', i, jm_overwrite__1, [l_path, l_data],
    [nop,
        local(l_abFile, scall('JcAbFile', jm_createAbFile, [l_path])),
        if(send(l_abFile, jm_exists, []), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str(fld(this, f_REMOVING_OLD)), str(l_path)), this, fld(fld(this, f_commonStrings), f_CREATE)])),
            do(send(l_abFile, jm_delete, []))], [
            local(l_name, send(scall('JcAbPathData', jm_getInstance, []), jm_removeNameFromPath, [l_path])),
            local(l_abFileDirectory, scall('JcAbFile', jm_createAbFile, [l_name])),
            if(send(l_abFileDirectory, jm_exists, []), [], [
                local(l_stringBuilder, new('JcStringMaker', [])),
                do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(l_stringBuilder, jm_append, [fld(fld(this, f_commonStrings), f_CREATE)]), jm_append, [fld(fld(this, f_commonLabels), f_COLON_SEP)]), jm_append, [l_name]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_CREATE)])),
                local(l_result, send(l_abFileDirectory, jm_mkdirs, [])),
                do(send(l_stringBuilder, jm_delete, [0, send(l_stringBuilder, jm_length, [])])),
                do(send(fld(this, f_logUtil), jm_putF, [send(send(send(l_stringBuilder, jm_append, [fld(fld(this, f_commonLabels), f_RESULT_)]), jm_appendboolean, [l_result]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_CREATE)]))])]),
        do(send(this, jm_write, [l_abFile, l_data]))]).

    
jmethod('JcBufferedWriterUtil', i, jm_overwrite__2, [l_abFile, l_data],
    [nop,
        if(send(l_abFile, jm_exists, []), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str(fld(this, f_REMOVING_OLD)), str(send(l_abFile, jm_getPath, []))), this, fld(fld(this, f_commonStrings), f_CREATE)])),
            do(send(l_abFile, jm_delete, []))], [
            local(l_name, send(scall('JcAbPathData', jm_getInstance, []), jm_removeNameFromPath, [send(l_abFile, jm_getAbsolutePath, [])])),
            local(l_abFileDirectory, scall('JcAbFile', jm_createAbFile, [l_name])),
            if(send(l_abFileDirectory, jm_exists, []), [], [
                local(l_stringBuilder, new('JcStringMaker', [])),
                do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(l_stringBuilder, jm_append, [fld(fld(this, f_commonStrings), f_CREATE)]), jm_append, [fld(fld(this, f_commonLabels), f_COLON_SEP)]), jm_append, [l_name]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_CREATE)])),
                local(l_result, send(l_abFileDirectory, jm_mkdirs, [])),
                do(send(l_stringBuilder, jm_delete, [0, send(l_stringBuilder, jm_length, [])])),
                do(send(fld(this, f_logUtil), jm_putF, [send(send(send(l_stringBuilder, jm_append, [fld(fld(this, f_commonLabels), f_RESULT_)]), jm_appendboolean, [l_result]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_CREATE)]))])]),
        do(send(this, jm_write, [l_abFile, l_data]))]).

    
jmethod('JcBufferedWriterUtil', i, jm_write, [l_abFile, l_data],
    [nop,
        local(l_fileOut, new('JcBufferedWriter', [new('JcFileWriter', [scall('JcAbFileNativeUtil', jm_get, [l_abFile])])])),
        do(send(l_fileOut, jm_write, [l_data, 0, send(l_data, jm_length, [])])),
        do(send(l_fileOut, jm_newLine, [])),
        do(send(l_fileOut, jm_flush, []))]).

