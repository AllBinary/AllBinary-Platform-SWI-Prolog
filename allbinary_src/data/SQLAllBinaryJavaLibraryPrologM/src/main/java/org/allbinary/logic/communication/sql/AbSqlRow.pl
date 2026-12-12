% Generated Code Do Not Modify

jclass('JcAbSqlRow', 'JcAbSqlColumn', [], [f_logUtil_AbSqlRow = null, f_EQUAL_QUOTE = null, f_ESCAPE_QUOTES = null, f_GET_ROW = null, f_METHOD_GET_ROW = null, f_METHOD_GET_ROWS = null, f_METHOD_GET_ALL_ROWS = null, f_METHOD_UPDATE_WHERE = null, f_METHOD_GET_ROWS_WHERE_BETWEEN = null, f_METHOD_DELETE_WHERE = null, f_ROW_VALUE_LABEL = null, f_ROW_VALUES_LABEL = null, f_NO_RESULTS_IN_RESULT_SET = null, f_COLUMN_NAME_LABEL = null, f_INSERT_END = null], [], 'org.allbinary.logic.communication.sql', class).

jmethod('JcAbSqlRow', s, jclinit, [],
    [nop,
        do(scall('JcAbSqlColumn', jclinit, []))]).

    
jmethod('JcAbSqlRow', s, jnew, [l_databaseConnectionInfoInterface],
    [ret(alloc('JcAbSqlRow', jinit_JcAbSqlRow, [l_databaseConnectionInfoInterface], false))]).

jmethod('JcAbSqlRow', i, jinit_JcAbSqlRow, [l_databaseConnectionInfoInterface],
    [nop,
        do(nv(this, 'JcAbSqlColumn', jinit_JcAbSqlColumn, [l_databaseConnectionInfoInterface])),
        set(fld(this, f_logUtil_AbSqlRow), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_EQUAL_QUOTE), jesc("=\\\"")),
        set(fld(this, f_ESCAPE_QUOTES), jesc("\\\\\\\"")),
        set(fld(this, f_GET_ROW), "Row Value: "),
        set(fld(this, f_METHOD_GET_ROW), "getRow()"),
        set(fld(this, f_METHOD_GET_ROWS), "getRows()"),
        set(fld(this, f_METHOD_GET_ALL_ROWS), "getAllRows()"),
        set(fld(this, f_METHOD_UPDATE_WHERE), "updateWhere()"),
        set(fld(this, f_METHOD_GET_ROWS_WHERE_BETWEEN), "getRowsWhereBetween()"),
        set(fld(this, f_METHOD_DELETE_WHERE), "deleteWhere()"),
        set(fld(this, f_ROW_VALUE_LABEL), "Row Value: "),
        set(fld(this, f_ROW_VALUES_LABEL), "Row Values: "),
        set(fld(this, f_NO_RESULTS_IN_RESULT_SET), "No Results in ResultSet"),
        set(fld(this, f_COLUMN_NAME_LABEL), "columnName: "),
        set(fld(this, f_INSERT_END), "')")]).

    
jmethod('JcAbSqlRow', i, jm_getValue, [l_value],
    [nop,
        if(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [l_value]), [
            ret(fld(fld(this, f_stringUtil), f_EMPTY_STRING))], [
            ret(l_value)])]).

    
