% Generated Code Do Not Modify

jclass('JcInitializerDatabase', 'JObject', [], [f_logUtil = null, f_adminDbUserName = null, f_adminDbPassword = null, f_adminJdbcDriver = null, f_adminSchema = null, f_adminServer = null, f_adminPort = null, f_initDb = null], ['MAXDB' = 0, 'MAX' = 0, 'MIN' = 0, 'MINPASSWORD' = 0], 'org.allbinary.business.installer', class).

jmethod('JcInitializerDatabase', s, jclinit, [],
    [nop,
        set(sf('JcInitializerDatabase', 'MAXDB'), 30),
        set(sf('JcInitializerDatabase', 'MAX'), 16),
        set(sf('JcInitializerDatabase', 'MIN'), 4),
        set(sf('JcInitializerDatabase', 'MINPASSWORD'), 0)]).

    
jmethod('JcInitializerDatabase', s, jnew, [l_abeClientInformation, l_map],
    [ret(alloc('JcInitializerDatabase', jinit_JcInitializerDatabase, [l_abeClientInformation, l_map], false))]).

jmethod('JcInitializerDatabase', i, jinit_JcInitializerDatabase, [l_abeClientInformation, l_map],
    [ret(overload(this, [jinit_JcInitializerDatabase__1, jinit_JcInitializerDatabase__2], [['L:JcAbeClientInformationInterface', 'L:JcMap'], ['L:JcAbeClientInformationInterface', 'L:JcHashMap']], [l_abeClientInformation, l_map]))]).

jmethod('JcInitializerDatabase', i, jinit_JcInitializerDatabase__1, [l_abeClientInformation, l_map],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        local(l_keys, send(l_map, jm_keySet, [])),
        local(l_keyArray, send(l_keys, jm_toArray, [])),
        local(l_size, alen(l_keyArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_key, idx(l_keyArray, l_index)),
            local(l_values, send(l_map, jm_get, [l_key])),
            do(send(l_hashMap, jm_put, [rt(newString, [l_key]), rt(newString, [idx(l_values, 0)])])),
            do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
            do(send(l_stringBuffer, jm_append, ["key: "])),
            do(send(l_stringBuffer, jm_append, [l_key])),
            do(send(l_stringBuffer, jm_append, [" Value: "])),
            do(send(l_stringBuffer, jm_append, [idx(l_values, 0)])),
            do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "getFormData()"]))]),
        do(send(this, jm_getFormData, [l_abeClientInformation, l_hashMap]))]).

    
jmethod('JcInitializerDatabase', i, jinit_JcInitializerDatabase__2, [l_abeClientInformation, l_initHashMap],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        do(send(this, jm_getFormData, [l_abeClientInformation, l_initHashMap]))]).

    
jmethod('JcInitializerDatabase', i, jm_getFormData, [l_abeClientInformation, l_hashMap],
    [nop,
        try([
            local(l_initializerData, scall('JcInitializerData', jm_getInstance, [])),
            do(send(this, jm_setAdminDbUserName, [send(l_hashMap, jm_get, [fld(l_initializerData, f_DBUSER)])])),
            do(send(this, jm_setAdminDbPassword, [send(l_hashMap, jm_get, [fld(l_initializerData, f_DBPASSWORD)])])),
            do(send(this, jm_setAdminJdbcDriver, [send(l_hashMap, jm_get, [fld(l_initializerData, f_ADMINJDBCDRIVER)])])),
            do(send(this, jm_setAdminSchema, [send(l_hashMap, jm_get, [fld(l_initializerData, f_ADMINSCHEMA)])])),
            do(send(this, jm_setAdminServer, [send(l_hashMap, jm_get, [fld(l_initializerData, f_ADMINSERVER)])])),
            do(send(this, jm_setAdminPort, [send(l_hashMap, jm_get, [fld(l_initializerData, f_ADMINPORT)])])),
            local(l_dbConnectionInfo, new('JcDbConnectionInfo', [])),
            local(l_adminDbName, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
            do(send(l_dbConnectionInfo, jm_setJdbcDriver, [send(this, jm_getAdminJdbcDriver, [])])),
            do(send(l_dbConnectionInfo, jm_setName, [l_adminDbName])),
            do(send(l_dbConnectionInfo, jm_setUserName, [send(this, jm_getAdminDbUserName, [])])),
            do(send(l_dbConnectionInfo, jm_setPassword, [send(this, jm_getAdminDbPassword, [])])),
            do(send(l_dbConnectionInfo, jm_setSchema, [send(this, jm_getAdminSchema, [])])),
            do(send(l_dbConnectionInfo, jm_setServer, [send(this, jm_getAdminServer, [])])),
            do(send(l_dbConnectionInfo, jm_setPort, [send(this, jm_getAdminPort, [])])),
            set(fld(this, f_initDb), new('JcDynamicInitDb', [l_abeClientInformation, l_dbConnectionInfo]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, ["Unable to get form data", this, "getFormData()", l_e]))])], none)]).

    
