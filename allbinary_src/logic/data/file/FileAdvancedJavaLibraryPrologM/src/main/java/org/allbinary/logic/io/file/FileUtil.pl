% Generated Code Do Not Modify

jclass('JcFileUtil', 'JObject', [], [f_logUtil = null, f_directory = null, f_logConfigTypeFactory = null, f_commonStrings = null, f_streamUtil = null, f_WRITE_LABEL = null, f_DATA_LABEL = null, f_WRITE_METHOD = null], ['instance' = null], 'org.allbinary.logic.io.file', class).

jmethod('JcFileUtil', s, jclinit, [],
    [nop,
        set(sf('JcFileUtil', 'instance'), new('JcFileUtil', []))]).

    
jmethod('JcFileUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcFileUtil', 'instance'))]).

    
jmethod('JcFileUtil', s, jnew, [],
    [ret(alloc('JcFileUtil', jinit_JcFileUtil, [], false))]).

jmethod('JcFileUtil', i, jinit_JcFileUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_directory), scall('JcDirectory', jm_getInstance, [])),
        set(fld(this, f_logConfigTypeFactory), scall('JcLogConfigTypeFactory', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_streamUtil), scall('JcStreamUtil', jm_getInstance, [])),
        set(fld(this, f_WRITE_LABEL), "Write file: "),
        set(fld(this, f_DATA_LABEL), " data: "),
        set(fld(this, f_WRITE_METHOD), "write")]).

    
jmethod('JcFileUtil', i, jm_write, [l_inputStream, l_file],
    [ret(overload(this, [jm_write__1, jm_write__2, jm_write__3], [['L:JcInputStream', 'L:JcAbFile'], ['L:JcInputStream', 'L:JcAbDataOutputStream'], ['T', 'T']], [l_inputStream, l_file]))]).

jmethod('JcFileUtil', i, jm_write__1, [l_inputStream, l_file],
    [nop,
        local(l_dataOutputStream, send(scall('JcDataOutputStreamFactory', jm_getInstance, []), jm_getInstanceForAbFile, [l_file])),
        do(send(this, jm_write, [l_inputStream, l_dataOutputStream]))]).

    
jmethod('JcFileUtil', i, jm_write__2, [l_inputStream, l_dataOutputStream],
    [nop,
        try([
            set(l_dataOutputStream, send(scall('JcStreamUtil', jm_getInstance, []), jm_get, [l_inputStream, l_dataOutputStream, newarr([16384], 0)])),
            do(send(l_dataOutputStream, jm_flush, []))], [], [
            do(send(scall('JcStreamUtil', jm_getInstance, []), jm_close, [l_dataOutputStream]))])]).

    
jmethod('JcFileUtil', i, jm_write, [l_inputStream, l_dataOutputStream, l_buffer],
    [nop,
        try([
            set(l_dataOutputStream, send(scall('JcStreamUtil', jm_getInstance, []), jm_get, [l_inputStream, l_dataOutputStream, l_buffer])),
            do(send(l_dataOutputStream, jm_flush, []))], [], [
            do(send(scall('JcStreamUtil', jm_getInstance, []), jm_close, [l_dataOutputStream]))])]).

    
jmethod('JcFileUtil', i, jm_copy, [l_dataInputStream, l_dataOutputStream],
    [ret(overload(this, [jm_copy__1, jm_copy__2], [['L:JcAbFileInputStream', 'L:JcAbDataOutputStream'], ['L:JcAbPath', 'L:JcAbPath']], [l_dataInputStream, l_dataOutputStream]))]).

jmethod('JcFileUtil', i, jm_copy__1, [l_dataInputStream, l_dataOutputStream],
    [nop,
        try([
            set(l_dataOutputStream, send(scall('JcStreamUtil', jm_getInstance, []), jm_get, [l_dataInputStream, l_dataOutputStream, newarr([16384], 0)])),
            do(send(l_dataOutputStream, jm_flush, []))], [], [
            do(send(scall('JcStreamUtil', jm_getInstance, []), jm_close, [l_dataOutputStream])),
            do(send(scall('JcStreamUtil', jm_getInstance, []), jm_close, [l_dataInputStream]))])]).

    
