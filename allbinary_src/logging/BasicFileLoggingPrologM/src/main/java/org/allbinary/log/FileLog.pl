% Generated Code Do Not Modify

jclass('JcFileLog', 'JObject', [], [], ['stringUtil' = null, 'logLength' = 0, 'logPath' = null, 'extension' = null, 'fileName' = null, 'backupFileName' = null, 'ORG_ALLBINARY' = null, 'firstTime' = false, 'logFile' = null, 'logFileBak' = null, 'fileOut' = null, 'backupIndex' = 0], 'org.allbinary.log', class).

jmethod('JcFileLog', s, jclinit, [],
    [nop,
        set(sf('JcFileLog', 'stringUtil'), scall('JcStringUtil', jm_getInstance, [])),
        set(sf('JcFileLog', 'logLength'), 33000000),
        set(sf('JcFileLog', 'logPath'), jesc("g:\\\\log\\\\")),
        set(sf('JcFileLog', 'extension'), rt(newString, ["dat"])),
        set(sf('JcFileLog', 'fileName'), rt(newString, [cat(str("log."), str(sf('JcFileLog', 'extension')))])),
        set(sf('JcFileLog', 'backupFileName'), send(sf('JcFileLog', 'fileName'), jm_concat, [".bak"])),
        set(sf('JcFileLog', 'ORG_ALLBINARY'), "org.allbinary: "),
        set(sf('JcFileLog', 'firstTime'), true),
        set(sf('JcFileLog', 'logFile'), new('JcFile', [sf('JcFileLog', 'logPath'), sf('JcFileLog', 'fileName')]))]).

    
jmethod('JcFileLog', s, jnew, [],
    [ret(alloc('JcFileLog', jinit_JcFileLog, [], false))]).

jmethod('JcFileLog', i, jinit_JcFileLog, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcFileLog', s, jm_createLogFile, [],
    [nop,
        try([
            set(sf('JcFileLog', 'logFile'), new('JcFile', [sf('JcFileLog', 'logPath'), sf('JcFileLog', 'fileName')])),
            if(not(sf('JcFileLog', 'firstTime')), [
                set(sf('JcFileLog', 'fileOut'), new('JcBufferedWriter', [new('JcFileWriter', [sf('JcFileLog', 'logFile')])]))], [
                set(sf('JcFileLog', 'firstTime'), false),
                local(l_raFile, new('JcRandomAccessFile', [sf('JcFileLog', 'logFile'), "rw"])),
                do(send(l_raFile, jm_seek, [send(l_raFile, jm_length, [])])),
                set(sf('JcFileLog', 'fileOut'), new('JcBufferedWriter', [new('JcFileWriter', [send(l_raFile, jm_getFD, [])])]))]),
            local(l_canWrite, send(sf('JcFileLog', 'logFile'), jm_canWrite, [])),
            ret(l_canWrite)], [c(['JcException'], l_e, [
            do(rt(println, [str(cat(str("Error Creating Log: "), str(l_e)))])),
            ret(false)])], none)]).

    
jmethod('JcFileLog', s, jm_createLogFileBackup, [],
    [nop,
        try([
            local(l_stringMaker, new('JcStringMaker', [])),
            set(sf('JcFileLog', 'logFileBak'), new('JcFile', [sf('JcFileLog', 'logPath'), send(send(send(send(l_stringMaker, jm_append, [sf('JcFileLog', 'backupFileName')]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_PERIOD)]), jm_appendint, [sf('JcFileLog', 'backupIndex')]), jm_toString, [])])),
            while(send(sf('JcFileLog', 'logFileBak'), jm_isFile, []), [
                do(pre(sf('JcFileLog', 'backupIndex'), i, 1)),
                do(send(l_stringMaker, jm_delete, [0, send(l_stringMaker, jm_length, [])])),
                set(sf('JcFileLog', 'logFileBak'), new('JcFile', [sf('JcFileLog', 'logPath'), send(send(send(send(l_stringMaker, jm_append, [sf('JcFileLog', 'backupFileName')]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_PERIOD)]), jm_appendint, [sf('JcFileLog', 'backupIndex')]), jm_toString, [])]))]),
            local(l_line, ""),
            local(l_tmpOut, new('JcBufferedWriter', [new('JcFileWriter', [sf('JcFileLog', 'logFileBak')])])),
            local(l_tmpIn, new('JcBufferedReader', [new('JcFileReader', [sf('JcFileLog', 'logFile')])])),
            while(send(l_tmpIn, jm_ready, []), [
                set(l_line, send(l_tmpIn, jm_readLine, [])),
                do(send(l_tmpOut, jm_write, [l_line, 0, send(l_line, jm_length, [])])),
                do(send(l_tmpOut, jm_newLine, []))]),
            do(send(l_tmpOut, jm_flush, [])),
            do(send(l_tmpOut, jm_close, [])),
            do(send(l_tmpIn, jm_close, [])),
            do(send(sf('JcFileLog', 'logFile'), jm_delete, [])),
            ret(true)], [c(['JcException'], l_e, [
            do(rt(println, [str(cat(str("Error Creating Backup: "), str(l_e)))])),
            ret(false)])], none)]).

    
jmethod('JcFileLog', s, jm_put, [l_specialMessage, l_anyType, l_functionName],
    [ret(overload(static('JcFileLog'), [jm_put__1, jm_put__2], [['T', '?', 'T'], ['T', 'T', 'T']], [l_specialMessage, l_anyType, l_functionName]))]).

