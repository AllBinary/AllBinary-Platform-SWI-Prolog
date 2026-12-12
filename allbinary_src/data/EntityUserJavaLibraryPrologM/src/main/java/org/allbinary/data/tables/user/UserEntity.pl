% Generated Code Do Not Modify

jclass('JcUserEntity', 'JcAbSqlBean', ['JcUserEntityInterface'], [f_logUtil_UserEntity = null, f_tableName_UserEntity = null, f_COMMAND_SUCCESS_FOR_USER = null, f_PASSWORD_LABEL = null, f_EQUALS = null, f_COMMAND_SUCCESS_BUT_LOGIN_FAILED = null, f_INVALID_PASSWORD_LABEL = null, f_NOT_EQUAL = null, f_END_QUOTES = null], [], 'org.allbinary.data.tables.user', class).

jmethod('JcUserEntity', s, jclinit, [],
    [nop,
        do(scall('JcAbSqlBean', jclinit, []))]).

    
jmethod('JcUserEntity', s, jnew, [],
    [ret(alloc('JcUserEntity', jinit_JcUserEntity, [], false))]).

jmethod('JcUserEntity', i, jinit_JcUserEntity, [],
    [nop,
        do(nv(this, 'JcAbSqlBean', jinit_JcAbSqlBean, [new('JcUserDbInitInfo', [])])),
        set(fld(this, f_logUtil_UserEntity), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_tableName_UserEntity), "user"),
        set(fld(this, f_COMMAND_SUCCESS_FOR_USER), "Command Success for user: "),
        set(fld(this, f_PASSWORD_LABEL), " Password: "),
        set(fld(this, f_EQUALS), "=="),
        set(fld(this, f_COMMAND_SUCCESS_BUT_LOGIN_FAILED), "Command Success but login failed for user: "),
        set(fld(this, f_INVALID_PASSWORD_LABEL), jesc(" Password: \\n\\\"")),
        set(fld(this, f_NOT_EQUAL), jesc("\\\"!=\\\"")),
        set(fld(this, f_END_QUOTES), fld(scall('JcCommonSeps', jm_getInstance, []), f_QUOTE)),
        do(send(this, jm_setTableName, [fld(this, f_tableName_UserEntity)]))]).

    
jmethod('JcUserEntity', i, jm_insert, [l_values],
    [nop,
        try([
            do(sup(this, 'JcAbSqlBean', jm_insert, [l_values])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_UserEntity), jm_putF, [fld(fld(this, f_commonStrings), f_SUCCESS), this, fld(this, f_INSERT)]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_UserEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, fld(this, f_INSERT), l_e]))], [])])], none)]).

    
jmethod('JcUserEntity', i, jm_getAdministrators, [],
    [nop,
        ret(send(this, jm_getUsersWithRole, [fld(scall('JcUserRoleFactory', jm_getInstance, []), f_ADMINISTRATOR)]))]).

    
jmethod('JcUserEntity', i, jm_getStoreManagers, [l_storeFrontInterface],
    [nop,
        local(l_keysAndValues, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        local(l_usersVector, new('JcBasicArrayListD', [])),
        do(send(l_keysAndValues, jm_put, [send(sf('JcUserRoleData', 'NAME'), jm_toString, []), send(fld(scall('JcUserRoleFactory', jm_getInstance, []), f_STOREMANAGER), jm_toString, [])])),
        do(send(l_keysAndValues, jm_put, [sf('JcUserData', 'PERMISSIONS'), send(l_storeFrontInterface, jm_getName, [])])),
        local(l_usersHashMapVector, sup(this, 'JcAbSqlBean', jm_getRows, [l_keysAndValues])),
        local(l_size, send(l_usersHashMapVector, jm_size, [])),
        for([local(l_i, 0)], cmp(lt, l_i, l_size), [do(pre(l_i, i, 1))], [
            local(l_userHashMap, send(l_usersHashMapVector, jm_get, [l_i])),
            if(ne(l_userHashMap, null), [
                do(send(l_usersVector, jm_add, [new('JcUser', [l_userHashMap])]))], [])]),
        ret(l_usersVector)]).

    
jmethod('JcUserEntity', i, jm_getCustomers, [],
    [nop,
        ret(send(this, jm_getUsersWithRole, [fld(scall('JcUserRoleFactory', jm_getInstance, []), f_CUSTOMER)]))]).

    
jmethod('JcUserEntity', i, jm_getUsersWithRole, [l_userRole],
    [nop,
        local(l_keysAndValues, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        local(l_usersVector, new('JcBasicArrayListD', [])),
        do(send(l_keysAndValues, jm_put, [send(sf('JcUserRoleData', 'NAME'), jm_toString, []), send(l_userRole, jm_toString, [])])),
        local(l_usersHashMapVector, sup(this, 'JcAbSqlBean', jm_getRows, [l_keysAndValues])),
        local(l_size, send(l_usersHashMapVector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_userHashMap, send(l_usersHashMapVector, jm_get, [l_index])),
            if(ne(l_userHashMap, null), [
                do(send(l_usersVector, jm_add, [new('JcUser', [l_userHashMap])]))], [])]),
        ret(l_usersVector)]).

    
jmethod('JcUserEntity', i, jm_getUsers, [l_storeFrontInterface],
    [nop,
        local(l_keysAndValues, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        local(l_usersVector, new('JcBasicArrayListD', [])),
        do(send(l_keysAndValues, jm_put, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME), send(l_storeFrontInterface, jm_getName, [])])),
        local(l_usersHashMapVector, sup(this, 'JcAbSqlBean', jm_getRows, [l_keysAndValues])),
        local(l_size, send(l_usersHashMapVector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_userHashMap, send(l_usersHashMapVector, jm_get, [l_index])),
            if(ne(l_userHashMap, null), [
                do(send(l_usersVector, jm_add, [new('JcUser', [l_userHashMap])]))], [])]),
        ret(l_usersVector)]).

    
