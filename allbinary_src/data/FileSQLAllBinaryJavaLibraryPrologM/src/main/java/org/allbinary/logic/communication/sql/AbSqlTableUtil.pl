% Generated Code Do Not Modify

jclass('JcAbSqlTableUtil', 'JObject', [], [f_logUtil = null, f_EXTENSION = null, f_END = null, f_SAVING_BACKUP_PATH = null, f_FILE_LABEL = null, f_METHOD_RESTORE_TABLE = null, f_METHOD_BACKUP_TABLE = null, f_METHOD_BACKUP_FILE = null, f_METHOD_GET_OUTPUT_STREAM = null, f_TABLE_CREATION_SUCCESS = null, f_DROPPED_SUCCESS = null, f_SAVING = null, f_APPENDING = null, f_TABLE_LABEL = null, f_BACKUP_SUCCESS = null, f_ERROR_CREATING = null, f_TOTAL_LABEL = null, f_SECTION_LABEL = null, f_DASH = null, f_PORTION_RESTORED = null, f_specialCharArray = null, f_NEW_LINE = null, f_stringUtil = null, f_commonStrings = null, f_commonSeps = null, f_sqlStrings = null], ['instance' = null], 'org.allbinary.logic.communication.sql', class).

jmethod('JcAbSqlTableUtil', s, jclinit, [],
    [nop,
        set(sf('JcAbSqlTableUtil', 'instance'), new('JcAbSqlTableUtil', []))]).

jmethod('JcAbSqlTableUtil', s, jnew, [],
    [ret(alloc('JcAbSqlTableUtil', jinit_JcAbSqlTableUtil, [], false))]).

jmethod('JcAbSqlTableUtil', i, jinit_JcAbSqlTableUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_EXTENSION), ".adb"),
        set(fld(this, f_END), jesc("')\\n")),
        set(fld(this, f_SAVING_BACKUP_PATH), "Saving Backup: Path: "),
        set(fld(this, f_FILE_LABEL), " File: "),
        set(fld(this, f_METHOD_RESTORE_TABLE), "restoreTable()"),
        set(fld(this, f_METHOD_BACKUP_TABLE), "backupTable()"),
        set(fld(this, f_METHOD_BACKUP_FILE), "backupFile()"),
        set(fld(this, f_METHOD_GET_OUTPUT_STREAM), "getOutputStream()"),
        set(fld(this, f_TABLE_CREATION_SUCCESS), "Table Creation Successful: "),
        set(fld(this, f_DROPPED_SUCCESS), " Dropped Successfully"),
        set(fld(this, f_SAVING), "Saving: "),
        set(fld(this, f_APPENDING), "Appending: "),
        set(fld(this, f_TABLE_LABEL), "Table: "),
        set(fld(this, f_BACKUP_SUCCESS), " Backup Success"),
        set(fld(this, f_ERROR_CREATING), "Error Creating: "),
        set(fld(this, f_TOTAL_LABEL), " Total: "),
        set(fld(this, f_SECTION_LABEL), " Section: "),
        set(fld(this, f_DASH), " - "),
        set(fld(this, f_PORTION_RESTORED), " Portion Restored"),
        set(fld(this, f_specialCharArray), arr([10, 12, 13])),
        set(fld(this, f_NEW_LINE), jesc("\\\\n")),
        set(fld(this, f_stringUtil), scall('JcStringUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_commonSeps), scall('JcCommonSeps', jm_getInstance, [])),
        set(fld(this, f_sqlStrings), scall('JcSqlStrings', jm_getInstance, []))]).

    
