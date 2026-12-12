% Generated Code Do Not Modify

jclass('JcAbSqlBean', 'JcAbSqlRow', [], [f_logUtil_AbSqlBean = null, f_METHOD_GET_FIELD = null, f_METHOD_IS_SUBSET_OF_ENTRY = null], [], 'org.allbinary.logic.communication.sql', class).

jmethod('JcAbSqlBean', s, jclinit, [],
    [nop,
        do(scall('JcAbSqlRow', jclinit, []))]).

    
jmethod('JcAbSqlBean', s, jnew, [l_databaseConnectionInfoInterface],
    [ret(alloc('JcAbSqlBean', jinit_JcAbSqlBean, [l_databaseConnectionInfoInterface], false))]).

jmethod('JcAbSqlBean', i, jinit_JcAbSqlBean, [l_databaseConnectionInfoInterface],
    [nop,
        do(nv(this, 'JcAbSqlRow', jinit_JcAbSqlRow, [l_databaseConnectionInfoInterface])),
        set(fld(this, f_logUtil_AbSqlBean), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_METHOD_GET_FIELD), "getField"),
        set(fld(this, f_METHOD_IS_SUBSET_OF_ENTRY), "isSubsetOfEntry")]).

    
jmethod('JcAbSqlBean', i, jm_getField, [l_key, l_value, l_requestedField],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_SELECT)])),
        do(send(l_stringBuffer, jm_append, [l_requestedField])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_FROM)])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getTableName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_WHERE)])),
        do(send(l_stringBuffer, jm_append, [l_key])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_EQUAL_QUOTE)])),
        do(send(l_stringBuffer, jm_append, [l_value])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_CLOSE_QUOTE)])),
        local(l_sqlStatement, send(l_stringBuffer, jm_toString, [])),
        try([
            local(l_field, fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
            local(l_rset, send(this, jm_executeSQLStatement, [l_sqlStatement])),
            while(send(l_rset, jm_next, []), [
                set(l_field, send(l_rset, jm_getString, [l_requestedField])),
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                    do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
                    do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_SQL_STATEMENT_LABEL)])),
                    do(send(l_stringBuffer, jm_append, [l_sqlStatement])),
                    do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_FIELD_VALUE)])),
                    do(send(l_stringBuffer, jm_append, [l_field])),
                    do(send(fld(this, f_logUtil_AbSqlBean), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(this, f_METHOD_GET_FIELD)]))], []),
                ret(l_field)]),
            ret(null)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil_AbSqlBean), jm_put, [cat(str(fld(this, f_FAILED_SQL_STATEMENT)), str(l_sqlStatement)), this, fld(this, f_METHOD_GET_FIELD), l_e]))], []),
            ret(cat(str(fld(this, f_FAILED_SQL_STATEMENT)), str(l_sqlStatement)))])], none)]).

    