jmethod('JcUserEntity', i, jm_getUser, [l_userName],
    [nop,
        local(l_row, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_row, jm_put, [sf('JcUserData', 'USERNAME'), l_userName])),
        local(l_userHashMap, sup(this, 'JcAbSqlBean', jm_getRow, [l_row])),
        if(ne(l_userHashMap, null), [
            ret(scall('JcCreateUserFactory', jm_getInstance, [l_userHashMap]))], [
            ret(null)])]).

    
jmethod('JcUserEntity', i, jm_deleteWhere, [l_key, l_value],
    [nop,
        try([
            do(sup(this, 'JcAbSqlBean', jm_deleteWhere, [l_key, l_value])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_UserEntity), jm_putF, [fld(fld(this, f_commonStrings), f_SUCCESS), this, "deleteWhere"]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_UserEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "deleteWhere", l_e]))], [])])], none)]).

    
jmethod('JcUserEntity', i, jm_login, [l_userName, l_password],
    [nop,
        try([
            local(l_isUserNameAndPasswordCorrect, 0),
            local(l_result, sup(this, 'JcAbSqlBean', jm_getField, [sf('JcUserData', 'USERNAME'), l_userName, sf('JcUserData', 'PASSWORD')])),
            local(l_encryption, sup(this, 'JcAbSqlBean', jm_getField, [sf('JcUserData', 'USERNAME'), l_userName, fld(scall('JcEntryData', jm_getInstance, []), f_ENCRYPTION)])),
            if(and(ne(l_encryption, null), ne(send(l_encryption, jm_compareTo, [fld(fld(this, f_stringUtil), f_EMPTY_STRING)]), 0)), [
                set(l_isUserNameAndPasswordCorrect, send(l_result, jm_compareTo, [send(new('JcSuperCrypt', [send(l_encryption, jm_intValue, [])]), jm_encrypt, [l_password])]))], [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                    do(send(fld(this, f_logUtil_UserEntity), jm_putF, [cat(str(cat(str("Command Success but login failed for user: "), str(l_userName))), str(" because user did not exist")), this, "login"]))], []),
                ret(sf('JcGLOBALS2', 'LOGINFAILED'))]),
            if(eq(l_isUserNameAndPasswordCorrect, 0), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                    local(l_stringBuffer, new('JcStringMaker', [])),
                    do(send(l_stringBuffer, jm_append, [fld(this, f_COMMAND_SUCCESS_FOR_USER)])),
                    do(send(l_stringBuffer, jm_append, [l_userName])),
                    do(send(l_stringBuffer, jm_append, [fld(this, f_PASSWORD_LABEL)])),
                    do(send(l_stringBuffer, jm_append, [l_password])),
                    do(send(l_stringBuffer, jm_append, [fld(this, f_EQUALS)])),
                    do(send(l_stringBuffer, jm_append, [l_result])),
                    do(send(fld(this, f_logUtil_UserEntity), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "login"]))], []),
                ret(sf('JcGLOBALS2', 'LOGINSUCCESS'))], [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                    local(l_stringBuffer, new('JcStringMaker', [])),
                    do(send(l_stringBuffer, jm_append, [fld(this, f_COMMAND_SUCCESS_BUT_LOGIN_FAILED)])),
                    do(send(l_stringBuffer, jm_append, [l_userName])),
                    do(send(l_stringBuffer, jm_append, [fld(this, f_INVALID_PASSWORD_LABEL)])),
                    do(send(l_stringBuffer, jm_append, [send(new('JcSuperCrypt', [send(l_encryption, jm_intValue, [])]), jm_encrypt, [l_password])])),
                    do(send(l_stringBuffer, jm_append, [fld(this, f_NOT_EQUAL)])),
                    do(send(l_stringBuffer, jm_append, [l_result])),
                    do(send(l_stringBuffer, jm_append, [fld(this, f_END_QUOTES)])),
                    do(send(fld(this, f_logUtil_UserEntity), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "login"]))], []),
                ret(sf('JcGLOBALS2', 'LOGINFAILED'))])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_UserEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "login", l_e]))], []),
            ret("Error")])], none)]).

    
