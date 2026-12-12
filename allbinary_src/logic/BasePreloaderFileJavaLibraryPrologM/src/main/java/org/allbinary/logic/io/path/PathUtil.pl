% Generated Code Do Not Modify

jclass('JcPathUtil', 'JObject', [], [f_abPathData = null, f_filePathData = null], ['instance' = null], 'org.allbinary.logic.io.path', class).

jmethod('JcPathUtil', s, jclinit, [],
    [nop,
        set(sf('JcPathUtil', 'instance'), new('JcPathUtil', []))]).

    
jmethod('JcPathUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPathUtil', 'instance'))]).

    
jmethod('JcPathUtil', s, jnew, [],
    [ret(alloc('JcPathUtil', jinit_JcPathUtil, [], false))]).

jmethod('JcPathUtil', i, jinit_JcPathUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_abPathData), scall('JcAbPathData', jm_getInstance, [])),
        set(fld(this, f_filePathData), scall('JcFilePathData', jm_getInstance, []))]).

    
jmethod('JcPathUtil', i, jm_getExtensionWithAbFilePath, [l_abFilePath],
    [nop,
        ret(send(fld(this, f_abPathData), jm_getExtension, [send(l_abFilePath, jm_toString, [])]))]).

    
jmethod('JcPathUtil', i, jm_getExtensionWithAbPath, [l_abPath],
    [nop,
        ret(send(fld(this, f_abPathData), jm_getExtension, [send(l_abPath, jm_toString, [])]))]).

    
jmethod('JcPathUtil', i, jm_getWithoutExtensionWithAbFilePath, [l_abFilePath],
    [nop,
        ret(send(this, jm_getWithoutExtension, [send(l_abFilePath, jm_toString, [])]))]).

    
jmethod('JcPathUtil', i, jm_getWithoutExtensionWithAbPath, [l_abPath],
    [nop,
        ret(send(this, jm_getWithoutExtension, [send(l_abPath, jm_toString, [])]))]).

    
jmethod('JcPathUtil', i, jm_getWithoutExtension, [l_filePath],
    [nop,
        local(l_indexOfFileExtensionDelmiter, send(fld(this, f_abPathData), jm_getExtensionIndex, [l_filePath])),
        local(l_pathWithoutExtension, l_filePath),
        if(cmp(ge, l_indexOfFileExtensionDelmiter, 0), [
            set(l_pathWithoutExtension, send(l_filePath, jm_substring, [0, l_indexOfFileExtensionDelmiter]))], []),
        ret(l_pathWithoutExtension)]).

    
jmethod('JcPathUtil', i, jm_isValid, [l_path],
    [nop,
        if(send(this, jm_isValidStart, [l_path]), [
            if(send(this, jm_isValidEnd, [l_path]), [
                ret(true)], [])], []),
        ret(false)]).

    
jmethod('JcPathUtil', i, jm_isValidStart, [l_path],
    [nop,
        if(or(eq(send(l_path, jm_charAt, [0]), fld(fld(this, f_abPathData), f_SEPARATORCHAR)), eq(send(l_path, jm_charAt, [0]), 46)), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcPathUtil', i, jm_isValidEnd, [l_path],
    [nop,
        local(l_stringValidationUtil, scall('JcStringValidationUtil', jm_getInstance, [])),
        if(send(l_stringValidationUtil, jm_isEmpty, [l_path]), [
            ret(false)], []),
        if(eq(send(l_path, jm_charAt, [bin(i, sub, send(l_path, jm_length, []), 1)]), fld(fld(this, f_abPathData), f_SEPARATORCHAR)), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcPathUtil', i, jm_adjustStart, [l_path],
    [nop,
        if(not(send(this, jm_isValidStart, [l_path])), [
            set(l_path, cat(str(fld(fld(this, f_abPathData), f_SEPARATOR)), str(l_path)))], []),
        ret(l_path)]).

    
jmethod('JcPathUtil', i, jm_adjustEnd, [l_path],
    [nop,
        if(not(send(this, jm_isValidEnd, [l_path])), [
            set(l_path, cat(str(l_path), str(fld(fld(this, f_abPathData), f_SEPARATOR))))], []),
        ret(l_path)]).

    
jmethod('JcPathUtil', i, jm_adjust, [l_path],
    [nop,
        local(l_stringValidationUtil, scall('JcStringValidationUtil', jm_getInstance, [])),
        if(send(l_stringValidationUtil, jm_isEmpty, [l_path]), [
            ret(fld(fld(this, f_abPathData), f_SEPARATOR))], []),
        if(cmp(ge, send(l_path, jm_indexOf, [jesc("\\\\")]), 0), [
            set(l_path, sendh(l_path, jm_replace, [92, fld(fld(this, f_abPathData), f_SEPARATORCHAR)], ['C', 'C']))], []),
        ret(l_path)]).

    
jmethod('JcPathUtil', i, jm_removeNameFromPath, [l_path],
    [nop,
        local(l_endIndex, send(l_path, jm_lastIndexOf, [fld(fld(this, f_abPathData), f_SEPARATOR)])),
        if(cmp(lt, l_endIndex, 0), [
            set(l_endIndex, sendh(l_path, jm_lastIndexOf, [fld(fld(this, f_filePathData), f_SEPARATORCHAR)], ['C']))], []),
        if(cmp(lt, l_endIndex, 0), [
            ret(scall('JcAbPath', jm_createAbPath, []))], []),
        if(eq(send(l_path, jm_length, []), bin(i, add, l_endIndex, 1)), [
            ret(send(this, jm_removeNameFromPath, [send(l_path, jm_substring, [0, bin(i, sub, l_endIndex, 1)])]))], [
            local(l_pathWithoutName, send(l_path, jm_substring, [0, l_endIndex])),
            ret(new('JcAbPath', [l_pathWithoutName, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]))])]).

