% Generated Code Do Not Modify

jclass('JcAbSqlTable', 'JcAbSqlBasic', [], [f_logUtil_AbSqlTable = null, f_tableName = null, f_METHOD_CREATED_TABLE = null, f_METHOD_DROP_TABLE = null, f_TABLE_CREATION_SUCCESS = null, f_DROPPED_SUCCESS = null], [], 'org.allbinary.logic.communication.sql', class).

jmethod('JcAbSqlTable', s, jclinit, [],
    [nop,
        do(scall('JcAbSqlBasic', jclinit, []))]).

    
jmethod('JcAbSqlTable', s, jnew, [l_databaseConnectionInfoInterface],
    [ret(alloc('JcAbSqlTable', jinit_JcAbSqlTable, [l_databaseConnectionInfoInterface], false))]).

jmethod('JcAbSqlTable', i, jinit_JcAbSqlTable, [l_databaseConnectionInfoInterface],
    [nop,
        do(nv(this, 'JcAbSqlBasic', jinit_JcAbSqlBasic, [l_databaseConnectionInfoInterface])),
        set(fld(this, f_logUtil_AbSqlTable), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_METHOD_CREATED_TABLE), "createTable()"),
        set(fld(this, f_METHOD_DROP_TABLE), "dropTable()"),
        set(fld(this, f_TABLE_CREATION_SUCCESS), "Table Creation Successful: "),
        set(fld(this, f_DROPPED_SUCCESS), " Dropped Successfully")]).

    
jmethod('JcAbSqlTable', i, jm_setTableName, [l_tableName],
    [nop,
        set(fld(this, f_tableName), l_tableName)]).

    
jmethod('JcAbSqlTable', i, jm_getTableName, [],
    [nop,
        ret(fld(this, f_tableName))]).

    
jmethod('JcAbSqlTable', i, jm_createTable, [l_data],
    [nop,
        try([
            do(send(this, jm_executeSQLStatement, [l_data])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_AbSqlTable), jm_putF, [cat(str(cat(str(cat(str(fld(this, f_TABLE_CREATION_SUCCESS)), str(fld(this, f_tableName)))), str(" with statement: "))), str(l_data)), this, fld(this, f_METHOD_CREATED_TABLE)]))], []),
            ret(cat(str(fld(this, f_tableName)), str(fld(fld(this, f_sqlStrings), f_CREATE_RETURN))))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil_AbSqlTable), jm_put, [cat(str(cat(str(cat(str("Table Creation Failed: "), str(fld(this, f_tableName)))), str(" with statement: "))), str(l_data)), this, fld(this, f_METHOD_CREATED_TABLE), l_e]))], []),
            ret(cat(str(cat(str("Failed to Create "), str(fld(this, f_tableName)))), str(" table.")))])], none)]).

    
jmethod('JcAbSqlTable', i, jm_dropTable, [],
    [nop,
        local(l_sqlStatement, cat(str(fld(fld(this, f_sqlStrings), f_DROP_TABLE)), str(fld(this, f_tableName)))),
        try([
            do(send(this, jm_executeSQLStatement, [l_sqlStatement])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_AbSqlTable), jm_putF, [cat(str(fld(this, f_SUCCESS_SQL_STATEMENT)), str(l_sqlStatement)), this, fld(this, f_METHOD_DROP_TABLE)]))], []),
            ret(cat(str(fld(this, f_tableName)), str(fld(this, f_DROPPED_SUCCESS))))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil_AbSqlTable), jm_put, [cat(str(fld(this, f_FAILED_SQL_STATEMENT)), str(l_sqlStatement)), this, fld(this, f_METHOD_DROP_TABLE), l_e]))], []),
            ret(cat(str(cat(str("Failed to Drop "), str(fld(this, f_tableName)))), str(" table.")))])], none)]).

