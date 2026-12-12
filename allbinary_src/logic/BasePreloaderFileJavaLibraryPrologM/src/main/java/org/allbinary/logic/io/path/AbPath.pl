% Generated Code Do Not Modify

jclass('JcAbPath', 'JObject', [], [f_commonSeps = null, f_abPathData = null, f_abPathUtil = null, f_EMPTY_STRING = null, f_schema = null, f_path = null, f_nameP = null, f_hasSchemaP = false, f_numberOfSeps = 0], ['NETWORK_SEP' = null], 'org.allbinary.logic.io.path', class).

jmethod('JcAbPath', s, jclinit, [],
    [nop,
        set(sf('JcAbPath', 'NETWORK_SEP'), ":/")]).

    
jmethod('JcAbPath', s, jm_createAbPath, [],
    [nop,
        try([
            local(l_EMPTY_STRING, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
            ret(new('JcAbPath', [l_EMPTY_STRING, l_EMPTY_STRING]))], [c(['JcException'], l_ex, [
            throw(new('JcRuntimeException', []))])], none)]).

    
jmethod('JcAbPath', s, jnew, [l_aPath, l_name],
    [ret(alloc('JcAbPath', jinit_JcAbPath, [l_aPath, l_name], false))]).

jmethod('JcAbPath', i, jinit_JcAbPath, [l_aPath, l_name],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_commonSeps), scall('JcCommonSeps', jm_getInstance, [])),
        set(fld(this, f_abPathData), scall('JcAbPathData', jm_getInstance, [])),
        set(fld(this, f_abPathUtil), scall('JcPathUtil', jm_getInstance, [])),
        set(fld(this, f_EMPTY_STRING), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_schema), fld(this, f_EMPTY_STRING)),
        set(fld(this, f_path), fld(this, f_EMPTY_STRING)),
        set(fld(this, f_nameP), fld(this, f_EMPTY_STRING)),
        set(fld(this, f_hasSchemaP), false),
        set(fld(this, f_numberOfSeps), 0),
        local(l_stringValidationUtil, scall('JcStringValidationUtil', jm_getInstance, [])),
        if(not(send(l_stringValidationUtil, jm_isEmpty, [l_aPath])), [
            set(fld(this, f_schema), send(this, jm_getSchema, [l_aPath])),
            set(fld(this, f_nameP), l_name),
            set(fld(this, f_path), send(fld(this, f_abPathUtil), jm_adjustEnd, [send(fld(this, f_abPathUtil), jm_adjust, [send(this, jm_getPathFromPath, [l_aPath])])]))], [
            do(send(this, jm_init, [])),
            if(not(send(l_stringValidationUtil, jm_isEmpty, [l_name])), [
                set(fld(this, f_nameP), l_name)], [])])]).

    
jmethod('JcAbPath', i, jm_init, [],
    [nop,
        set(fld(this, f_schema), fld(this, f_EMPTY_STRING)),
        do(send(this, jm_setPath, [fld(fld(this, f_abPathData), f_SEPARATOR)])),
        set(fld(this, f_nameP), fld(this, f_EMPTY_STRING))]).

    
jmethod('JcAbPath', i, jm_getSchema, [l_aPath],
    [nop,
        local(l_beginIndex, send(l_aPath, jm_indexOf, [fld(fld(this, f_commonSeps), f_COLON)])),
        if(cmp(ge, l_beginIndex, 0), [
            set(fld(this, f_hasSchemaP), true),
            ret(send(l_aPath, jm_substring, [0, l_beginIndex]))], []),
        set(fld(this, f_hasSchemaP), false),
        ret(fld(this, f_EMPTY_STRING))]).

    
jmethod('JcAbPath', i, jm_hasSchema, [],
    [nop,
        ret(fld(this, f_hasSchemaP))]).

    
jmethod('JcAbPath', i, jm_getPathFromPath, [l_aPath],
    [nop,
        local(l_filePathData, scall('JcFilePathData', jm_getInstance, [])),
        local(l_tempPath, l_aPath),
        if(not(send(this, jm_hasSchema, [])), [
            set(l_tempPath, send(fld(this, f_abPathUtil), jm_adjustStart, [l_tempPath]))], [
            local(l_beginIndex, send(l_tempPath, jm_indexOf, [fld(fld(this, f_commonSeps), f_COLON)])),
            if(cmp(ge, l_beginIndex, 0), [
                do(pre(l_beginIndex, i, 1)),
                while(or(eq(send(l_tempPath, jm_charAt, [l_beginIndex]), fld(fld(this, f_abPathData), f_SEPARATORCHAR)), eq(send(l_tempPath, jm_charAt, [l_beginIndex]), fld(l_filePathData, f_SEPARATORCHAR))), [
                    do(pre(l_beginIndex, i, 1)),
                    do(pre(fld(this, f_numberOfSeps), i, 1)),
                    if(cmp(gt, fld(this, f_numberOfSeps), 2), [
                        throw(new('JcException', ["Should Not Have More Than Two Seps"]))], [])]),
                set(l_tempPath, send(l_tempPath, jm_substring, [l_beginIndex, send(l_tempPath, jm_length, [])]))], [])]),
        ret(l_tempPath)]).

    
jmethod('JcAbPath', i, jm_setName, [l_name],
    [nop,
        set(fld(this, f_nameP), l_name)]).

    
jmethod('JcAbPath', i, jm_getName, [],
    [nop,
        ret(fld(this, f_nameP))]).

    
jmethod('JcAbPath', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        if(send(this, jm_hasSchema, []), [
            do(send(l_stringBuffer, jm_append, [fld(this, f_schema)])),
            do(send(l_stringBuffer, jm_append, [sf('JcAbPath', 'NETWORK_SEP')]))], []),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getPath, [])])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_nameP)])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcAbPath', i, jm_toFileSystemString, [],
    [nop,
        if(send(this, jm_hasSchema, []), [
            local(l_filePathData, scall('JcFilePathData', jm_getInstance, [])),
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [fld(this, f_schema)])),
            do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonSeps), f_COLON)])),
            do(send(l_stringBuffer, jm_append, [fld(l_filePathData, f_PATH_START)])),
            do(send(l_stringBuffer, jm_append, [scall('JcFilePathUtil', jm_adjust, [send(this, jm_getPath, [])])])),
            do(send(l_stringBuffer, jm_append, [fld(this, f_nameP)])),
            ret(send(l_stringBuffer, jm_toString, []))], [
            ret(cat(str(scall('JcFilePathUtil', jm_adjust, [send(this, jm_getPath, [])])), str(fld(this, f_nameP))))])]).

    
jmethod('JcAbPath', i, jm_getPath, [],
    [nop,
        ret(fld(this, f_path))]).

    
jmethod('JcAbPath', i, jm_setPath, [l_path],
    [nop,
        set(fld(this, f_path), l_path)]).