jmethod('JcAbSqlBean', i, jm_getField, [l_keysAndValues, l_requestedField],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_SELECT)])),
        do(send(l_stringBuffer, jm_append, [l_requestedField])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_FROM)])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getTableName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_WHERE)])),
        try([
            local(l_field, fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
            local(l_set, send(l_keysAndValues, jm_keySet, [])),
            local(l_keyArray, send(l_set, jm_toArray, [])),
            local(l_size, alen(l_keyArray)),
            local(l_key, null),
            local(l_value, null),
            for([local(l_i, 0)], cmp(lt, l_i, l_size), [do(pre(l_i, i, 1))], [
                set(l_key, idx(l_keyArray, l_i)),
                set(l_value, rt(newString, [send(l_keysAndValues, jm_get, [l_key])])),
                do(send(l_stringBuffer, jm_append, [l_key])),
                do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_EQUAL_QUOTE)])),
                do(send(l_stringBuffer, jm_append, [l_value])),
                do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_CLOSE_QUOTE)])),
                if(cmp(lt, l_i, bin(i, sub, l_size, 1)), [
                    do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_AND)]))], [])]),
            local(l_sqlStatement, send(l_stringBuffer, jm_toString, [])),
            local(l_rset, send(this, jm_executeSQLStatement, [l_sqlStatement])),
            while(send(l_rset, jm_next, []), [
                set(l_field, send(l_rset, jm_getString, [l_requestedField])),
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                    do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
                    do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_SQL_STATEMENT_LABEL)])),
                    do(send(l_stringBuffer, jm_append, [l_sqlStatement])),
                    do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_FIELD_VALUE)])),
                    do(send(l_stringBuffer, jm_append, [l_field])),
                    do(send(fld(this, f_logUtil_AbSqlBean), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(this, f_METHOD_GET_FIELD)]))], []),
                ret(l_field)]),
            ret(null)], [c(['JcException'], l_e, [
            local(l_sqlStatement, send(l_stringBuffer, jm_toString, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil_AbSqlBean), jm_put, [cat(str(fld(this, f_FAILED_SQL_STATEMENT)), str(l_sqlStatement)), this, fld(this, f_METHOD_GET_FIELD), l_e]))], []),
            ret(cat(str(fld(this, f_FAILED_SQL_STATEMENT)), str(l_sqlStatement)))])], none)]).

    
jmethod('JcAbSqlBean', i, jm_isSubsetOfEntry, [l_key, l_value, l_columnsAndValues],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_SELECT)])),
        try([
            local(l_keyArray, send(send(l_columnsAndValues, jm_keySet, []), jm_toArray, [])),
            local(l_size, alen(l_keyArray)),
            do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonSeps), f_SPACE)])),
            do(send(l_stringBuffer, jm_append, [l_key])),
            for([local(l_i, 0)], cmp(lt, l_i, l_size), [do(pre(l_i, i, 1))], [
                do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonSeps), f_SPACE)])),
                do(send(l_stringBuffer, jm_append, [send(idx(l_keyArray, l_i), jm_toString, [])]))]),
            do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_FROM)])),
            do(send(l_stringBuffer, jm_append, [send(this, jm_getTableName, [])])),
            do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_WHERE)])),
            do(send(l_stringBuffer, jm_append, [l_key])),
            do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_EQUAL_QUOTE)])),
            do(send(l_stringBuffer, jm_append, [l_value])),
            do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_CLOSE_QUOTE)])),
            local(l_sqlStatement, send(l_stringBuffer, jm_toString, [])),
            local(l_rset, send(this, jm_executeSQLStatement, [l_sqlStatement])),
            local(l_columnName, null),
            local(l_field, null),
            while(send(l_rset, jm_next, []), [
                local(l_keyArray2, send(send(l_columnsAndValues, jm_keySet, []), jm_toArray, [])),
                local(l_size2, alen(l_keyArray2)),
                for([local(l_i, 0)], cmp(lt, l_i, l_size2), [do(pre(l_i, i, 1))], [
                    set(l_columnName, send(idx(l_keyArray2, l_i), jm_toString, [])),
                    set(l_field, send(send(l_rset, jm_getObject, [l_columnName]), jm_toString, [])),
                    if(ne(send(l_field, jm_compareTo, [send(l_columnsAndValues, jm_get, [l_columnName])]), 0), [
                        ret(sf('JcGLOBALS2', 'NOTASUBSET'))], [])])]),
            if(ne(send(l_rset, jm_getRow, []), 1), [
                ret(sf('JcGLOBALS2', 'NOTASUBSET'))], [
                ret(sf('JcGLOBALS2', 'ISASUBSET'))])], [c(['JcException'], l_e, [
            local(l_sqlStatement, send(l_stringBuffer, jm_toString, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil_AbSqlBean), jm_put, [cat(str(fld(this, f_FAILED_SQL_STATEMENT)), str(l_sqlStatement)), this, fld(this, f_METHOD_IS_SUBSET_OF_ENTRY), l_e]))], []),
            ret(cat(str(fld(this, f_FAILED_SQL_STATEMENT)), str(l_sqlStatement)))])], none)]).