jmethod('JcFileUtil', i, jm_fixPath, [l_file, l_path, l_realPath, l_cloud],
    [nop,
        local(l_beginIndex, bin(i, add, send(send(l_file, jm_getPath, []), jm_indexOf, [l_cloud]), send(l_cloud, jm_length, []))),
        local(l_endIndex, send(send(l_file, jm_getPath, []), jm_indexOf, [send(l_file, jm_getName, [])])),
        local(l_fixedPathString, cat(str(send(l_realPath, jm_toFileSystemString, [])), str(send(send(l_file, jm_getPath, []), jm_substring, [l_beginIndex, l_endIndex])))),
        local(l_fixedPath, new('JcAbPath', [l_fixedPathString, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
        do(send(fld(this, f_directory), jm_create, [l_fixedPath])),
        local(l_string, send(l_fixedPath, jm_toFileSystemString, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(fld(this, f_logConfigTypeFactory), f_FILE)]), [
            do(send(fld(this, f_logUtil), jm_putF, [l_string, this, "fixPath"]))], []),
        local(l_outPath, new('JcAbPath', [l_string, send(l_file, jm_getName, [])])),
        ret(l_outPath)]).

    
jmethod('JcFileUtil', i, jm_copyToCloud, [l_file, l_path, l_realPath, l_cloud],
    [ret(overload(this, [jm_copyToCloud__1, jm_copyToCloud__2], [['L:JcAbFile', 'L:JcAbPath', 'L:JcAbPath', 'T'], ['L:JcAbFile', 'L:JcAbFile', 'Z', 'Z']], [l_file, l_path, l_realPath, l_cloud]))]).

jmethod('JcFileUtil', i, jm_copyToCloud__1, [l_file, l_path, l_realPath, l_cloud],
    [nop,
        do(send(this, jm_copyToCloud, [l_file, l_path, l_realPath, l_cloud, false, false]))]).

    
jmethod('JcFileUtil', i, jm_copyToCloud, [l_file, l_path, l_realPath, l_cloud, l_overwriteNewer, l_overwriteAll],
    [nop,
        try([
            local(l_outPath, send(this, jm_fixPath, [l_file, l_path, l_realPath, l_cloud])),
            local(l_outFile, scall('JcAbFile', jm_createAbFileFromAbPath, [l_outPath])),
            if(not(send(this, jm_copyPrepare, [l_file, l_outFile, l_overwriteNewer, l_overwriteAll])), [
                ret], [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(fld(this, f_logConfigTypeFactory), f_FILE)]), [
                    local(l_stringBuffer, new('JcStringMaker', [])),
                    do(send(l_stringBuffer, jm_append, ["Out File: "])),
                    do(send(l_stringBuffer, jm_append, [send(l_outFile, jm_getPath, [])])),
                    do(send(l_stringBuffer, jm_append, [" In File: "])),
                    do(send(l_stringBuffer, jm_append, [send(l_file, jm_getPath, [])])),
                    do(send(l_stringBuffer, jm_append, [" to cloud."])),
                    do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), scall('JcFileUtil', jm_getInstance, []), "copyToCloud"]))], [])]),
            local(l_dataOutputStream, send(scall('JcDataOutputStreamFactory', jm_getInstance, []), jm_getInstanceForAbFile, [l_outFile])),
            local(l_fileInputStream, new('JcAbFileLocalInputStream', [l_file])),
            do(send(this, jm_copy, [l_fileInputStream, l_dataOutputStream]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(fld(this, f_logConfigTypeFactory), f_FILEERROR)]), [
                local(l_stringBuffer, new('JcStringMaker', [])),
                do(send(l_stringBuffer, jm_append, ["Error Copying File File: "])),
                do(send(l_stringBuffer, jm_append, [send(l_file, jm_toString, [])])),
                do(send(l_stringBuffer, jm_append, [" to cloud."])),
                do(send(fld(this, f_logUtil), jm_put, [send(l_stringBuffer, jm_toString, []), scall('JcFileUtil', jm_getInstance, []), "copyToCloud", l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcFileUtil', i, jm_copyToCloud, [l_file, l_outFile],
    [nop,
        do(send(this, jm_copyToCloud, [l_file, l_outFile, false, false]))]).

    
jmethod('JcFileUtil', i, jm_copyToCloud__2, [l_file, l_outFile, l_overwriteNewer, l_overwriteAll],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            if(not(send(this, jm_copyPrepare, [l_file, l_outFile, l_overwriteNewer, l_overwriteAll])), [
                ret], [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(fld(this, f_logConfigTypeFactory), f_FILE)]), [
                    do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
                    do(send(l_stringBuffer, jm_append, ["Out File: "])),
                    do(send(l_stringBuffer, jm_append, [send(l_outFile, jm_getPath, [])])),
                    do(send(l_stringBuffer, jm_append, [" In File: "])),
                    do(send(l_stringBuffer, jm_append, [send(l_file, jm_getPath, [])])),
                    do(send(l_stringBuffer, jm_append, [" to cloud."])),
                    do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), scall('JcFileUtil', jm_getInstance, []), "copyToCloud"]))], [])]),
            local(l_dataOutputStream, send(scall('JcDataOutputStreamFactory', jm_getInstance, []), jm_getInstanceForAbFile, [l_outFile])),
            local(l_fileInputStream, new('JcAbFileLocalInputStream', [l_file])),
            do(send(this, jm_copy, [l_fileInputStream, l_dataOutputStream]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(fld(this, f_logConfigTypeFactory), f_FILEERROR)]), [
                local(l_stringBuffer, new('JcStringMaker', [])),
                do(send(l_stringBuffer, jm_append, ["Error Copying File File: "])),
                do(send(l_stringBuffer, jm_append, [send(l_file, jm_toString, [])])),
                do(send(l_stringBuffer, jm_append, [" to cloud."])),
                do(send(fld(this, f_logUtil), jm_put, [send(l_stringBuffer, jm_toString, []), scall('JcFileUtil', jm_getInstance, []), "copyToCloud", l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcFileUtil', i, jm_copyPrepare, [l_fromFile, l_toFile, l_overwriteNewer, l_overwriteAll],
    [nop,
        if(send(l_toFile, jm_exists, []), [
            local(l_stringBuffer, new('JcStringMaker', [])),
            if(l_overwriteAll, [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(fld(this, f_logConfigTypeFactory), f_FILE)]), [
                    do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
                    do(send(l_stringBuffer, jm_append, ["Overwriting File: "])),
                    do(send(l_stringBuffer, jm_append, [send(l_toFile, jm_getPath, [])])),
                    do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), scall('JcFileUtil', jm_getInstance, []), "copyFile"]))], []),
                do(send(l_toFile, jm_delete, [])),
                do(send(l_toFile, jm_createNewFile, []))], [
                if(and(cmp(lt, send(l_toFile, jm_lastModified, []), send(l_fromFile, jm_lastModified, [])), l_overwriteNewer), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(fld(this, f_logConfigTypeFactory), f_FILE)]), [
                    do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
                    do(send(l_stringBuffer, jm_append, ["Newer by: "])),
                    do(send(l_stringBuffer, jm_appendlong, [bin(l, sub, send(l_fromFile, jm_lastModified, []), send(l_toFile, jm_lastModified, []))])),
                    do(send(l_stringBuffer, jm_append, ["ms "])),
                    do(send(l_stringBuffer, jm_append, ["Copying File: "])),
                    do(send(l_stringBuffer, jm_append, [send(l_toFile, jm_getPath, [])])),
                    do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), scall('JcFileUtil', jm_getInstance, []), "copyFile"]))], []),
                do(send(l_toFile, jm_delete, [])),
                do(send(l_toFile, jm_createNewFile, []))], [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(fld(this, f_logConfigTypeFactory), f_FILE)]), [
                    do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
                    do(send(l_stringBuffer, jm_append, ["File Already Exists"])),
                    if(l_overwriteNewer, [
                        do(send(l_stringBuffer, jm_append, [" And Is Not Older"]))], [
                        do(send(l_stringBuffer, jm_append, [" And Not A In Overwrite Mode"]))]),
                    do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonLabels', jm_getInstance, []), f_COLON_SEP)])),
                    do(send(l_stringBuffer, jm_append, [send(l_toFile, jm_getPath, [])])),
                    do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), scall('JcFileUtil', jm_getInstance, []), "copyFile"]))], []),
                ret(false)])])], [
            do(send(l_toFile, jm_createNewFile, []))]),
        ret(true)]).

    
