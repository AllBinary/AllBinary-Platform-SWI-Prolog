% Generated Code Do Not Modify

jclass('JcAbSqlBasic', 'JObject', [], [f_logUtil = null, f_sqlConnectionPool = null, f_databaseConnectionInfoInterface = null, f_connectAttemptCounter = 0, f_conn = null, f_stringUtil = null, f_commonStrings = null, f_commonSeps = null, f_stdUtil = null, f_sqlTypeStrings = null, f_sqlStrings = null, f_INSERT = null, f_UPDATE = null, f_FAILED_SQL_STATEMENT = null, f_SUCCESS_SQL_STATEMENT = null, f_METHOD_EXECUTED_SQL_STATEMENT = null, f_METHOD_CREATE = null, f_DATABASE_CREATED_LABEL = null, f_DATABASE_CREATION_FAILED_LABEL = null, f_SQL_CONNECTION_FAILED = null, f_SQL_CONNECTION_RETRYING = null, f_SQL_CONNECTION_RETRY = null, f_METHOD_CREATE_CONNECTION = null, f_METHOD_INITIALIZE = null, f_LOAD_JDBC_DRIVER_FAILED_LABEL = null], [], 'org.allbinary.logic.communication.sql', class).

jmethod('JcAbSqlBasic', s, jclinit, [],
    [nop]).

    
jmethod('JcAbSqlBasic', s, jnew, [l_databaseConnectionInfoInterface],
    [ret(alloc('JcAbSqlBasic', jinit_JcAbSqlBasic, [l_databaseConnectionInfoInterface], false))]).

jmethod('JcAbSqlBasic', i, jinit_JcAbSqlBasic, [l_databaseConnectionInfoInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_sqlConnectionPool), scall('JcSqlConnectionPool', jm_getInstance, [])),
        set(fld(this, f_stringUtil), scall('JcStringUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_commonSeps), scall('JcCommonSeps', jm_getInstance, [])),
        set(fld(this, f_stdUtil), scall('JcStdUtil', jm_getInstance, [])),
        set(fld(this, f_sqlTypeStrings), scall('JcSqlTypeStrings', jm_getInstance, [])),
        set(fld(this, f_sqlStrings), scall('JcSqlStrings', jm_getInstance, [])),
        set(fld(this, f_INSERT), "insert"),
        set(fld(this, f_UPDATE), "update"),
        set(fld(this, f_FAILED_SQL_STATEMENT), jesc("Failed\\nSQL Statement: ")),
        set(fld(this, f_SUCCESS_SQL_STATEMENT), jesc("Success\\nSQL Statement: ")),
        set(fld(this, f_METHOD_EXECUTED_SQL_STATEMENT), "executedSQLStatement"),
        set(fld(this, f_METHOD_CREATE), "create"),
        set(fld(this, f_DATABASE_CREATED_LABEL), "Database Created: "),
        set(fld(this, f_DATABASE_CREATION_FAILED_LABEL), "Database Creation Failed: "),
        set(fld(this, f_SQL_CONNECTION_FAILED), "SQL Connection Failed"),
        set(fld(this, f_SQL_CONNECTION_RETRYING), "SQL Connection Retrying"),
        set(fld(this, f_SQL_CONNECTION_RETRY), "SQL Connection Retry"),
        set(fld(this, f_METHOD_CREATE_CONNECTION), "createConnection()"),
        set(fld(this, f_METHOD_INITIALIZE), "initialize"),
        set(fld(this, f_LOAD_JDBC_DRIVER_FAILED_LABEL), "Load JDBC Driver Failed: "),
        set(fld(this, f_databaseConnectionInfoInterface), l_databaseConnectionInfoInterface),
        set(fld(this, f_connectAttemptCounter), 0),
        set(fld(this, f_conn), null)]).

    