jmethod('JcAbSqlRow', i, jm_updateWhere, [l_key, l_value, l_updatedKeyValuePairs],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_UPDATE)])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getTableName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_SET)])),
        try([
            local(l_keyArray, send(send(l_updatedKeyValuePairs, jm_keySet, []), jm_toArray, [])),
            local(l_size, alen(l_keyArray)),
            for([local(l_i, 0)], cmp(lt, l_i, l_size), [do(pre(l_i, i, 1))], [
                local(l_columnName, send(idx(l_keyArray, l_i), jm_toString, [])),
                do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonSeps), f_SPACE)])),
                do(send(l_stringBuffer, jm_append, [l_columnName])),
                do(send(l_stringBuffer, jm_append, [fld(this, f_EQUAL_QUOTE)])),
                local(l_columnValue, send(l_updatedKeyValuePairs, jm_get, [l_columnName])),
                if(eq(l_columnValue, null), [
                    set(l_columnValue, fld(fld(this, f_stringUtil), f_EMPTY_STRING))], [
                    set(l_columnValue, send(new('JcReplace', [fld(fld(this, f_sqlStrings), f_CLOSE_QUOTE), fld(this, f_ESCAPE_QUOTES)]), jm_all, [l_columnValue]))]),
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
                do(send(fld(this, f_logUtil_AbSqlRow), jm_putF, [cat(str(fld(this, f_SUCCESS_SQL_STATEMENT)), str(l_sqlStatement)), this, fld(this, f_METHOD_UPDATE_WHERE)]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil_AbSqlRow), jm_put, [bin(i, add, fld(this, f_FAILED_SQL_STATEMENT), l_stringBuffer), this, fld(this, f_METHOD_UPDATE_WHERE), l_e]))], [])])], none)]).

    
jmethod('JcAbSqlRow', i, jm_updateWhere, [l_whereKeyValuePairs, l_updatedKeyValuePairs],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_UPDATE)])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getTableName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_SET)])),
        try([
            local(l_keyArray, send(send(l_updatedKeyValuePairs, jm_keySet, []), jm_toArray, [])),
            local(l_size, alen(l_keyArray)),
            for([local(l_i, 0)], cmp(lt, l_i, l_size), [do(pre(l_i, i, 1))], [
                local(l_columnName, send(idx(l_keyArray, l_i), jm_toString, [])),
                do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonSeps), f_SPACE)])),
                do(send(l_stringBuffer, jm_append, [l_columnName])),
                do(send(l_stringBuffer, jm_append, [fld(this, f_EQUAL_QUOTE)])),
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                    do(send(fld(this, f_logUtil_AbSqlRow), jm_putF, [cat(str(fld(this, f_COLUMN_NAME_LABEL)), str(l_columnName)), this, fld(this, f_METHOD_UPDATE_WHERE)]))], []),
                local(l_columnValue, send(l_updatedKeyValuePairs, jm_get, [l_columnName])),
                if(eq(l_columnValue, null), [
                    set(l_columnValue, fld(fld(this, f_stringUtil), f_EMPTY_STRING))], [
                    set(l_columnValue, send(new('JcReplace', [fld(fld(this, f_sqlStrings), f_CLOSE_QUOTE), fld(this, f_ESCAPE_QUOTES)]), jm_all, [l_columnValue]))]),
                do(send(l_stringBuffer, jm_append, [send(this, jm_getValue, [l_columnValue])])),
                do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_CLOSE_QUOTE)])),
                if(cmp(lt, l_i, bin(i, sub, l_size, 1)), [
                    do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonSeps), f_COMMA)]))], [])]),
            do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_WHERE)])),
            local(l_set, send(l_whereKeyValuePairs, jm_keySet, [])),
            local(l_keyArray2, send(l_set, jm_toArray, [])),
            local(l_size2, alen(l_keyArray2)),
            for([local(l_i, 0)], cmp(lt, l_i, l_size2), [do(pre(l_i, i, 1))], [
                local(l_key, idx(l_keyArray2, l_i)),
                local(l_value, send(l_whereKeyValuePairs, jm_get, [l_key])),
                block([
                    do(send(l_stringBuffer, jm_append, [l_key])),
                    do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_EQUAL_QUOTE)])),
                    do(send(l_stringBuffer, jm_append, [send(this, jm_getValue, [l_value])])),
                    do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_CLOSE_QUOTE)])),
                    if(cmp(lt, l_i, bin(i, sub, l_size2, 1)), [
                        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_AND)]))], [])])]),
            local(l_sqlStatement, send(l_stringBuffer, jm_toString, [])),
            do(send(this, jm_executeSQLStatement, [l_sqlStatement])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_AbSqlRow), jm_putF, [cat(str(fld(this, f_SUCCESS_SQL_STATEMENT)), str(l_sqlStatement)), this, fld(this, f_METHOD_UPDATE_WHERE)]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil_AbSqlRow), jm_put, [bin(i, add, fld(this, f_FAILED_SQL_STATEMENT), l_stringBuffer), this, fld(this, f_METHOD_UPDATE_WHERE), l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcAbSqlRow', i, jm_deleteWhere, [l_key, l_value],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_DELETE)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_FROM)])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getTableName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_WHERE)])),
        do(send(l_stringBuffer, jm_append, [l_key])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_EQUAL_QUOTE)])),
        do(send(l_stringBuffer, jm_append, [l_value])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_CLOSE_QUOTE)])),
        try([
            local(l_sqlStatement, send(l_stringBuffer, jm_toString, [])),
            do(send(this, jm_executeSQLStatement, [l_sqlStatement])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_AbSqlRow), jm_putF, [cat(str(fld(this, f_SUCCESS_SQL_STATEMENT)), str(l_sqlStatement)), this, fld(this, f_METHOD_DELETE_WHERE)]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil_AbSqlRow), jm_put, [cat(str(fld(this, f_FAILED_SQL_STATEMENT)), str(send(l_stringBuffer, jm_toString, []))), this, fld(this, f_METHOD_DELETE_WHERE), l_e]))], [])])], none)]).

    