jmethod('JcUserEntity', i, jm_update, [l_userName, l_updatedValues],
    [nop,
        do(sup(this, 'JcAbSqlBean', jm_updateWhere, [sf('JcUserData', 'USERNAME'), l_userName, l_updatedValues]))]).

    
jmethod('JcUserEntity', i, jm_dropTables, [],
    [nop,
        ret(sup(this, 'JcAbSqlBean', jm_dropTable, []))]).

    
jmethod('JcUserEntity', i, jm_createTableStatement, [],
    [nop,
        local(l_entryData, scall('JcEntryData', jm_getInstance, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_CREATE_TABLE)]), jm_append, [fld(this, f_tableName_UserEntity)]), jm_append, [fld(fld(this, f_sqlStrings), f_START)]), jm_append, [sf('JcUserData', 'USERNAME')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [sf('JcUserData', 'PREFIXNAME')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN)]), jm_append, [sf('JcUserData', 'FIRSTNAME')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN)]), jm_append, [sf('JcUserData', 'LASTNAME')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN)]), jm_append, [sf('JcUserData', 'MIDDLENAME')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN)]), jm_append, [sf('JcUserData', 'SUFFIXNAME')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN)]), jm_append, [sf('JcUserData', 'COMPANY')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN)]), jm_append, [sf('JcUserData', 'POSITIONATCOMPANY')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN)]), jm_append, [sf('JcUserData', 'MAINEMAIL')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [sf('JcUserData', 'SECONDARYEMAIL')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN)]), jm_append, [sf('JcUserData', 'HOMEPHONE')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN)]), jm_append, [sf('JcUserData', 'CELLPHONE')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN)]), jm_append, [sf('JcUserData', 'WORKPHONE')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN)]), jm_append, [sf('JcUserData', 'OTHERCONTACT')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN)]), jm_append, [sf('JcUserData', 'ELECTRONICDEVICE')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN)]), jm_append, [sf('JcUserData', 'FAX')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN)]), jm_append, [send(sf('JcUserRoleData', 'NAME'), jm_toString, [])]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [sf('JcUserData', 'CONFIGURATION')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_BLOB_NOT_NULL)]), jm_append, [sf('JcUserData', 'PERMISSIONS')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN)]), jm_append, [fld(l_entryData, f_ENCRYPTION)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)]), jm_append, [sf('JcUserData', 'SECRET')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN)]), jm_append, [sf('JcUserData', 'PASSWORD')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [fld(l_entryData, f_ENABLE)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN)]), jm_append, [fld(l_entryData, f_TIMECREATED)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)]), jm_append, [fld(l_entryData, f_LASTMODIFIED)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)]), jm_append, [fld(fld(this, f_sqlStrings), f_PRIMARY_KEY)]), jm_append, [sf('JcUserData', 'USERNAME')]), jm_append, [fld(fld(this, f_sqlStrings), f_END)])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcUserEntity', i, jm_createTable, [],
    [nop,
        ret(sup(this, 'JcAbSqlBean', jm_createTable, [send(this, jm_createTableStatement, [])]))]).

    
jmethod('JcUserEntity', i, jm_dropTable, [],
    [nop,
        ret(sup(this, 'JcAbSqlBean', jm_dropTable, []))]).