jmethod('JcInitializerDatabase', i, jm_isJdbcDriverValid, [l_jdbcDriverClassPathString],
    [nop,
        try([
            do(send(scall('JcClass', jm_forName, [l_jdbcDriverClassPathString]), jm_newInstance, [])),
            ret(true)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PRELOADERERROR)]), [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcInitializerDatabase', i, jm_isValid, [],
    [nop,
        local(l_isValid, true),
        if(not(send(this, jm_isJdbcDriverValid, [fld(this, f_adminJdbcDriver)])), [
            set(l_isValid, false)], []),
        local(l_stringValidationUtil, scall('JcStringValidationUtil', jm_getInstance, [])),
        if(not(send(l_stringValidationUtil, jm_isValidRequired, [fld(this, f_adminDbUserName), sf('JcInitializerDatabase', 'MIN'), sf('JcInitializerDatabase', 'MAX')])), [
            set(l_isValid, false)], []),
        if(not(send(l_stringValidationUtil, jm_isValidNotRequired, [fld(this, f_adminDbPassword), sf('JcInitializerDatabase', 'MINPASSWORD'), sf('JcInitializerDatabase', 'MAX')])), [
            set(l_isValid, false)], []),
        ret(l_isValid)]).

    
jmethod('JcInitializerDatabase', i, jm_getJdbcDriverValidationInfo, [l_jdbcDriver],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["The JDBC driver ("])),
        do(send(l_stringBuffer, jm_append, [l_jdbcDriver])),
        do(send(l_stringBuffer, jm_append, [") you have provided is not valid.<br/>"])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcInitializerDatabase', i, jm_getInvalidInfo, [],
    [nop,
        local(l_isValid, true),
        local(l_isJdbcDriversValid, true),
        local(l_stringBuffer, new('JcStringMaker', [])),
        if(not(send(this, jm_isJdbcDriverValid, [fld(this, f_adminJdbcDriver)])), [
            set(l_isJdbcDriversValid, false),
            do(send(l_stringBuffer, jm_append, [send(this, jm_getJdbcDriverValidationInfo, [send(this, jm_getAdminJdbcDriver, [])])]))], []),
        local(l_stringValidationUtil, scall('JcStringValidationUtil', jm_getInstance, [])),
        if(not(send(l_stringValidationUtil, jm_isValidRequired, [fld(this, f_adminDbUserName), sf('JcInitializerDatabase', 'MIN'), sf('JcInitializerDatabase', 'MAX')])), [
            do(send(l_stringBuffer, jm_append, [cat(str(cat(str(cat(str(cat(str("Admin username should be < "), str(sf('JcInitializerDatabase', 'MAX')))), str(" and > "))), str(sf('JcInitializerDatabase', 'MIN')))), str(" characters in length.<br />"))]))], []),
        if(not(send(l_stringValidationUtil, jm_isValidNotRequired, [fld(this, f_adminDbPassword), sf('JcInitializerDatabase', 'MINPASSWORD'), sf('JcInitializerDatabase', 'MAX')])), [
            do(send(l_stringBuffer, jm_append, [cat(str(cat(str(cat(str(cat(str("Admin password should be < "), str(sf('JcInitializerDatabase', 'MAX')))), str(" and > "))), str(sf('JcInitializerDatabase', 'MINPASSWORD')))), str(" characters in length.<br />"))]))], []),
        if(not(l_isJdbcDriversValid), [
            do(send(l_stringBuffer, jm_append, [send(scall('JcInitializerData', jm_getInstance, []), jm_getJdbcDriverSolutionInfo, [])]))], []),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcInitializerDatabase', i, jm_createUsers, [],
    [nop,
        try([
            do(send(fld(this, f_initDb), jm_addUsers, [])),
            ret(true)], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, ["Unable to Create Users", this, "createUsers()", l_e])),
            ret(false)])], none)]).

    
jmethod('JcInitializerDatabase', i, jm_createDatabases, [],
    [nop,
        try([
            do(send(fld(this, f_initDb), jm_addDatabases, [])),
            ret(true)], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, ["Unable to Create Databases", this, "createDatabases()", l_e])),
            ret(false)])], none)]).

    
jmethod('JcInitializerDatabase', i, jm_createTables, [],
    [nop,
        try([
            do(send(fld(this, f_initDb), jm_addTables, [])),
            ret(true)], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, ["Unable to Create Tables", this, "createTables()", l_e])),
            ret(false)])], none)]).

    
jmethod('JcInitializerDatabase', i, jm_getAdminDbUserName, [],
    [nop,
        ret(fld(this, f_adminDbUserName))]).

    
jmethod('JcInitializerDatabase', i, jm_setAdminDbUserName, [l_adminDbUserName],
    [nop,
        set(fld(this, f_adminDbUserName), l_adminDbUserName)]).

    
jmethod('JcInitializerDatabase', i, jm_getAdminDbPassword, [],
    [nop,
        ret(fld(this, f_adminDbPassword))]).

    
jmethod('JcInitializerDatabase', i, jm_setAdminDbPassword, [l_adminDbPassword],
    [nop,
        set(fld(this, f_adminDbPassword), l_adminDbPassword)]).

    
jmethod('JcInitializerDatabase', i, jm_getAdminJdbcDriver, [],
    [nop,
        ret(fld(this, f_adminJdbcDriver))]).

    
jmethod('JcInitializerDatabase', i, jm_setAdminJdbcDriver, [l_adminJdbcDriver],
    [nop,
        set(fld(this, f_adminJdbcDriver), l_adminJdbcDriver)]).

    
jmethod('JcInitializerDatabase', i, jm_getAdminSchema, [],
    [nop,
        ret(fld(this, f_adminSchema))]).

    
jmethod('JcInitializerDatabase', i, jm_setAdminSchema, [l_adminSchema],
    [nop,
        set(fld(this, f_adminSchema), l_adminSchema)]).

    
jmethod('JcInitializerDatabase', i, jm_getAdminServer, [],
    [nop,
        ret(fld(this, f_adminServer))]).

    
jmethod('JcInitializerDatabase', i, jm_setAdminServer, [l_adminServer],
    [nop,
        set(fld(this, f_adminServer), l_adminServer)]).

    
jmethod('JcInitializerDatabase', i, jm_getAdminPort, [],
    [nop,
        ret(fld(this, f_adminPort))]).

    
jmethod('JcInitializerDatabase', i, jm_setAdminPort, [l_adminPort],
    [nop,
        set(fld(this, f_adminPort), l_adminPort)]).

