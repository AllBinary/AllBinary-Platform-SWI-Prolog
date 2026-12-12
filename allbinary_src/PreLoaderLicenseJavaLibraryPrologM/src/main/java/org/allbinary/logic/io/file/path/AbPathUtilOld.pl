% Generated Code Do Not Modify

jclass('JcAbPathUtilOld', 'JObject', [], [f_logUtil = null, f_abPathData = null, f_filePathData = null], ['instance' = null, 'MIN' = 0], 'org.allbinary.logic.io.file.path', class).

jmethod('JcAbPathUtilOld', s, jclinit, [],
    [nop,
        set(sf('JcAbPathUtilOld', 'instance'), new('JcAbPathUtilOld', [])),
        set(sf('JcAbPathUtilOld', 'MIN'), 4)]).

    
jmethod('JcAbPathUtilOld', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAbPathUtilOld', 'instance'))]).

    
jmethod('JcAbPathUtilOld', s, jnew, [],
    [ret(alloc('JcAbPathUtilOld', jinit_JcAbPathUtilOld, [], false))]).

jmethod('JcAbPathUtilOld', i, jinit_JcAbPathUtilOld, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_abPathData), scall('JcAbPathData', jm_getInstance, [])),
        set(fld(this, f_filePathData), scall('JcFilePathData', jm_getInstance, []))]).

    
jmethod('JcAbPathUtilOld', i, jm_getExtension, [l_abFilePath],
    [ret(overload(this, [jm_getExtension__1, jm_getExtension__2, jm_getExtension__3], [['L:JcAbFilePath'], ['L:JcAbPath'], ['T']], [l_abFilePath]))]).

jmethod('JcAbPathUtilOld', i, jm_getExtension__1, [l_abFilePath],
    [nop,
        ret(send(this, jm_getExtension, [send(l_abFilePath, jm_toString, [])]))]).

    
jmethod('JcAbPathUtilOld', i, jm_getExtension__2, [l_abPath],
    [nop,
        ret(send(this, jm_getExtension, [send(l_abPath, jm_toString, [])]))]).

    
jmethod('JcAbPathUtilOld', i, jm_getExtension__3, [l_filePath],
    [nop,
        if(cmp(lt, send(l_filePath, jm_length, []), sf('JcAbPathUtilOld', 'MIN')), [
            throw(new('JcException', ["Could not be a file path since its less that 4 characters"]))], []),
        local(l_beginIndex, bin(i, sub, send(l_filePath, jm_length, []), sf('JcAbPathUtilOld', 'MIN'))),
        local(l_extension, send(l_filePath, jm_substring, [bin(i, add, l_beginIndex, 1)])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("FileExtension: "), str(l_extension)), this, "getExtension()"]))], []),
        ret(l_extension)]).

    
jmethod('JcAbPathUtilOld', i, jm_getWithoutExtension, [l_abFilePath],
    [ret(overload(this, [jm_getWithoutExtension__1, jm_getWithoutExtension__2, jm_getWithoutExtension__3], [['L:JcAbFilePath'], ['L:JcAbPath'], ['T']], [l_abFilePath]))]).

jmethod('JcAbPathUtilOld', i, jm_getWithoutExtension__1, [l_abFilePath],
    [nop,
        ret(send(this, jm_getWithoutExtension, [send(l_abFilePath, jm_toString, [])]))]).

    
jmethod('JcAbPathUtilOld', i, jm_getWithoutExtension__2, [l_abPath],
    [nop,
        ret(send(this, jm_getWithoutExtension, [send(l_abPath, jm_toString, [])]))]).

    
jmethod('JcAbPathUtilOld', i, jm_getWithoutExtension__3, [l_filePath],
    [nop,
        if(cmp(lt, send(l_filePath, jm_length, []), sf('JcAbPathUtilOld', 'MIN')), [
            throw(new('JcException', ["Could not be a file path since its less that 4 characters"]))], []),
        local(l_endIndex, bin(i, sub, send(l_filePath, jm_length, []), sf('JcAbPathUtilOld', 'MIN'))),
        local(l_pathWithoutExtension, send(l_filePath, jm_substring, [0, l_endIndex])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("FileWithoutExtension: "), str(l_pathWithoutExtension)), this, "getWithoutExtension()"]))], []),
        ret(l_pathWithoutExtension)]).

    