jmethod('JcFileUtil', i, jm_copyFile, [l_fromFile, l_toFile],
    [nop,
        do(send(this, jm_copyFile, [l_fromFile, l_toFile, false, false]))]).

    
jmethod('JcFileUtil', i, jm_copyFile, [l_fromFile, l_toFile, l_overwriteNewer, l_overwriteAll],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(fld(this, f_logConfigTypeFactory), f_FILE)]), [
                local(l_stringBuffer, new('JcStringMaker', [])),
                do(send(l_stringBuffer, jm_append, ["Copying "])),
                do(send(l_stringBuffer, jm_appendlong, [conv(l, send(l_fromFile, jm_length, []))])),
                do(send(l_stringBuffer, jm_append, [" bytes from File: "])),
                do(send(l_stringBuffer, jm_append, [send(l_fromFile, jm_getPath, [])])),
                do(send(l_stringBuffer, jm_append, [" to: "])),
                do(send(l_stringBuffer, jm_append, [send(l_toFile, jm_getPath, [])])),
                do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), scall('JcFileUtil', jm_getInstance, []), "copyFile"]))], []),
            if(not(send(this, jm_copyPrepare, [l_fromFile, l_toFile, l_overwriteNewer, l_overwriteAll])), [
                ret], []),
            local(l_dataOutputStream, send(scall('JcDataOutputStreamFactory', jm_getInstance, []), jm_getInstanceForAbFile, [l_toFile])),
            local(l_fileInputStream, scall('JcAbFileInputStream', jm_createFromAbFile, [l_fromFile])),
            do(send(this, jm_copy, [l_fileInputStream, l_dataOutputStream]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(fld(this, f_logConfigTypeFactory), f_FILEERROR)]), [
                local(l_stringBuffer, new('JcStringMaker', [])),
                do(send(l_stringBuffer, jm_append, ["Error Copying File fromFile: "])),
                do(send(l_stringBuffer, jm_append, [send(l_fromFile, jm_toString, [])])),
                do(send(l_stringBuffer, jm_append, [" to: "])),
                do(send(l_stringBuffer, jm_append, [send(l_toFile, jm_toString, [])])),
                do(send(fld(this, f_logUtil), jm_put, [send(l_stringBuffer, jm_toString, []), scall('JcFileUtil', jm_getInstance, []), "copyFile", l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcFileUtil', s, jm_getNewDirectory, [l_fromFile],
    [nop,
        local(l_newDirectory, send(l_fromFile, jm_getPath, [])),
        local(l_separatorChar, fld(scall('JcFilePathData', jm_getInstance, []), f_PATH_START)),
        if(send(scall('JcAbIOSystem', jm_getInstance, []), jm_isType, ["com.vobject.appengine.java.io"]), [
            set(l_separatorChar, fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR))], []),
        local(l_lastIndex, send(l_newDirectory, jm_lastIndexOf, [l_separatorChar])),
        if(cmp(ge, l_lastIndex, send(l_newDirectory, jm_length, [])), [
            set(l_newDirectory, send(l_newDirectory, jm_substring, [0, bin(i, sub, send(l_newDirectory, jm_length, []), 1)])),
            set(l_lastIndex, send(l_newDirectory, jm_lastIndexOf, [l_separatorChar]))], []),
        ret(send(l_newDirectory, jm_substring, [l_lastIndex, send(l_newDirectory, jm_length, [])]))]).

    
jmethod('JcFileUtil', i, jm_copyDirectoryPortion, [l_fromDirectoryAbPath, l_toDirectoryAbPath, l_overwriteNewer, l_overwriteAll, l_current, l_total],
    [nop,
        local(l_file, scall('JcAbFile', jm_createAbFileFromAbPath, [l_fromDirectoryAbPath])),
        if(not(send(l_file, jm_isDirectory, [])), [
            throw(new('JcException', [cat(str("Not a directory: "), str(send(l_file, jm_getPath, [])))]))], []),
        local(l_fileList, send(fld(this, f_directory), jm_search, [l_file, true])),
        local(l_size, send(l_fileList, jm_size, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["Searched: "])),
        do(send(l_stringBuffer, jm_append, [send(l_file, jm_getPath, [])])),
        do(send(l_stringBuffer, jm_append, [" Total: "])),
        do(send(l_stringBuffer, jm_appendint, [l_size])),
        local(l_portion, bin(i, add, bin(i, div, l_size, l_total), 1)),
        local(l_start, bin(i, mul, l_portion, l_current)),
        local(l_end, bin(i, add, l_start, l_portion)),
        if(cmp(gt, l_end, l_size), [
            set(l_end, l_size)], []),
        do(send(l_stringBuffer, jm_append, [" Section: "])),
        do(send(l_stringBuffer, jm_appendint, [l_start])),
        do(send(l_stringBuffer, jm_append, [" - "])),
        do(send(l_stringBuffer, jm_appendint, [l_end])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(fld(this, f_logConfigTypeFactory), f_FILE)]), [
            do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), scall('JcFileUtil', jm_getInstance, []), "copySomeFilesToDirectory()"]))], []),
        local(l_nextFile, null),
        for([local(l_index, l_start)], cmp(lt, l_index, l_end), [do(pre(l_index, i, 1))], [
            set(l_nextFile, send(l_fileList, jm_get, [l_index])),
            if(send(l_nextFile, jm_isDirectory, []), [], [
                local(l_path, send(new('JcAbPath', [send(l_nextFile, jm_getPath, []), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]), jm_getPath, [])),
                local(l_beginIndex, send(send(l_fromDirectoryAbPath, jm_getPath, []), jm_length, [])),
                if(cmp(lt, send(l_path, jm_indexOf, [scall('JcURLGLOBALS', jm_getWebappPath, [])]), 0), [
                    set(l_beginIndex, bin(i, sub, l_beginIndex, send(send(new('JcAbPath', [scall('JcURLGLOBALS', jm_getWebappPath, []), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]), jm_getPath, []), jm_length, [])))], []),
                local(l_newPath, cat(str(send(l_toDirectoryAbPath, jm_toFileSystemString, [])), str(send(l_path, jm_substring, [l_beginIndex])))),
                local(l_toFile, scall('JcAbFile', jm_createAbFileFromAbPath, [new('JcAbPath', [l_newPath, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])])),
                do(send(this, jm_copyFile, [l_nextFile, l_toFile, l_overwriteNewer, l_overwriteAll]))])])]).

    