jmethod('JcAbSqlTableUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAbSqlTableUtil', 'instance'))]).

    
jmethod('JcAbSqlTableUtil', i, jm_getOutputStream, [l_backupPath, l_tableName],
    [nop,
        try([
            local(l_fileName, cat(str(l_tableName), str(fld(this, f_EXTENSION)))),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str(fld(this, f_SAVING)), str(l_tableName)), this, fld(this, f_METHOD_GET_OUTPUT_STREAM)]))], []),
            local(l_backupFilePath, new('JcAbPath', [l_backupPath, l_fileName])),
            local(l_backupFile, scall('JcAbFile', jm_createAbFile, [l_backupFilePath])),
            if(send(l_backupFile, jm_exists, []), [
                do(send(this, jm_backupFile, [l_backupFilePath, l_backupPath, l_tableName])),
                do(send(l_backupFile, jm_delete, []))], []),
            do(send(l_backupFile, jm_createNewFile, [])),
            local(l_outputStream, new('JcAbFileOutputStream', [l_backupFile])),
            ret(l_outputStream)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Create File", this, fld(this, f_METHOD_GET_OUTPUT_STREAM), l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcAbSqlTableUtil', i, jm_backupFile, [l_path, l_backupPath, l_tableName],
    [nop,
        try([
            local(l_calendar, scall('JcCalendar', jm_getInstance, [])),
            local(l_timeLong, send(l_calendar, jm_getTimeInMillis, [])),
            local(l_time, send(l_timeLong, jm_toString, [])),
            local(l_stringBuffer, new('JcStringMaker', [])),
            local(l_fileName, cat(str(l_tableName), str(fld(this, f_EXTENSION)))),
            do(send(l_stringBuffer, jm_append, [l_backupPath])),
            do(send(l_stringBuffer, jm_append, [fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR)])),
            do(send(l_stringBuffer, jm_append, [l_time])),
            local(l_backupAbPath, new('JcAbPath', [send(l_stringBuffer, jm_toString, [])])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
                do(send(l_stringBuffer, jm_append, [fld(this, f_SAVING_BACKUP_PATH)])),
                do(send(l_stringBuffer, jm_append, [send(l_backupAbPath, jm_toFileSystemString, [])])),
                do(send(l_stringBuffer, jm_append, [fld(this, f_FILE_LABEL)])),
                do(send(l_stringBuffer, jm_append, [l_fileName])),
                do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(this, f_METHOD_BACKUP_FILE)]))], []),
            do(scall('JcDirectory', jm_create, [l_backupAbPath])),
            local(l_backupFileBak, scall('JcAbFile', jm_createAbFile, [send(l_backupAbPath, jm_toFileSystemString, [])])),
            do(send(l_backupFileBak, jm_createNewFile, [])),
            do(send(scall('JcFileUtil', jm_getInstance, []), jm_copy, [l_path, l_backupAbPath])),
            ret(true)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(this, f_METHOD_BACKUP_FILE), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcAbSqlTableUtil', i, jm_convertNewLines, [l_value],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_index, 0),
        local(l_lastIndex, 0),
        while(cmp(lt, l_index, send(l_value, jm_length, [])), [
            set(l_index, sendh(l_value, jm_indexOf, [idx(fld(this, f_specialCharArray), 0), l_lastIndex], ['C', '_'])),
            if(ne(l_index, neg(i, 1)), [
                local(l_nextLine, send(l_value, jm_substring, [l_lastIndex, bin(i, sub, l_index, 1)])),
                do(send(l_stringBuffer, jm_append, [l_nextLine])),
                do(send(l_stringBuffer, jm_append, [fld(this, f_NEW_LINE)])),
                set(l_lastIndex, bin(i, add, l_index, 1))], [
                break])]),
        if(cmp(lt, l_lastIndex, send(l_value, jm_length, [])), [
            do(send(l_stringBuffer, jm_append, [send(l_value, jm_substring, [l_lastIndex, send(l_value, jm_length, [])])]))], []),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcAbSqlTableUtil', i, jm_backupTable, [l_abSqlTable],
    [nop,
        local(l_tableName, send(l_abSqlTable, jm_getTableName, [])),
        try([
            local(l_count, 0),
            local(l_sqlStatement, cat(str(fld(fld(this, f_sqlStrings), f_SELECT_ALL_FROM)), str(l_tableName))),
            local(l_path, cat(str(scall('JcURLGLOBALS', jm_getMainPath, [])), str(fld(scall('JcPATH_GLOBALS', jm_getInstance, []), f_BACKUP_PATH)))),
            if(not(scall('JcDirectory', jm_create, [new('JcAbPath', [l_path])])), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                    do(send(fld(this, f_logUtil), jm_putF, [cat(str(fld(this, f_ERROR_CREATING)), str(l_path)), this, fld(this, f_METHOD_BACKUP_TABLE)]))], [])], []),
            local(l_rset, send(l_abSqlTable, jm_executeSQLStatement, [l_sqlStatement])),
            local(l_rsmd, send(l_rset, jm_getMetaData, [])),
            local(l_colNum, send(l_rsmd, jm_getColumnCount, [])),
            local(l_QUERY_START, send(send(send(send(new('JcStringBuilder', []), jm_append, [fld(fld(this, f_sqlStrings), f_INSERT_INTO)]), jm_append, [l_tableName]), jm_append, [fld(fld(this, f_sqlStrings), f_VALUES)]), jm_toString, [])),
            local(l_stringBuffer, new('JcStringMaker', [])),
            local(l_outputStream, send(this, jm_getOutputStream, [l_path, l_tableName])),
            while(send(l_rset, jm_next, []), [
                do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
                do(send(l_stringBuffer, jm_append, [l_QUERY_START])),
                for([local(l_i, 1)], cmp(lt, l_i, l_colNum), [do(pre(l_i, i, 1))], [
                    local(l_value, send(l_rset, jm_getString, [l_i])),
                    do(send(l_stringBuffer, jm_append, [send(this, jm_convertNewLines, [l_value])])),
                    do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_SINGLE_QUOTE_COMMA_SEP)]))]),
                do(send(l_stringBuffer, jm_append, [send(l_rset, jm_getString, [l_colNum])])),
                do(send(l_stringBuffer, jm_append, [fld(this, f_END)])),
                local(l_sqlStatementLine, send(l_stringBuffer, jm_toString, [])),
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                    do(send(fld(this, f_logUtil), jm_putF, [cat(str(fld(this, f_APPENDING)), str(l_sqlStatementLine)), this, fld(this, f_METHOD_BACKUP_TABLE)]))], []),
                do(send(l_outputStream, jm_write, [send(l_sqlStatementLine, jm_getBytes, [])]))]),
            do(send(scall('JcStreamUtil', jm_getInstance, []), jm_close, [l_outputStream])),
            ret(cat(str(cat(str(fld(this, f_TABLE_LABEL)), str(l_tableName))), str(fld(this, f_BACKUP_SUCCESS))))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [jesc("Backup Table Failed\\nSQL Statement"), this, fld(this, f_METHOD_BACKUP_TABLE), l_e]))], []),
            ret(cat(str(cat(str(fld(this, f_TABLE_LABEL)), str(l_tableName))), str(" Backup Failed")))])], none)]).

    