jmethod('JcAbPathUtilOld', i, jm_isValid, [l_path],
    [nop,
        if(send(this, jm_isValidStart, [l_path]), [
            if(send(this, jm_isValidEnd, [l_path]), [
                ret(true)], [])], []),
        ret(false)]).

    
jmethod('JcAbPathUtilOld', i, jm_isValidStart, [l_path],
    [nop,
        if(eq(send(l_path, jm_charAt, [0]), fld(fld(this, f_abPathData), f_SEPARATORCHAR)), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcAbPathUtilOld', i, jm_isValidEnd, [l_path],
    [nop,
        if(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [l_path]), [
            ret(false)], []),
        if(eq(send(l_path, jm_charAt, [bin(i, sub, send(l_path, jm_length, []), 1)]), fld(fld(this, f_abPathData), f_SEPARATORCHAR)), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcAbPathUtilOld', i, jm_adjustStart, [l_path],
    [nop,
        if(not(send(this, jm_isValidStart, [l_path])), [
            set(l_path, cat(str(fld(fld(this, f_abPathData), f_SEPARATOR)), str(l_path)))], []),
        ret(l_path)]).

    
jmethod('JcAbPathUtilOld', i, jm_adjustEnd, [l_path],
    [nop,
        if(not(send(this, jm_isValidEnd, [l_path])), [
            set(l_path, cat(str(l_path), str(fld(fld(this, f_abPathData), f_SEPARATOR))))], []),
        ret(l_path)]).

    
jmethod('JcAbPathUtilOld', i, jm_adjust, [l_path],
    [nop,
        if(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [l_path]), [
            ret(fld(fld(this, f_abPathData), f_SEPARATOR))], []),
        if(cmp(ge, send(l_path, jm_indexOf, [jesc("\\\\")]), 0), [
            set(l_path, sendh(l_path, jm_replace, [92, fld(fld(this, f_abPathData), f_SEPARATORCHAR)], ['C', 'C']))], []),
        ret(l_path)]).

    
jmethod('JcAbPathUtilOld', i, jm_getNameFromPath, [l_categoryPath],
    [nop,
        local(l_endIndex, send(l_categoryPath, jm_lastIndexOf, [fld(fld(this, f_abPathData), f_SEPARATOR)])),
        if(cmp(lt, l_endIndex, 0), [
            set(l_endIndex, sendh(l_categoryPath, jm_lastIndexOf, [fld(fld(this, f_filePathData), f_SEPARATORCHAR)], ['C']))], []),
        if(cmp(lt, l_endIndex, 0), [
            ret(l_categoryPath)], []),
        if(eq(send(l_categoryPath, jm_length, []), bin(i, add, l_endIndex, 1)), [
            local(l_categoryName, send(l_categoryPath, jm_substring, [0, l_endIndex])),
            ret(send(this, jm_getNameFromPath, [l_categoryName]))], [
            local(l_categoryName, send(l_categoryPath, jm_substring, [bin(i, add, l_endIndex, 1)])),
            ret(l_categoryName)])]).

    
jmethod('JcAbPathUtilOld', i, jm_removeNameFromPath, [l_categoryPath],
    [nop,
        local(l_endIndex, send(l_categoryPath, jm_lastIndexOf, [fld(fld(this, f_abPathData), f_SEPARATOR)])),
        if(cmp(lt, l_endIndex, 0), [
            set(l_endIndex, sendh(l_categoryPath, jm_lastIndexOf, [fld(fld(this, f_filePathData), f_SEPARATORCHAR)], ['C']))], []),
        if(cmp(lt, l_endIndex, 0), [
            ret(scall('JcAbPath', jm_createAbPath, []))], []),
        if(eq(send(l_categoryPath, jm_length, []), bin(i, add, l_endIndex, 1)), [
            ret(send(this, jm_removeNameFromPath, [send(l_categoryPath, jm_substring, [0, bin(i, sub, l_endIndex, 1)])]))], [
            local(l_categoryName, send(l_categoryPath, jm_substring, [0, l_endIndex])),
            ret(new('JcAbPath', [l_categoryName, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]))])]).

