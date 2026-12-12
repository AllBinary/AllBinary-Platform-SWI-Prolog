% Generated Code Do Not Modify

jclass('JcInitSql', 'JObject', [], [f_stringUtil = null, f_commonSeps = null, f_sqlTypeStrings = null, f_sqlStrings = null, f_stdUtil = null, f_INSERT = null, f_UPDATE = null, f_databaseConnectionInfoInterface = null, f_userid = null, f_password = null, f_tableName = null, f_conn = null, f_useridAndPassword = false, f_SUCCESS_SQL_STATEMENT = null, f_FAILED_SQL_STATEMENT = null, f_INIT_SQL = null, f_commonStrings = null, f_EQUAL_QUOTE = null, f_METHOD_GET_ROW = null, f_METHOD_UPDATE_WHERE = null, f_ROW_VALUE_LABEL = null, f_NO_RESULTS_IN_RESULT_SET = null, f_INSERT_END = null], [], 'org.allbinary.business.init', class).

jmethod('JcInitSql', s, jclinit, [],
    [nop]).

    
jmethod('JcInitSql', s, jnew, [l_databaseConnectionInfoInterface],
    [ret(alloc('JcInitSql', jinit_JcInitSql, [l_databaseConnectionInfoInterface], false))]).

jmethod('JcInitSql', i, jinit_JcInitSql, [l_databaseConnectionInfoInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_stringUtil), scall('JcStringUtil', jm_getInstance, [])),
        set(fld(this, f_commonSeps), scall('JcCommonSeps', jm_getInstance, [])),
        set(fld(this, f_sqlTypeStrings), scall('JcSqlTypeStrings', jm_getInstance, [])),
        set(fld(this, f_sqlStrings), scall('JcSqlStrings', jm_getInstance, [])),
        set(fld(this, f_stdUtil), scall('JcStdUtil', jm_getInstance, [])),
        set(fld(this, f_INSERT), "insert"),
        set(fld(this, f_UPDATE), "update"),
        set(fld(this, f_SUCCESS_SQL_STATEMENT), jesc("Success\\nSQL Statement: ")),
        set(fld(this, f_FAILED_SQL_STATEMENT), jesc("Failed\\nSQL Statement: ")),
        set(fld(this, f_INIT_SQL), "InitSql"),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_EQUAL_QUOTE), jesc("=\\\"")),
        set(fld(this, f_METHOD_GET_ROW), "getRow()"),
        set(fld(this, f_METHOD_UPDATE_WHERE), "updateWhere()"),
        set(fld(this, f_ROW_VALUE_LABEL), "Row Value: "),
        set(fld(this, f_NO_RESULTS_IN_RESULT_SET), "No Results in ResultSet"),
        set(fld(this, f_INSERT_END), "')"),
        do(send(this, jm_setDatabaseConnectionInfoInterface, [l_databaseConnectionInfoInterface]))]).

    
jmethod('JcInitSql', i, jm_setTable, [l_tableName],
    [nop,
        set(fld(this, f_tableName), l_tableName)]).

    
jmethod('JcInitSql', i, jm_setDatabaseConnectionInfoInterface, [l_databaseConnectionInfoInterface],
    [nop,
        set(fld(this, f_databaseConnectionInfoInterface), l_databaseConnectionInfoInterface)]).

    