jmethod('JcFileUtil', i, jm_copyDirectory, [l_fromFile, l_to],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(fld(this, f_logConfigTypeFactory), f_FILE)]), [
                local(l_stringBuffer, new('JcStringMaker', [])),
                do(send(l_stringBuffer, jm_append, ["Copying Directory from: "])),
                do(send(l_stringBuffer, jm_append, [send(l_fromFile, jm_getPath, [])])),
                do(send(l_stringBuffer, jm_append, [" to: "])),
                do(send(l_stringBuffer, jm_append, [send(l_to, jm_getPath, [])])),
                do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), scall('JcFileUtil', jm_getInstance, []), "copyDirectory"]))], []),
            local(l_newDirectory, scall('JcFileUtil', jm_getNewDirectory, [l_fromFile])),
            local(l_newDirectoryAbPath, new('JcAbPath', [cat(str(cat(str(send(l_to, jm_getPath, [])), str(fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR)))), str(l_newDirectory)), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
            if(not(send(fld(this, f_directory), jm_create, [l_newDirectoryAbPath])), [
                throw(new('JcException', [cat(str("Failed to create directory: "), str(l_newDirectoryAbPath))]))], []),
            local(l_fileArray, scall('JcFileWrapperUtil', jm_wrapFiles, [send(l_fromFile, jm_listFiles, [])])),
            local(l_size, alen(l_fileArray)),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(fld(this, f_logConfigTypeFactory), f_FILE)]), [
                local(l_stringBuffer, new('JcStringMaker', [])),
                do(send(l_stringBuffer, jm_append, ["Copying "])),
                do(send(l_stringBuffer, jm_appendint, [l_size])),
                do(send(l_stringBuffer, jm_append, [" files from: "])),
                do(send(l_stringBuffer, jm_append, [send(l_fromFile, jm_getPath, [])])),
                do(send(l_stringBuffer, jm_append, [" to: "])),
                do(send(l_stringBuffer, jm_append, [send(l_to, jm_getPath, [])])),
                do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), scall('JcFileUtil', jm_getInstance, []), "copyDirectory"]))], []),
            local(l_file, null),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                set(l_file, idx(l_fileArray, l_index)),
                if(send(l_file, jm_isFile, []), [
                    do(send(this, jm_copyFile, [l_file, scall('JcAbFile', jm_createAbFilePathAndName, [send(l_newDirectoryAbPath, jm_toString, []), send(l_file, jm_getName, [])])]))], [
                    if(send(l_file, jm_isDirectory, []), [
                    do(send(this, jm_copyDirectory, [l_file, scall('JcAbFile', jm_createAbFileFromAbPath, [l_newDirectoryAbPath])]))], [
                    throw(new('JcException', ["File Copy Error"]))])])])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(fld(this, f_logConfigTypeFactory), f_FILEERROR)]), [
                local(l_stringBuffer, new('JcStringMaker', [])),
                do(send(l_stringBuffer, jm_append, ["Error Copying Directory fromFile: "])),
                do(send(l_stringBuffer, jm_append, [send(l_fromFile, jm_toString, [])])),
                do(send(l_stringBuffer, jm_append, [" to: "])),
                do(send(l_stringBuffer, jm_append, [send(l_to, jm_toString, [])])),
                do(send(fld(this, f_logUtil), jm_put, [send(l_stringBuffer, jm_toString, []), scall('JcFileUtil', jm_getInstance, []), "copyDirectory", l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcFileUtil', i, jm_copy__2, [l_fromAbPath, l_to],
    [nop,
        local(l_COPY, "copy"),
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(fld(this, f_logConfigTypeFactory), f_FILE)]), [
                local(l_stringBuffer, new('JcStringMaker', [])),
                do(send(l_stringBuffer, jm_append, ["Copying AbPaths from: "])),
                do(send(l_stringBuffer, jm_append, [send(l_fromAbPath, jm_toString, [])])),
                do(send(l_stringBuffer, jm_append, [" to: "])),
                do(send(l_stringBuffer, jm_append, [send(l_to, jm_toString, [])])),
                do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), scall('JcFileUtil', jm_getInstance, []), l_COPY]))], []),
            if(eq(l_fromAbPath, null), [
                throw(new('JcException', ["Cannot Copy From A Null Location"]))], []),
            if(eq(l_to, null), [
                throw(new('JcException', ["Cannot Copy To A Null Location"]))], []),
            local(l_fromLocationFile, scall('JcAbFile', jm_createAbFileFromAbPath, [l_fromAbPath])),
            local(l_toLocationFile, scall('JcAbFile', jm_createAbFileFromAbPath, [l_to])),
            if(send(l_fromLocationFile, jm_isFile, []), [
                if(send(l_toLocationFile, jm_isDirectory, []), [
                    local(l_file, scall('JcAbFile', jm_createAbFileWithChild, [l_toLocationFile, send(l_fromLocationFile, jm_getName, [])])),
                    do(send(this, jm_copyFile, [l_fromLocationFile, l_file])),
                    if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(fld(this, f_logConfigTypeFactory), f_FILE)]), [
                        local(l_stringBuffer, new('JcStringMaker', [])),
                        do(send(l_stringBuffer, jm_append, ["Copied file="])),
                        do(send(l_stringBuffer, jm_append, [send(l_fromLocationFile, jm_getName, [])])),
                        do(send(l_stringBuffer, jm_append, [" from: "])),
                        do(send(l_stringBuffer, jm_append, [send(l_fromLocationFile, jm_getPath, [])])),
                        do(send(l_stringBuffer, jm_append, [" to: "])),
                        do(send(l_stringBuffer, jm_append, [send(l_toLocationFile, jm_getPath, [])])),
                        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), scall('JcFileUtil', jm_getInstance, []), l_COPY]))], [])], [
                    do(send(this, jm_copyFile, [l_fromLocationFile, l_toLocationFile])),
                    if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(fld(this, f_logConfigTypeFactory), f_FILE)]), [
                        local(l_stringBuffer, new('JcStringMaker', [])),
                        do(send(l_stringBuffer, jm_append, ["Copied file with new name "])),
                        do(send(l_stringBuffer, jm_append, [" from: "])),
                        do(send(l_stringBuffer, jm_append, [send(l_fromLocationFile, jm_getPath, [])])),
                        do(send(l_stringBuffer, jm_append, [" to: "])),
                        do(send(l_stringBuffer, jm_append, [send(l_toLocationFile, jm_getPath, [])])),
                        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), scall('JcFileUtil', jm_getInstance, []), l_COPY]))], [])])], [
                if(and(send(l_fromLocationFile, jm_isDirectory, []), send(l_toLocationFile, jm_isDirectory, [])), [
                if(eq(send(send(l_fromAbPath, jm_toFileSystemString, []), jm_charAt, [bin(i, sub, send(send(l_fromAbPath, jm_toFileSystemString, []), jm_length, []), 1)]), sf('JcFile', 'separatorChar')), [
                    if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(fld(this, f_logConfigTypeFactory), f_FILE)]), [
                        do(send(fld(this, f_logUtil), jm_putF, ["Copying subdirectories", scall('JcFileUtil', jm_getInstance, []), l_COPY]))], []),
                    local(l_fileArray, scall('JcFileWrapperUtil', jm_wrapFiles, [send(l_fromLocationFile, jm_listFiles, [])])),
                    for([local(l_index, 0)], cmp(lt, l_index, alen(l_fileArray)), [do(pre(l_index, i, 1))], [
                        local(l_file, idx(l_fileArray, l_index)),
                        if(send(l_file, jm_isFile, []), [
                            local(l_aFile, scall('JcAbFile', jm_createAbFileWithChild, [l_toLocationFile, send(l_file, jm_getName, [])])),
                            do(send(this, jm_copyFile, [l_file, l_aFile]))], [
                            if(send(l_file, jm_isDirectory, []), [
                            do(send(this, jm_copyDirectory, [l_file, l_toLocationFile]))], [
                            throw(new('JcException', ["File Copy Error"]))])])]),
                    if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(fld(this, f_logConfigTypeFactory), f_FILE)]), [
                        do(send(fld(this, f_logUtil), jm_putF, ["Copied subdirectories", scall('JcFileUtil', jm_getInstance, []), l_COPY]))], [])], [
                    if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(fld(this, f_logConfigTypeFactory), f_FILE)]), [
                        do(send(fld(this, f_logUtil), jm_putF, ["Copyinhg directory", scall('JcFileUtil', jm_getInstance, []), l_COPY]))], []),
                    do(send(this, jm_copyDirectory, [l_fromLocationFile, l_toLocationFile])),
                    if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(fld(this, f_logConfigTypeFactory), f_FILE)]), [
                        do(send(fld(this, f_logUtil), jm_putF, ["Copied directory", scall('JcFileUtil', jm_getInstance, []), l_COPY]))], [])])], [])]),
            ret(true)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(fld(this, f_logConfigTypeFactory), f_FILEERROR)]), [
                local(l_stringBuffer, new('JcStringMaker', [])),
                do(send(l_stringBuffer, jm_append, ["Error Copying fromAbPath: "])),
                do(send(l_stringBuffer, jm_append, [send(l_fromAbPath, jm_toString, [])])),
                do(send(l_stringBuffer, jm_append, [" to: "])),
                do(send(l_stringBuffer, jm_append, [send(l_to, jm_toString, [])])),
                do(send(fld(this, f_logUtil), jm_put, [send(l_stringBuffer, jm_toString, []), scall('JcFileUtil', jm_getInstance, []), l_COPY, l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcFileUtil', i, jm_shouldSkip, [l_file, l_skipFiles],
    [nop,
        local(l_size, alen(l_skipFiles)),
        local(l_skipFile, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_skipFile, idx(l_skipFiles, l_index)),
            if(eq(send(send(l_file, jm_getPath, []), jm_compareTo, [l_skipFile]), 0), [
                ret(true)], [])]),
        ret(false)]).

    
jmethod('JcFileUtil', i, jm_write__3, [l_filePath, l_string],
    [nop,
        local(l_dataOutputStream, null),
        try([
            do(scall('JcPreLogUtil', jm_put, [send(send(send(send(send(new('JcStringMaker', []), jm_append, [fld(this, f_WRITE_LABEL)]), jm_append, [l_filePath]), jm_append, [fld(this, f_DATA_LABEL)]), jm_append, [l_string]), jm_toString, []), this, fld(this, f_WRITE_METHOD)])),
            local(l_fileInputStreamFactory, scall('JcFileStreamFactory', jm_getInstance, [])),
            local(l_fileOutputStream, send(l_fileInputStreamFactory, jm_getFileOutputStreamInstance, [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), l_filePath])),
            set(l_dataOutputStream, new('JcAbDataOutputStream', [l_fileOutputStream])),
            do(send(l_dataOutputStream, jm_write, [send(l_string, jm_getBytes, []), 0, send(l_string, jm_length, [])])),
            do(send(l_dataOutputStream, jm_flush, []))], [], [
            do(send(scall('JcStreamUtil', jm_getInstance, []), jm_close, [l_dataOutputStream]))])]).

    
jmethod('JcFileUtil', i, jm_loadFileAsList, [l_file, l_max, l_byteArray1],
    [nop,
        ret(send(scall('JcFileUtil2', jm_getInstance, []), jm_loadFileAsList, [l_file, l_max, l_byteArray1]))]).

