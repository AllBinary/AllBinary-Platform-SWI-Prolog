% Generated Code Do Not Modify

jclass('JcInitDb', 'JObject', [], [f_anyType = null, f_METHOD_CALL_GET_HOST_NAME = null, f_METHOD_CALL_ADD_USERS = null, f_METHOD_CALL_ADD_DATABASES = null, f_METHOD_CALL_ADD_TABLES = null, f_METHOD_CALL_TEMP_MAIN_PATH = null, f_METHOD_CALL_MAIN_PATH = null], [], 'org.allbinary.business.installer', class).

jmethod('JcInitDb', s, jclinit, [],
    [nop]).

    
jmethod('JcInitDb', s, jnew, [],
    [ret(alloc('JcInitDb', jinit_JcInitDb, [], false))]).

jmethod('JcInitDb', i, jinit_JcInitDb, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_METHOD_CALL_GET_HOST_NAME), "getHostName"),
        set(fld(this, f_METHOD_CALL_ADD_USERS), "addUsers"),
        set(fld(this, f_METHOD_CALL_ADD_DATABASES), "addDatabases"),
        set(fld(this, f_METHOD_CALL_ADD_TABLES), "addTables"),
        set(fld(this, f_METHOD_CALL_TEMP_MAIN_PATH), "useTemporaryMainPath"),
        set(fld(this, f_METHOD_CALL_MAIN_PATH), "useNormalMainPath")]).

    
jmethod('JcInitDb', s, jnew, [l_dbConnectionInfo],
    [ret(alloc('JcInitDb', jinit_JcInitDb, [l_dbConnectionInfo], false))]).

jmethod('JcInitDb', i, jinit_JcInitDb, [l_dbConnectionInfo],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_METHOD_CALL_GET_HOST_NAME), "getHostName"),
        set(fld(this, f_METHOD_CALL_ADD_USERS), "addUsers"),
        set(fld(this, f_METHOD_CALL_ADD_DATABASES), "addDatabases"),
        set(fld(this, f_METHOD_CALL_ADD_TABLES), "addTables"),
        set(fld(this, f_METHOD_CALL_TEMP_MAIN_PATH), "useTemporaryMainPath"),
        set(fld(this, f_METHOD_CALL_MAIN_PATH), "useNormalMainPath")]).

    
jmethod('JcInitDb', i, jm_setHelper, [l_anyType],
    [nop,
        set(fld(this, f_anyType), l_anyType)]).

    
jmethod('JcInitDb', i, jm_getHelper, [],
    [nop,
        ret(fld(this, f_anyType))]).

    
jmethod('JcInitDb', i, jm_getHostName, [],
    [nop,
        try([
            local(l_dynamicClass, send(fld(this, f_anyType), jm_getClass, [])),
            local(l_method, send(l_dynamicClass, jm_getMethod, [fld(this, f_METHOD_CALL_GET_HOST_NAME), null])),
            local(l_result, send(l_method, jm_invoke, [fld(this, f_anyType), null])),
            ret(l_result)], [c(['JcException'], l_e, [
            ret(null)])], none)]).

    
jmethod('JcInitDb', i, jm_addUsers, [],
    [nop,
        try([
            local(l_dynamicClass, send(fld(this, f_anyType), jm_getClass, [])),
            local(l_method, send(l_dynamicClass, jm_getMethod, [fld(this, f_METHOD_CALL_ADD_USERS), null])),
            local(l_result, send(l_method, jm_invoke, [fld(this, f_anyType), null])),
            ret(send(l_result, jm_booleanValue, []))], [c(['JcException'], l_e, [
            ret(false)])], none)]).

    
jmethod('JcInitDb', i, jm_addDatabases, [],
    [nop,
        try([
            local(l_dynamicClass, send(fld(this, f_anyType), jm_getClass, [])),
            local(l_method, send(l_dynamicClass, jm_getMethod, [fld(this, f_METHOD_CALL_ADD_DATABASES), null])),
            local(l_result, send(l_method, jm_invoke, [fld(this, f_anyType), null])),
            ret(send(l_result, jm_booleanValue, []))], [c(['JcException'], l_e, [
            ret(false)])], none)]).

    
jmethod('JcInitDb', i, jm_addTables, [],
    [nop,
        try([
            local(l_dynamicClass, send(fld(this, f_anyType), jm_getClass, [])),
            local(l_method, send(l_dynamicClass, jm_getMethod, [fld(this, f_METHOD_CALL_ADD_TABLES), null])),
            local(l_result, send(l_method, jm_invoke, [fld(this, f_anyType), null])),
            ret(send(l_result, jm_booleanValue, []))], [c(['JcException'], l_e, [
            ret(false)])], none)]).

    
jmethod('JcInitDb', i, jm_useTemporaryMainPath, [],
    [nop,
        try([
            local(l_dynamicClass, send(fld(this, f_anyType), jm_getClass, [])),
            local(l_method, send(l_dynamicClass, jm_getMethod, [fld(this, f_METHOD_CALL_TEMP_MAIN_PATH), null])),
            local(l_result, send(l_method, jm_invoke, [fld(this, f_anyType), null])),
            ret(send(l_result, jm_booleanValue, []))], [c(['JcException'], l_e, [
            ret(false)])], none)]).

    
jmethod('JcInitDb', i, jm_useNormalMainPath, [],
    [nop,
        try([
            local(l_dynamicClass, send(fld(this, f_anyType), jm_getClass, [])),
            local(l_method, send(l_dynamicClass, jm_getMethod, [fld(this, f_METHOD_CALL_MAIN_PATH), null])),
            local(l_result, send(l_method, jm_invoke, [fld(this, f_anyType), null])),
            ret(send(l_result, jm_booleanValue, []))], [c(['JcException'], l_e, [
            ret(false)])], none)]).

