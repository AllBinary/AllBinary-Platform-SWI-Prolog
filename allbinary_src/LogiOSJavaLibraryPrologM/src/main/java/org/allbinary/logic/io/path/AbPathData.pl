% Generated Code Do Not Modify

jclass('JcAbPathData', 'JObject', [], [f_EXTENSION_SEP = null, f_SEPARATORCHAR = 0, f_SEPARATOR = null], ['instance' = null], 'org.allbinary.logic.io.path', class).

jmethod('JcAbPathData', s, jclinit, [],
    [nop,
        set(sf('JcAbPathData', 'instance'), new('JcAbPathData', []))]).

    
jmethod('JcAbPathData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAbPathData', 'instance'))]).

    
jmethod('JcAbPathData', s, jnew, [],
    [ret(alloc('JcAbPathData', jinit_JcAbPathData, [], false))]).

jmethod('JcAbPathData', i, jinit_JcAbPathData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_EXTENSION_SEP), fld(scall('JcCommonSeps', jm_getInstance, []), f_PERIOD)),
        set(fld(this, f_SEPARATORCHAR), 47),
        set(fld(this, f_SEPARATOR), fld(scall('JcCommonSeps', jm_getInstance, []), f_FORWARD_SLASH))]).

    
jmethod('JcAbPathData', i, jm_getExtensionIndex, [l_filePath],
    [nop,
        local(l_indexOfFileExtensionDelmiter, send(l_filePath, jm_lastIndexOf, [fld(this, f_EXTENSION_SEP)])),
        local(l_indexOfLatDelimiter, sendh(l_filePath, jm_lastIndexOf, [fld(this, f_SEPARATORCHAR)], ['C'])),
        if(cmp(lt, l_indexOfFileExtensionDelmiter, 0), [
            ret(neg(i, 1))], []),
        if(cmp(lt, l_indexOfFileExtensionDelmiter, l_indexOfLatDelimiter), [
            ret(neg(i, 1))], []),
        ret(l_indexOfFileExtensionDelmiter)]).

    
jmethod('JcAbPathData', i, jm_getExtensionWithDot, [l_filePath],
    [nop,
        local(l_indexOfFileExtensionDelmiter, send(this, jm_getExtensionIndex, [l_filePath])),
        local(l_extension, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        if(cmp(ge, l_indexOfFileExtensionDelmiter, 0), [
            set(l_extension, send(l_filePath, jm_substring, [l_indexOfFileExtensionDelmiter]))], []),
        ret(l_extension)]).

    
jmethod('JcAbPathData', i, jm_getExtension, [l_filePath],
    [nop,
        local(l_indexOfFileExtensionDelmiter, send(this, jm_getExtensionIndex, [l_filePath])),
        local(l_extension, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        if(cmp(ge, l_indexOfFileExtensionDelmiter, 0), [
            set(l_extension, send(l_filePath, jm_substring, [bin(i, add, l_indexOfFileExtensionDelmiter, 1)]))], []),
        ret(l_extension)]).

    
jmethod('JcAbPathData', i, jm_getNameFromPath, [l_path],
    [nop,
        local(l_endIndex, sendh(l_path, jm_lastIndexOf, [fld(this, f_SEPARATORCHAR)], ['C'])),
        if(cmp(lt, l_endIndex, 0), [
            set(l_endIndex, send(l_path, jm_lastIndexOf, [fld(scall('JcFilePathData', jm_getInstance, []), f_SEPARATORCHAR)]))], []),
        if(cmp(lt, l_endIndex, 0), [
            ret(l_path)], []),
        if(eq(send(l_path, jm_length, []), bin(i, add, l_endIndex, 1)), [
            local(l_categoryName, send(l_path, jm_substring, [0, l_endIndex])),
            ret(send(this, jm_getNameFromPath, [l_categoryName]))], [
            local(l_categoryName, send(l_path, jm_substring, [bin(i, add, l_endIndex, 1)])),
            ret(l_categoryName)])]).

    
jmethod('JcAbPathData', i, jm_removeNameFromPath, [l_path],
    [nop,
        local(l_endIndex, sendh(l_path, jm_lastIndexOf, [fld(this, f_SEPARATORCHAR)], ['C'])),
        if(cmp(lt, l_endIndex, 0), [
            set(l_endIndex, send(l_path, jm_lastIndexOf, [fld(scall('JcFilePathData', jm_getInstance, []), f_SEPARATORCHAR)]))], []),
        if(cmp(lt, l_endIndex, 0), [
            ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))], []),
        if(eq(send(l_path, jm_length, []), bin(i, add, l_endIndex, 1)), [
            ret(send(this, jm_removeNameFromPath, [send(l_path, jm_substring, [0, bin(i, sub, l_endIndex, 1)])]))], [
            local(l_pathWithoutName, send(l_path, jm_substring, [0, l_endIndex])),
            ret(l_pathWithoutName)])]).