jmethod('JcAbSqlTableUtil', i, jm_restoreTable, [l_abSqlTable, l_portion],
    [nop,
        local(l_tableName, send(l_abSqlTable, jm_getTableName, [])),
        try([
            local(l_path, cat(str(scall('JcURLGLOBALS', jm_getMainPath, [])), str(fld(scall('JcPATH_GLOBALS', jm_getInstance, []), f_BACKUP_PATH)))),
            local(l_current, send(send(l_portion, jm_getCurrent, []), jm_intValue, [])),
            if(eq(l_current, 0), [
                if(scall('JcDirectory', jm_create, [new('JcAbPath', [l_path])]), [
                    if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                        do(send(fld(this, f_logUtil), jm_putF, [cat(str(fld(this, f_ERROR_CREATING)), str(l_path)), this, fld(this, f_METHOD_RESTORE_TABLE)]))], [])], [])], []),
            local(l_backupFile, scall('JcAbFile', jm_createAbFile, [l_path, cat(str(l_tableName), str(fld(this, f_EXTENSION)))])),
            local(l_bufferedLineReader, new('JcBufferedLineReader', [l_backupFile])),
            local(l_size, send(l_bufferedLineReader, jm_getSize, [])),
            local(l_section, bin(l, add, bin(l, div, l_size, conv(l, send(send(l_portion, jm_getTotal, []), jm_intValue, []))), 1)),
            local(l_start, bin(l, mul, l_section, conv(l, l_current))),
            local(l_end, bin(l, add, l_start, l_section)),
            if(cmp(gt, l_end, l_size), [
                set(l_end, l_size)], []),
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [fld(this, f_TOTAL_LABEL)])),
            do(send(l_stringBuffer, jm_append, [l_size])),
            do(send(l_stringBuffer, jm_append, [fld(this, f_SECTION_LABEL)])),
            do(send(l_stringBuffer, jm_append, [l_start])),
            do(send(l_stringBuffer, jm_append, [fld(this, f_DASH)])),
            do(send(l_stringBuffer, jm_append, [l_end])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(this, f_METHOD_RESTORE_TABLE)]))], []),
            do(send(l_bufferedLineReader, jm_readUpToLines, [l_start])),
            local(l_line, fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
            while(and(cmp(lt, conv(l, send(l_bufferedLineReader, jm_getCurrent, [])), l_end), send(l_bufferedLineReader, jm_ready, [])), [
                set(l_line, send(l_bufferedLineReader, jm_readLine, [])),
                if(cmp(gt, send(l_line, jm_length, []), 1), [
                    do(send(l_abSqlTable, jm_executeSQLStatement, [l_line]))], [])]),
            do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonSeps), f_SPACE)])),
            do(send(l_stringBuffer, jm_append, [fld(this, f_TABLE_LABEL)])),
            do(send(l_stringBuffer, jm_append, [l_tableName])),
            do(send(l_stringBuffer, jm_append, [fld(this, f_PORTION_RESTORED)])),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [jesc("Restore Table Failed\\nSQL Statement"), this, fld(this, f_METHOD_RESTORE_TABLE), l_e]))], []),
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [fld(this, f_TABLE_LABEL)])),
            do(send(l_stringBuffer, jm_append, [l_tableName])),
            do(send(l_stringBuffer, jm_append, [" Restoration Failed"])),
            ret(send(l_stringBuffer, jm_toString, []))])], none)]).

