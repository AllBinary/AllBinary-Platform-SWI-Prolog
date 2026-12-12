% Generated Code Do Not Modify

jclass('JcInitInfoEntity', 'JcInitSql', [], [f_NAME = null, f_NOTHING = null, f_tableName_InitInfoEntity = null, f_tableData = null, f_NOT_IN_DB = null, f_METHOD_GET = null, f_METHOD_IS = null, f_METHOD_ADD = null, f_CREATED_SUCCESS = null, f_FAILED_TO_CREATE = null], [], 'org.allbinary.business.init', class).

jmethod('JcInitInfoEntity', s, jclinit, [],
    [nop,
        do(scall('JcInitSql', jclinit, []))]).

    
jmethod('JcInitInfoEntity', s, jnew, [],
    [ret(alloc('JcInitInfoEntity', jinit_JcInitInfoEntity, [], false))]).

jmethod('JcInitInfoEntity', i, jinit_JcInitInfoEntity, [],
    [nop,
        do(nv(this, 'JcInitSql', jinit_JcInitSql, [new('JcUserDbInitInfo', [])])),
        set(fld(this, f_NAME), "InitInfoEntity"),
        set(fld(this, f_NOTHING), "NOTHING"),
        set(fld(this, f_tableName_InitInfoEntity), "initdata"),
        set(fld(this, f_NOT_IN_DB), "Not In DB"),
        set(fld(this, f_METHOD_GET), "get()"),
        set(fld(this, f_METHOD_IS), "is()"),
        set(fld(this, f_METHOD_ADD), "add()"),
        set(fld(this, f_CREATED_SUCCESS), " Created Successfully"),
        set(fld(this, f_FAILED_TO_CREATE), "Failed to create "),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_CREATE_TABLE)])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_tableName_InitInfoEntity)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_START)])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_NOTHING)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcInitInfo', jm_getInstance, []), f_TESTING)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcInitInfo', jm_getInstance, []), f_TESTHTMLPATH)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcInitInfo', jm_getInstance, []), f_MAINPATH)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_PRIMARY_KEY)])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_NOTHING)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_END)])),
        set(fld(this, f_tableData), send(l_stringBuffer, jm_toString, [])),
        do(send(this, jm_setTable, [fld(this, f_tableName_InitInfoEntity)]))]).

    
jmethod('JcInitInfoEntity', i, jm_get, [],
    [nop,
        try([
            local(l_keyAndValue, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
            do(send(l_keyAndValue, jm_put, [fld(this, f_NOTHING), fld(this, f_NOTHING)])),
            local(l_hashMap, send(this, jm_getRow, [l_keyAndValue])),
            if(ne(l_hashMap, null), [
                do(send(scall('JcInitInfo', jm_getInstance, []), jm_set, [l_hashMap])),
                ret(true)], [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PRELOADER)]), [
                    do(scall('JcPreLogUtil', jm_put, [fld(this, f_NOT_IN_DB), fld(this, f_NAME), fld(this, f_METHOD_GET)]))], []),
                ret(false)])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PRELOADERERROR)]), [
                do(scall('JcPreLogUtil', jm_putOE, [fld(fld(this, f_commonStrings), f_EXCEPTION), fld(this, f_NAME), fld(this, f_METHOD_GET), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcInitInfoEntity', i, jm_is, [],
    [nop,
        try([
            local(l_keyAndValue, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
            do(send(l_keyAndValue, jm_put, [fld(this, f_NOTHING), fld(this, f_NOTHING)])),
            local(l_hashMap, send(this, jm_getRow, [l_keyAndValue])),
            if(ne(l_hashMap, null), [
                ret(true)], [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PRELOADER)]), [
                    do(scall('JcPreLogUtil', jm_put, [fld(this, f_NOT_IN_DB), fld(this, f_NAME), fld(this, f_METHOD_IS)]))], []),
                ret(false)])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PRELOADERERROR)]), [
                do(scall('JcPreLogUtil', jm_putOE, [fld(fld(this, f_commonStrings), f_EXCEPTION), fld(this, f_NAME), fld(this, f_METHOD_IS), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcInitInfoEntity', i, jm_update, [],
    [nop,
        do(send(this, jm_updateWhere, [fld(this, f_NOTHING), fld(this, f_NOTHING), send(scall('JcInitInfo', jm_getInstance, []), jm_toHashMap, [])]))]).

    
jmethod('JcInitInfoEntity', i, jm_add, [],
    [nop,
        try([
            local(l_values, new('JcBasicArrayListD', [])),
            do(send(l_values, jm_add, [fld(this, f_NOTHING)])),
            do(send(l_values, jm_add, [send(scall('JcInitInfo', jm_getInstance, []), jm_getTesting, [])])),
            do(send(l_values, jm_add, [send(scall('JcInitInfo', jm_getInstance, []), jm_getTestHtmlPath, [])])),
            do(send(l_values, jm_add, [send(scall('JcInitInfo', jm_getInstance, []), jm_getMainPath, [])])),
            do(send(this, jm_insert, [l_values]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PRELOADERERROR)]), [
                do(scall('JcPreLogUtil', jm_putOE, [fld(fld(this, f_commonStrings), f_EXCEPTION), fld(this, f_NAME), fld(this, f_METHOD_ADD), l_e]))], [])])], none)]).

    
jmethod('JcInitInfoEntity', i, jm_createTable, [],
    [nop,
        if(sup(this, 'JcInitSql', jm_createTable, [fld(this, f_tableData)]), [
            ret(cat(str(fld(this, f_tableName_InitInfoEntity)), str(fld(this, f_CREATED_SUCCESS))))], [
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [fld(this, f_FAILED_TO_CREATE)])),
            do(send(l_stringBuffer, jm_append, [fld(this, f_tableData)])),
            do(send(l_stringBuffer, jm_append, [fld(scall('JcAbPathData', jm_getInstance, []), f_EXTENSION_SEP)])),
            ret(send(l_stringBuffer, jm_toString, []))])]).