jmethod('JcAbSqlRow', i, jm_deleteWhere, [l_keysAndValues],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_DELETE)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_FROM)])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getTableName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_WHERE)])),
        try([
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
            do(send(this, jm_executeSQLStatement, [l_sqlStatement])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_AbSqlRow), jm_putF, [cat(str(fld(this, f_SUCCESS_SQL_STATEMENT)), str(l_sqlStatement)), this, fld(this, f_METHOD_DELETE_WHERE)]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil_AbSqlRow), jm_put, [cat(str(fld(this, f_FAILED_SQL_STATEMENT)), str(send(l_stringBuffer, jm_toString, []))), this, fld(this, f_METHOD_DELETE_WHERE), l_e]))], [])])], none)]).

    
jmethod('JcAbSqlRow', i, jm_insert, [l_values],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_INSERT_INTO)])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getTableName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_VALUES)])),
        try([
            for([local(l_i, 0)], cmp(lt, l_i, bin(i, sub, send(l_values, jm_size, []), 1)), [do(pre(l_i, i, 1))], [
                local(l_value, send(this, jm_getValue, [send(l_values, jm_get, [l_i])])),
                set(l_value, send(new('JcReplace', [fld(fld(this, f_sqlStrings), f_ESCAPE), fld(fld(this, f_sqlStrings), f_DOUBLE_ESCAPE)]), jm_all, [l_value])),
                do(send(l_stringBuffer, jm_append, [l_value])),
                do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_SINGLE_QUOTE_COMMA_SEP)]))]),
            local(l_value, send(this, jm_getValue, [send(l_values, jm_get, [bin(i, sub, send(l_values, jm_size, []), 1)])])),
            set(l_value, send(new('JcReplace', [fld(fld(this, f_sqlStrings), f_ESCAPE), fld(fld(this, f_sqlStrings), f_DOUBLE_ESCAPE)]), jm_all, [l_value])),
            do(send(l_stringBuffer, jm_append, [l_value])),
            do(send(l_stringBuffer, jm_append, [fld(this, f_INSERT_END)])),
            local(l_sqlStatement, send(l_stringBuffer, jm_toString, [])),
            do(send(this, jm_executeSQLStatement, [l_sqlStatement])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_AbSqlRow), jm_putF, [cat(str(fld(this, f_SUCCESS_SQL_STATEMENT)), str(l_sqlStatement)), this, fld(this, f_INSERT)]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil_AbSqlRow), jm_put, [cat(str(fld(this, f_FAILED_SQL_STATEMENT)), str(send(l_stringBuffer, jm_toString, []))), this, fld(this, f_INSERT), l_e]))], [])])], none)]).

    