jmethod('JcInitSql', i, jm_createTable, [l_tableData],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, ["Creating Table: "])),
            do(send(l_stringBuffer, jm_append, [l_tableData])),
            do(scall('JcPreLogUtil', jm_put, [send(l_stringBuffer, jm_toString, []), fld(this, f_INIT_SQL), "createTable()"])),
            do(send(this, jm_executeSQLStatement, [l_tableData])),
            ret(true)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGERROR)]), [
                do(scall('JcPreLogUtil', jm_putOE, [fld(fld(this, f_commonStrings), f_EXCEPTION), fld(this, f_INIT_SQL), "createTable()", l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcInitSql', i, jm_dropTable, [],
    [nop,
        local(l_sqlStatement, cat(str(fld(fld(this, f_sqlStrings), f_DROP_TABLE)), str(fld(this, f_tableName)))),
        try([
            do(send(this, jm_executeSQLStatement, [l_sqlStatement])),
            ret(true)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGERROR)]), [
                do(scall('JcPreLogUtil', jm_putOE, [fld(fld(this, f_commonStrings), f_EXCEPTION), fld(this, f_INIT_SQL), "dropTables()", l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcInitSql', i, jm_getRow, [l_keysAndValues],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_SELECT_ALL_FROM)])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_tableName)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_WHERE)])),
        try([
            local(l_result, null),
            local(l_set, send(l_keysAndValues, jm_keySet, [])),
            local(l_keyArray, send(l_set, jm_toArray, [])),
            local(l_size, alen(l_keyArray)),
            for([local(l_i, 0)], cmp(lt, l_i, l_size), [do(pre(l_i, i, 1))], [
                local(l_key, idx(l_keyArray, l_i)),
                local(l_value, rt(newString, [send(l_keysAndValues, jm_get, [l_key])])),
                do(send(l_stringBuffer, jm_append, [l_key])),
                do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_EQUAL_QUOTE)])),
                do(send(l_stringBuffer, jm_append, [send(this, jm_getValue, [l_value])])),
                do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_CLOSE_QUOTE)])),
                if(cmp(lt, l_i, bin(i, sub, l_size, 1)), [
                    do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_AND)]))], [])]),
            local(l_sqlStatement, send(l_stringBuffer, jm_toString, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(scall('JcPreLogUtil', jm_put, [cat(str(fld(fld(this, f_sqlStrings), f_SQL_STATEMENT_LABEL)), str(l_sqlStatement)), fld(this, f_INIT_SQL), fld(this, f_METHOD_GET_ROW)]))], []),
            local(l_rset, send(this, jm_executeSQLStatement, [l_sqlStatement])),
            local(l_resultSetMetaData, send(l_rset, jm_getMetaData, [])),
            while(send(l_rset, jm_next, []), [
                set(l_result, send(fld(this, f_stdUtil), jm_createHashMap, [])),
                local(l_columnCount, send(l_resultSetMetaData, jm_getColumnCount, [])),
                for([local(l_index, 1)], cmp(le, l_index, l_columnCount), [do(pre(l_index, i, 1))], [
                    local(l_columnName, send(l_resultSetMetaData, jm_getColumnName, [l_index])),
                    local(l_field, send(l_rset, jm_getString, [l_columnName])),
                    do(send(l_result, jm_put, [l_columnName, l_field]))]),
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                    do(scall('JcPreLogUtil', jm_put, [cat(str(fld(this, f_ROW_VALUE_LABEL)), str(send(l_result, jm_toString, []))), fld(this, f_INIT_SQL), fld(this, f_METHOD_GET_ROW)]))], []),
                ret(l_result)]),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGERROR)]), [
                do(scall('JcPreLogUtil', jm_put, [fld(this, f_NO_RESULTS_IN_RESULT_SET), fld(this, f_INIT_SQL), fld(this, f_METHOD_GET_ROW)]))], []),
            ret(null)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGERROR)]), [
                do(scall('JcPreLogUtil', jm_putOE, [cat(str(fld(this, f_FAILED_SQL_STATEMENT)), str(l_stringBuffer)), fld(this, f_INIT_SQL), fld(this, f_METHOD_GET_ROW), l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcInitSql', i, jm_updateWhere, [l_key, l_value, l_updatedKeyValuePairs],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_UPDATE)])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_tableName)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_SET)])),
        try([
            local(l_columnArray, send(send(l_updatedKeyValuePairs, jm_keySet, []), jm_toArray, [])),
            local(l_size, alen(l_columnArray)),
            for([local(l_i, 0)], cmp(lt, l_i, l_size), [do(pre(l_i, i, 1))], [
                local(l_columnName, send(idx(l_columnArray, l_i), jm_toString, [])),
                do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonSeps), f_SPACE)])),
                do(send(l_stringBuffer, jm_append, [l_columnName])),
                do(send(l_stringBuffer, jm_append, [fld(this, f_EQUAL_QUOTE)])),
                local(l_columnValue, send(l_updatedKeyValuePairs, jm_get, [l_columnName])),
                if(eq(l_columnValue, null), [
                    set(l_columnValue, fld(fld(this, f_stringUtil), f_EMPTY_STRING))], []),
                do(send(l_stringBuffer, jm_append, [send(this, jm_getValue, [l_columnValue])])),
                do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_CLOSE_QUOTE)])),
                if(cmp(lt, l_i, bin(i, sub, l_size, 1)), [
                    do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonSeps), f_COMMA)]))], [])]),
            do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_WHERE)])),
            do(send(l_stringBuffer, jm_append, [l_key])),
            do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_EQUAL_QUOTE)])),
            do(send(l_stringBuffer, jm_append, [send(this, jm_getValue, [l_value])])),
            do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_CLOSE_QUOTE)])),
            local(l_sqlStatement, send(l_stringBuffer, jm_toString, [])),
            do(send(this, jm_executeSQLStatement, [l_sqlStatement])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(scall('JcPreLogUtil', jm_put, [cat(str(fld(this, f_SUCCESS_SQL_STATEMENT)), str(l_sqlStatement)), fld(this, f_INIT_SQL), fld(this, f_METHOD_UPDATE_WHERE)]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGERROR)]), [
                do(scall('JcPreLogUtil', jm_putOE, [cat(str(fld(this, f_FAILED_SQL_STATEMENT)), str(l_stringBuffer)), fld(this, f_INIT_SQL), fld(this, f_METHOD_UPDATE_WHERE), l_e]))], [])])], none)]).

    