jmethod('JcFileLog', s, jm_put__1, [l_specialMessage, l_anyType, l_functionName],
    [nop,
        ret(scall('JcFileLog', jm_put, [l_specialMessage, l_anyType, l_functionName, null]))]).

    
jmethod('JcFileLog', s, jm_put, [l_specialMessage, l_anyType, l_functionName, l_exception],
    [ret(overload(static('JcFileLog'), [jm_put__1, jm_put__2], [['T', '?', 'T', 'L:JcThrowable'], ['T', 'T', 'T', 'L:JcException']], [l_specialMessage, l_anyType, l_functionName, l_exception]))]).

jmethod('JcFileLog', s, jm_put__1, [l_specialMessage, l_anyType, l_functionName, l_exception],
    [nop,
        try([
            if(eq(sf('JcFileLog', 'firstTime'), true), [
                do(scall('JcFileLog', jm_createLogFileBackup, [])),
                if(eq(scall('JcFileLog', jm_createLogFile, []), false), [
                    ret(rt(newString, ["Log File Creation Error"]))], [])], []),
            local(l_length, conv(l, send(sf('JcFileLog', 'logFile'), jm_length, []))),
            if(cmp(gt, l_length, sf('JcFileLog', 'logLength')), [
                if(or(not(scall('JcFileLog', jm_createLogFileBackup, [])), eq(scall('JcFileLog', jm_createLogFile, []), false)), [
                    ret(rt(newString, ["Couldn't Create a Backup file"]))], [])], []),
            local(l_className, rt(newString, [fld(sf('JcFileLog', 'stringUtil'), f_NULL_STRING)])),
            if(eq(l_functionName, null), [
                set(l_functionName, rt(newString, [fld(sf('JcFileLog', 'stringUtil'), f_NULL_STRING)]))], []),
            if(eq(l_specialMessage, null), [
                set(l_specialMessage, rt(newString, [fld(sf('JcFileLog', 'stringUtil'), f_NULL_STRING)]))], []),
            if(ne(send(send(l_anyType, jm_getClass, []), jm_getName, []), null), [
                set(l_className, rt(newString, [send(send(l_anyType, jm_getClass, []), jm_getName, [])]))], []),
            local(l_message, send(scall('JcLogFormatUtil', jm_getInstance, []), jm_get, [l_className, l_functionName, l_specialMessage, l_exception])),
            do(send(sf('JcFileLog', 'fileOut'), jm_write, [l_message, 0, send(l_message, jm_length, [])])),
            do(send(sf('JcFileLog', 'fileOut'), jm_newLine, [])),
            do(send(sf('JcFileLog', 'fileOut'), jm_flush, [])),
            ret(rt(newString, [cat(str(sf('JcFileLog', 'ORG_ALLBINARY')), str(l_message))]))], [c(['JcException'], l_e, [
            ret(rt(newString, [cat(str("Error: "), str(l_e))]))])], none)]).

    
jmethod('JcFileLog', s, jm_put__2, [l_specialMessage, l_className, l_functionName],
    [nop,
        ret(scall('JcFileLog', jm_put, [l_specialMessage, l_className, l_functionName, null]))]).

    
jmethod('JcFileLog', s, jm_put__2, [l_specialMessage, l_className, l_functionName, l_exception],
    [nop,
        try([
            if(eq(sf('JcFileLog', 'firstTime'), true), [
                do(scall('JcFileLog', jm_createLogFileBackup, [])),
                if(eq(scall('JcFileLog', jm_createLogFile, []), false), [
                    ret(rt(newString, ["Log File Creation Error"]))], [])], []),
            local(l_length, conv(l, send(sf('JcFileLog', 'logFile'), jm_length, []))),
            if(cmp(gt, l_length, sf('JcFileLog', 'logLength')), [
                if(or(not(scall('JcFileLog', jm_createLogFileBackup, [])), eq(scall('JcFileLog', jm_createLogFile, []), false)), [
                    ret(rt(newString, ["Couldn't Create a Backup file"]))], [])], []),
            if(eq(l_functionName, null), [
                set(l_functionName, rt(newString, [fld(sf('JcFileLog', 'stringUtil'), f_NULL_STRING)]))], []),
            if(eq(l_specialMessage, null), [
                set(l_specialMessage, rt(newString, [fld(sf('JcFileLog', 'stringUtil'), f_NULL_STRING)]))], []),
            local(l_message, send(scall('JcLogFormatUtil', jm_getInstance, []), jm_get, [l_className, l_functionName, l_specialMessage, l_exception])),
            do(send(sf('JcFileLog', 'fileOut'), jm_write, [l_message, 0, send(l_message, jm_length, [])])),
            do(send(sf('JcFileLog', 'fileOut'), jm_newLine, [])),
            do(send(sf('JcFileLog', 'fileOut'), jm_flush, [])),
            ret(rt(newString, [cat(str(sf('JcFileLog', 'ORG_ALLBINARY')), str(l_message))]))], [c(['JcException'], l_e, [
            ret(rt(newString, [cat(str("Error: "), str(l_e))]))])], none)]).

    
jmethod('JcFileLog', s, jm_getFilePath, [],
    [nop,
        ret(cat(str(sf('JcFileLog', 'logPath')), str(sf('JcFileLog', 'fileName'))))]).