jmethod('JcAbSqlRow', i, jm_getRow, [l_keysAndValues],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_SELECT_ALL_FROM)])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getTableName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_WHERE)])),
        try([
            local(l_result, null),
            local(l_set, send(l_keysAndValues, jm_keySet, [])),
            local(l_keyArray, send(l_set, jm_toArray, [])),
            local(l_size, alen(l_keyArray)),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_key, idx(l_keyArray, l_index)),
                local(l_value, rt(newString, [send(l_keysAndValues, jm_get, [l_key])])),
                do(send(l_stringBuffer, jm_append, [l_key])),
                do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_EQUAL_QUOTE)])),
                do(send(l_stringBuffer, jm_append, [send(this, jm_getValue, [l_value])])),
                do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_CLOSE_QUOTE)])),
                if(cmp(lt, l_index, bin(i, sub, l_size, 1)), [
                    do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_AND)]))], [])]),
            local(l_sqlStatement, send(l_stringBuffer, jm_toString, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_AbSqlRow), jm_putF, [cat(str(fld(fld(this, f_sqlStrings), f_SQL_STATEMENT_LABEL)), str(l_sqlStatement)), this, fld(this, f_METHOD_GET_ROW)]))], []),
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
                    do(send(fld(this, f_logUtil_AbSqlRow), jm_putF, [cat(str(fld(this, f_ROW_VALUE_LABEL)), str(send(l_result, jm_toString, []))), this, fld(this, f_METHOD_GET_ROW)]))], []),
                ret(l_result)]),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil_AbSqlRow), jm_putF, [fld(this, f_NO_RESULTS_IN_RESULT_SET), this, fld(this, f_METHOD_GET_ROW)]))], []),
            ret(null)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil_AbSqlRow), jm_put, [bin(i, add, fld(this, f_FAILED_SQL_STATEMENT), l_stringBuffer), this, fld(this, f_METHOD_GET_ROW), l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcAbSqlRow', i, jm_getRows, [l_keysAndValues],
    [nop,
        ret(send(this, jm_getRows, [l_keysAndValues, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]))]).

    