jmethod('JcInitSql', i, jm_insert, [l_values],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_INSERT_INTO)])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_tableName)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_VALUES)])),
        try([
            local(l_size, send(l_values, jm_size, [])),
            for([local(l_i, 0)], cmp(lt, l_i, bin(i, sub, l_size, 1)), [do(pre(l_i, i, 1))], [
                local(l_value, send(this, jm_getValue, [send(l_values, jm_get, [l_i])])),
                do(send(l_stringBuffer, jm_append, [l_value])),
                do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_SINGLE_QUOTE_COMMA_SEP)]))]),
            local(l_value, send(this, jm_getValue, [send(l_values, jm_get, [bin(i, sub, send(l_values, jm_size, []), 1)])])),
            do(send(l_stringBuffer, jm_append, [l_value])),
            do(send(l_stringBuffer, jm_append, [fld(this, f_INSERT_END)])),
            local(l_sqlStatement, send(l_stringBuffer, jm_toString, [])),
            do(send(this, jm_executeSQLStatement, [l_sqlStatement])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(scall('JcPreLogUtil', jm_put, [cat(str(fld(this, f_SUCCESS_SQL_STATEMENT)), str(l_sqlStatement)), fld(this, f_INIT_SQL), fld(this, f_INSERT)]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGERROR)]), [
                do(scall('JcPreLogUtil', jm_putOE, [cat(str(fld(this, f_FAILED_SQL_STATEMENT)), str(send(l_stringBuffer, jm_toString, []))), fld(this, f_INIT_SQL), fld(this, f_INSERT), l_e]))], [])])], none)]).

    
jmethod('JcInitSql', i, jm_getValue, [l_value],
    [nop,
        if(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [l_value]), [
            ret(fld(fld(this, f_stringUtil), f_EMPTY_STRING))], [
            ret(l_value)])]).

    
jmethod('JcInitSql', i, jm_executeSQLStatement, [l_statement],
    [nop,
        try([
            if(eq(fld(this, f_conn), null), [
                do(send(this, jm_initialize, []))], []),
            local(l_stmt, send(fld(this, f_conn), jm_createStatement, [])),
            do(send(l_stmt, jm_execute, [l_statement])),
            local(l_rset, send(l_stmt, jm_getResultSet, [])),
            do(send(l_stmt, jm_close, [])),
            ret(l_rset)], [c(['JcSQLException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGERROR)]), [
                do(scall('JcPreLogUtil', jm_putOE, [fld(fld(this, f_commonStrings), f_EXCEPTION), fld(this, f_INIT_SQL), "executeSQLStatement()", l_e]))], []),
            throw(l_e)]), c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGERROR)]), [
                do(scall('JcPreLogUtil', jm_putOE, [fld(fld(this, f_commonStrings), f_EXCEPTION), fld(this, f_INIT_SQL), "executeSQLStatement()", l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcInitSql', i, jm_createConnection, [],
    [nop,
        try([
            if(eq(fld(this, f_useridAndPassword), true), [
                set(fld(this, f_conn), scall('JcDriverManager', jm_getConnection, [send(fld(this, f_databaseConnectionInfoInterface), jm_getUrl, []), fld(this, f_userid), fld(this, f_password)]))], [
                set(fld(this, f_conn), scall('JcDriverManager', jm_getConnection, [send(fld(this, f_databaseConnectionInfoInterface), jm_getUrl, [])]))])], [c(['JcSQLException'], l_se, [
            do(scall('JcPreLogUtil', jm_putOE, [fld(fld(this, f_commonStrings), f_EXCEPTION), fld(this, f_INIT_SQL), "createConnection()", l_se])),
            throw(l_se)])], none)]).

    
jmethod('JcInitSql', i, jm_initialize, [],
    [nop,
        try([
            try([
                local(l_jdbcDriver, send(fld(this, f_databaseConnectionInfoInterface), jm_getJdbcDriver, [])),
                do(scall('JcPreLogUtil', jm_put, [send(send(send(send(send(new('JcStringMaker', []), jm_append, ["Loading DbConnnectionInfo: "]), jm_append, [send(send(fld(this, f_databaseConnectionInfoInterface), jm_getClass, []), jm_getName, [])]), jm_append, [" Driver: "]), jm_append, [l_jdbcDriver]), jm_toString, []), fld(this, f_INIT_SQL), "initialize()"])),
                do(send(scall('JcClass', jm_forName, [l_jdbcDriver]), jm_newInstance, []))], [c(['JcException'], l_e, [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGERROR)]), [
                    do(scall('JcPreLogUtil', jm_putOE, [cat(str("LoadDriver Failed: "), str(send(fld(this, f_databaseConnectionInfoInterface), jm_getJdbcDriver, []))), fld(this, f_INIT_SQL), "initialize()", l_e]))], []),
                throw(l_e)])], none),
            if(and(eq(fld(this, f_userid), null), eq(fld(this, f_password), null)), [
                set(fld(this, f_useridAndPassword), true)], []),
            do(send(this, jm_createConnection, []))], [c(['JcException'], l_se, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGERROR)]), [
                do(scall('JcPreLogUtil', jm_putOE, [fld(fld(this, f_commonStrings), f_EXCEPTION), fld(this, f_INIT_SQL), "initialize()", l_se]))], []),
            throw(l_se)])], none)]).

    
jmethod('JcInitSql', i, jm_getDatabaseConnectionInfoInterface, [],
    [nop,
        ret(fld(this, f_databaseConnectionInfoInterface))]).

