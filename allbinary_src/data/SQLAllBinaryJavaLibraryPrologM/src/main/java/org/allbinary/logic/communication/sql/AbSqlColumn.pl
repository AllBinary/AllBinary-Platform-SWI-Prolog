% Generated Code Do Not Modify

jclass('JcAbSqlColumn', 'JcAbSqlTable', [], [f_logUtil_AbSqlColumn = null, f_LARGEST_INT_VALUE_IN_COLUMN = null, f_METHOD_GET_LARGETS_INTEGER_IN_COLUMN = null, f_METHOD_GET_COLUMN = null, f_METHOD_GET_COLUMN_WHERE = null, f_INVALID_RESULT = null], [], 'org.allbinary.logic.communication.sql', class).

jmethod('JcAbSqlColumn', s, jclinit, [],
    [nop,
        do(scall('JcAbSqlTable', jclinit, []))]).

    
jmethod('JcAbSqlColumn', s, jnew, [l_databaseConnectionInfoInterface],
    [ret(alloc('JcAbSqlColumn', jinit_JcAbSqlColumn, [l_databaseConnectionInfoInterface], false))]).

jmethod('JcAbSqlColumn', i, jinit_JcAbSqlColumn, [l_databaseConnectionInfoInterface],
    [nop,
        do(nv(this, 'JcAbSqlTable', jinit_JcAbSqlTable, [l_databaseConnectionInfoInterface])),
        set(fld(this, f_logUtil_AbSqlColumn), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_LARGEST_INT_VALUE_IN_COLUMN), jesc("\\nLargest Int Value in column: ")),
        set(fld(this, f_METHOD_GET_LARGETS_INTEGER_IN_COLUMN), "getLargestIntegerInColumn"),
        set(fld(this, f_METHOD_GET_COLUMN), "getColumn"),
        set(fld(this, f_METHOD_GET_COLUMN_WHERE), "getColumnWhere"),
        set(fld(this, f_INVALID_RESULT), "-1")]).

    
jmethod('JcAbSqlColumn', i, jm_getLargestIntegerInColumnWhere, [l_columnName, l_key, l_value],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_SELECT)])),
        do(send(l_stringBuffer, jm_append, [l_columnName])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_FROM)])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getTableName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_WHERE)])),
        do(send(l_stringBuffer, jm_append, [l_key])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_EQUAL_QUOTE)])),
        do(send(l_stringBuffer, jm_append, [l_value])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_CLOSE_QUOTE)])),
        local(l_sqlStatement, send(l_stringBuffer, jm_toString, [])),
        try([
            local(l_largest, 0),
            local(l_rset, send(this, jm_executeSQLStatement, [l_sqlStatement])),
            while(send(l_rset, jm_next, []), [
                local(l_intValue, send(l_rset, jm_getInt, [l_columnName])),
                if(cmp(gt, l_intValue, l_largest), [
                    set(l_largest, l_intValue)], [])]),
            local(l_largestAsString, send(l_largest, jm_toString, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
                do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_SQL_STATEMENT_LABEL)])),
                do(send(l_stringBuffer, jm_append, [l_sqlStatement])),
                do(send(l_stringBuffer, jm_append, [fld(this, f_LARGEST_INT_VALUE_IN_COLUMN)])),
                do(send(l_stringBuffer, jm_append, [l_largestAsString])),
                do(send(fld(this, f_logUtil_AbSqlColumn), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(this, f_METHOD_GET_LARGETS_INTEGER_IN_COLUMN)]))], []),
            ret(l_largestAsString)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil_AbSqlColumn), jm_put, [cat(str(fld(this, f_FAILED_SQL_STATEMENT)), str(l_sqlStatement)), this, fld(this, f_METHOD_GET_LARGETS_INTEGER_IN_COLUMN), l_e]))], []),
            ret(fld(this, f_INVALID_RESULT))])], none)]).

    
jmethod('JcAbSqlColumn', i, jm_getColumn, [l_columnName],
    [nop,
        local(l_column, new('JcBasicArrayListD', [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_SELECT)])),
        do(send(l_stringBuffer, jm_append, [l_columnName])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_FROM)])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getTableName, [])])),
        local(l_sqlStatement, send(l_stringBuffer, jm_toString, [])),
        try([
            local(l_rset, send(this, jm_executeSQLStatement, [l_sqlStatement])),
            while(send(l_rset, jm_next, []), [
                local(l_field, send(send(l_rset, jm_getObject, [l_columnName]), jm_toString, [])),
                do(send(l_column, jm_add, [l_field]))]),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
                do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_SQL_STATEMENT_LABEL)])),
                do(send(l_stringBuffer, jm_append, [l_sqlStatement])),
                do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_COLUMN_VALUE)])),
                do(send(l_stringBuffer, jm_append, [send(l_column, jm_toString, [])])),
                do(send(fld(this, f_logUtil_AbSqlColumn), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(this, f_METHOD_GET_COLUMN)]))], []),
            ret(l_column)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil_AbSqlColumn), jm_put, [cat(str(fld(this, f_FAILED_SQL_STATEMENT)), str(l_sqlStatement)), this, fld(this, f_METHOD_GET_COLUMN), l_e]))], []),
            ret(l_column)])], none)]).

    
jmethod('JcAbSqlColumn', i, jm_getColumnWhere, [l_columnName, l_key, l_value],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_SELECT)])),
        do(send(l_stringBuffer, jm_append, [l_columnName])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_FROM)])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getTableName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_WHERE)])),
        do(send(l_stringBuffer, jm_append, [l_key])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_EQUAL_QUOTE)])),
        do(send(l_stringBuffer, jm_append, [l_value])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_CLOSE_QUOTE)])),
        local(l_sqlStatement, send(l_stringBuffer, jm_toString, [])),
        local(l_column, new('JcBasicArrayListD', [])),
        local(l_rset, null),
        local(l_field, null),
        try([
            set(l_rset, send(this, jm_executeSQLStatement, [l_sqlStatement])),
            while(send(l_rset, jm_next, []), [
                set(l_field, send(send(l_rset, jm_getObject, [l_columnName]), jm_toString, [])),
                do(send(l_column, jm_add, [l_field]))]),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
                do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_SQL_STATEMENT_LABEL)])),
                do(send(l_stringBuffer, jm_append, [l_sqlStatement])),
                do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_COLUMN_VALUE)])),
                do(send(l_stringBuffer, jm_append, [send(l_column, jm_toString, [])])),
                do(send(fld(this, f_logUtil_AbSqlColumn), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(this, f_METHOD_GET_COLUMN_WHERE)]))], []),
            ret(l_column)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil_AbSqlColumn), jm_put, [cat(str(fld(this, f_FAILED_SQL_STATEMENT)), str(l_sqlStatement)), this, fld(this, f_METHOD_GET_COLUMN_WHERE), l_e]))], []),
            ret(l_column)])], none)]).