jmethod('JcAbSqlRow', i, jm_getRows, [l_keysAndValues, l_more],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_SELECT_ALL_FROM)])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getTableName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_WHERE)])),
        try([
            local(l_rows, new('JcBasicArrayListD', [])),
            local(l_set, send(l_keysAndValues, jm_keySet, [])),
            local(l_keyArray, send(l_set, jm_toArray, [])),
            local(l_size, alen(l_keyArray)),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_key, idx(l_keyArray, l_index)),
                local(l_value, rt(newString, [send(l_keysAndValues, jm_get, [l_key])])),
                do(send(l_stringBuffer, jm_append, [l_key])),
                do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_EQUAL_QUOTE)])),
                do(send(l_stringBuffer, jm_append, [send(this, jm_getValue, [l_value])])),
                do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_CLOSE_QUOTE)])),
                if(cmp(lt, l_index, bin(i, sub, l_size, 1)), [
                    do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_AND)]))], [])]),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_AbSqlRow), jm_putF, [cat(str(fld(fld(this, f_sqlStrings), f_SQL_STATEMENT_LABEL)), str(l_stringBuffer)), this, fld(this, f_METHOD_GET_ROWS)]))], []),
            do(send(l_stringBuffer, jm_append, [l_more])),
            local(l_sqlStatement, send(l_stringBuffer, jm_toString, [])),
            local(l_rset, send(this, jm_executeSQLStatement, [l_sqlStatement])),
            local(l_resultSetMetaData, send(l_rset, jm_getMetaData, [])),
            while(send(l_rset, jm_next, []), [
                local(l_result, send(fld(this, f_stdUtil), jm_createHashMap, [])),
                local(l_columnCount, send(l_resultSetMetaData, jm_getColumnCount, [])),
                for([local(l_index, 1)], cmp(le, l_index, l_columnCount), [do(pre(l_index, i, 1))], [
                    local(l_columnName, send(l_resultSetMetaData, jm_getColumnName, [l_index])),
                    local(l_field, send(l_rset, jm_getString, [l_columnName])),
                    do(send(l_result, jm_put, [l_columnName, l_field]))]),
                local(l_resultAsString, send(l_result, jm_toString, [])),
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                    do(send(fld(this, f_logUtil_AbSqlRow), jm_putF, [cat(str(fld(this, f_GET_ROW)), str(l_resultAsString)), this, fld(this, f_METHOD_GET_ROWS)]))], []),
                do(send(l_rows, jm_add, [l_result]))]),
            ret(l_rows)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil_AbSqlRow), jm_put, [bin(i, add, fld(this, f_FAILED_SQL_STATEMENT), l_stringBuffer), this, fld(this, f_METHOD_GET_ROWS), l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcAbSqlRow', i, jm_getAllRows, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_SELECT_ALL_FROM)])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getTableName, [])])),
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_AbSqlRow), jm_putF, [cat(str(fld(fld(this, f_sqlStrings), f_SQL_STATEMENT_LABEL)), str(l_stringBuffer)), this, fld(this, f_METHOD_GET_ALL_ROWS)]))], []),
            local(l_rows, new('JcBasicArrayListD', [])),
            local(l_sqlStatement, send(l_stringBuffer, jm_toString, [])),
            local(l_rset, send(this, jm_executeSQLStatement, [l_sqlStatement])),
            local(l_resultSetMetaData, send(l_rset, jm_getMetaData, [])),
            while(send(l_rset, jm_next, []), [
                local(l_result, send(fld(this, f_stdUtil), jm_createHashMap, [])),
                local(l_columnCount, send(l_resultSetMetaData, jm_getColumnCount, [])),
                for([local(l_index, 1)], cmp(le, l_index, l_columnCount), [do(pre(l_index, i, 1))], [
                    local(l_columnName, send(l_resultSetMetaData, jm_getColumnName, [l_index])),
                    local(l_field, send(l_rset, jm_getString, [l_columnName])),
                    do(send(l_result, jm_put, [l_columnName, l_field]))]),
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                    do(send(fld(this, f_logUtil_AbSqlRow), jm_putF, [cat(str(fld(this, f_ROW_VALUES_LABEL)), str(send(l_result, jm_toString, []))), this, fld(this, f_METHOD_GET_ALL_ROWS)]))], []),
                do(send(l_rows, jm_add, [l_result]))]),
            ret(l_rows)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil_AbSqlRow), jm_put, [bin(i, add, fld(this, f_FAILED_SQL_STATEMENT), l_stringBuffer), this, fld(this, f_METHOD_GET_ALL_ROWS), l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcAbSqlRow', i, jm_getRowsWhereBetween, [l_whereKeyValuePairs, l_betweenColumn, l_smallest, l_largest],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_SELECT_ALL_FROM)])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getTableName, [])])),
        try([
            local(l_rows, new('JcBasicArrayListD', [])),
            do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_WHERE)])),
            local(l_set, send(l_whereKeyValuePairs, jm_keySet, [])),
            local(l_key, null),
            local(l_value, null),
            local(l_keyArray, send(l_set, jm_toArray, [])),
            local(l_size, alen(l_keyArray)),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                set(l_key, idx(l_keyArray, l_index)),
                set(l_value, send(l_whereKeyValuePairs, jm_get, [l_key])),
                do(send(l_stringBuffer, jm_append, [l_key])),
                do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_EQUAL_QUOTE)])),
                do(send(l_stringBuffer, jm_append, [send(this, jm_getValue, [l_value])])),
                do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_CLOSE_QUOTE)])),
                do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_AND)]))]),
            do(send(l_stringBuffer, jm_append, [l_betweenColumn])),
            do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_MORE_THAN_QUOTE)])),
            do(send(l_stringBuffer, jm_append, [l_smallest])),
            do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_CLOSE_QUOTE)])),
            do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_AND)])),
            do(send(l_stringBuffer, jm_append, [l_betweenColumn])),
            do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_LESS_THAN_QUOTE)])),
            do(send(l_stringBuffer, jm_append, [l_largest])),
            do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_CLOSE_QUOTE)])),
            local(l_sqlStatement, send(l_stringBuffer, jm_toString, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_AbSqlRow), jm_putF, [cat(str(fld(fld(this, f_sqlStrings), f_SQL_STATEMENT_LABEL)), str(l_sqlStatement)), this, fld(this, f_METHOD_GET_ROWS_WHERE_BETWEEN)]))], []),
            local(l_rset, send(this, jm_executeSQLStatement, [l_sqlStatement])),
            local(l_resultSetMetaData, send(l_rset, jm_getMetaData, [])),
            local(l_result, null),
            local(l_columnNames, null),
            local(l_columnCount, 0),
            local(l_columnName, null),
            local(l_field, null),
            while(send(l_rset, jm_next, []), [
                set(l_result, send(fld(this, f_stdUtil), jm_createHashMap, [])),
                set(l_columnNames, new('JcBasicArrayListD', [])),
                set(l_columnCount, send(l_resultSetMetaData, jm_getColumnCount, [])),
                for([local(l_index, 1)], cmp(le, l_index, l_columnCount), [do(pre(l_index, i, 1))], [
                    set(l_columnName, send(l_resultSetMetaData, jm_getColumnName, [l_index])),
                    set(l_field, send(l_rset, jm_getString, [l_columnName])),
                    do(send(l_result, jm_put, [l_columnName, l_field]))]),
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                    do(send(fld(this, f_logUtil_AbSqlRow), jm_putF, [cat(str(fld(this, f_ROW_VALUE_LABEL)), str(send(l_result, jm_toString, []))), this, fld(this, f_METHOD_GET_ROWS_WHERE_BETWEEN)]))], []),
                do(send(l_rows, jm_add, [l_result]))]),
            ret(l_rows)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil_AbSqlRow), jm_put, [bin(i, add, fld(this, f_FAILED_SQL_STATEMENT), l_stringBuffer), this, fld(this, f_METHOD_GET_ROWS_WHERE_BETWEEN), l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcAbSqlRow', i, jm_getRowsWhereBetween, [l_betweenColumn, l_smallest, l_largest],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_SELECT_ALL_FROM)])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getTableName, [])])),
        try([
            local(l_rows, new('JcBasicArrayListD', [])),
            do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_WHERE)])),
            do(send(l_stringBuffer, jm_append, [l_betweenColumn])),
            do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_MORE_THAN_QUOTE)])),
            do(send(l_stringBuffer, jm_append, [l_smallest])),
            do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_CLOSE_QUOTE)])),
            do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_AND)])),
            do(send(l_stringBuffer, jm_append, [l_betweenColumn])),
            do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_LESS_THAN_QUOTE)])),
            do(send(l_stringBuffer, jm_append, [l_largest])),
            do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_CLOSE_QUOTE)])),
            local(l_sqlStatement, send(l_stringBuffer, jm_toString, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_AbSqlRow), jm_putF, [cat(str(fld(fld(this, f_sqlStrings), f_SQL_STATEMENT_LABEL)), str(l_sqlStatement)), this, fld(this, f_METHOD_GET_ROWS_WHERE_BETWEEN)]))], []),
            local(l_rset, send(this, jm_executeSQLStatement, [l_sqlStatement])),
            local(l_resultSetMetaData, send(l_rset, jm_getMetaData, [])),
            local(l_columnName, null),
            local(l_field, null),
            local(l_result, null),
            local(l_columnNames, null),
            local(l_columnCount, 0),
            while(send(l_rset, jm_next, []), [
                set(l_result, send(fld(this, f_stdUtil), jm_createHashMap, [])),
                set(l_columnNames, new('JcBasicArrayListD', [])),
                set(l_columnCount, send(l_resultSetMetaData, jm_getColumnCount, [])),
                for([local(l_index, 1)], cmp(le, l_index, l_columnCount), [do(pre(l_index, i, 1))], [
                    set(l_columnName, send(l_resultSetMetaData, jm_getColumnName, [l_index])),
                    set(l_field, send(l_rset, jm_getString, [l_columnName])),
                    do(send(l_result, jm_put, [l_columnName, l_field]))]),
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                    do(send(fld(this, f_logUtil_AbSqlRow), jm_putF, [cat(str(fld(this, f_ROW_VALUE_LABEL)), str(send(l_result, jm_toString, []))), this, fld(this, f_METHOD_GET_ROWS_WHERE_BETWEEN)]))], []),
                do(send(l_rows, jm_add, [l_result]))]),
            ret(l_rows)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil_AbSqlRow), jm_put, [bin(i, add, fld(this, f_FAILED_SQL_STATEMENT), l_stringBuffer), this, fld(this, f_METHOD_GET_ROWS_WHERE_BETWEEN), l_e]))], []),
            ret(null)])], none)]).