jmethod('JcAbSqlBasic', i, jm_executeSQLStatement, [l_statement],
    [nop,
        try([
            do(send(this, jm_initialize, [])),
            local(l_stmt, send(fld(this, f_conn), jm_createStatement, [])),
            do(send(l_stmt, jm_execute, [l_statement])),
            local(l_rset, send(l_stmt, jm_getResultSet, [])),
            do(send(l_stmt, jm_close, [])),
            local(l_tempConnection, fld(this, f_conn)),
            set(fld(this, f_conn), null),
            do(send(fld(this, f_sqlConnectionPool), jm_add, [send(send(this, jm_getDatabaseConnectionInfoInterface, []), jm_getUrl, []), l_tempConnection])),
            ret(l_rset)], [c(['JcSQLException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [cat(str(fld(this, f_FAILED_SQL_STATEMENT)), str(l_statement)), this, fld(this, f_METHOD_EXECUTED_SQL_STATEMENT), l_e]))], []),
            do(send(fld(this, f_conn), jm_close, [])),
            set(fld(this, f_conn), null),
            throw(l_e)])], none)]).

    
jmethod('JcAbSqlBasic', i, jm_create, [l_databaseName],
    [nop,
        try([
            do(send(this, jm_executeSQLStatement, [cat(str(fld(fld(this, f_sqlStrings), f_CREATE_DATABASE)), str(l_databaseName))])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str(fld(this, f_DATABASE_CREATED_LABEL)), str(l_databaseName)), this, fld(this, f_METHOD_CREATE)]))], []),
            ret(cat(str(l_databaseName), str(fld(fld(this, f_sqlStrings), f_CREATE_RETURN))))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [cat(str(fld(this, f_DATABASE_CREATION_FAILED_LABEL)), str(l_databaseName)), this, fld(this, f_METHOD_CREATE), l_e]))], []),
            ret(cat(str(fld(this, f_DATABASE_CREATION_FAILED_LABEL)), str(l_databaseName)))])], none)]).

    
jmethod('JcAbSqlBasic', i, jm_createConnection, [],
    [nop,
        try([
            set(fld(this, f_conn), send(fld(this, f_sqlConnectionPool), jm_get, [send(send(this, jm_getDatabaseConnectionInfoInterface, []), jm_getUrl, [])]))], [c(['JcSQLException'], l_se, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(this, f_SQL_CONNECTION_RETRYING), this, fld(this, f_METHOD_CREATE_CONNECTION), l_se]))], []),
            try([
                do(send(scall('JcThread', jm_currentThread, []), jm_sleep, [2000])),
                if(cmp(lt, fld(this, f_connectAttemptCounter), 10), [
                    do(pre(fld(this, f_connectAttemptCounter), i, 1)),
                    do(send(this, jm_initialize, []))], [])], [c(['JcException'], l_e, [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGERROR)]), [
                    do(send(fld(this, f_logUtil), jm_put, [cat(str(fld(this, f_SQL_CONNECTION_RETRY)), str(send(l_se, jm_getMessage, []))), this, fld(this, f_METHOD_CREATE_CONNECTION), l_e]))], [])])], none)])], none)]).

    
jmethod('JcAbSqlBasic', i, jm_initialize, [],
    [nop,
        try([
            block([
                try([
                    local(l_loader, send(scall('JcThread', jm_currentThread, []), jm_getContextClassLoader, [])),
                    local(l_jdbcDriverClass, send(l_loader, jm_loadClass, [send(send(this, jm_getDatabaseConnectionInfoInterface, []), jm_getJdbcDriver, [])])),
                    do(send(l_jdbcDriverClass, jm_newInstance, []))], [c(['JcException'], l_e, [
                    if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGERROR)]), [
                        do(send(fld(this, f_logUtil), jm_put, [cat(str(fld(this, f_LOAD_JDBC_DRIVER_FAILED_LABEL)), str(send(send(this, jm_getDatabaseConnectionInfoInterface, []), jm_getJdbcDriver, []))), this, fld(this, f_METHOD_INITIALIZE), l_e]))], [])])], none)]),
            do(send(this, jm_createConnection, []))], [c(['JcException'], l_se, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(this, f_SQL_CONNECTION_FAILED), this, fld(this, f_METHOD_INITIALIZE), l_se]))], [])])], none)]).

    
jmethod('JcAbSqlBasic', i, jm_getDatabaseConnectionInfoInterface, [],
    [nop,
        ret(fld(this, f_databaseConnectionInfoInterface))]).

    
jmethod('JcAbSqlBasic', i, jm_setDatabaseConnectionInfoInterface, [l_databaseConnectionInfoInterface],
    [nop,
        set(fld(this, f_databaseConnectionInfoInterface), l_databaseConnectionInfoInterface)]).

