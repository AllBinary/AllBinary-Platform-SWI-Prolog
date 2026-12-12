% Generated Code Do Not Modify

jclass('JcStreetAddressesEntity', 'JcAbSqlBean', ['JcStreetAddressesEntityInterface'], [f_logUtil_StreetAddressesEntity = null, f_userName = null], [], 'org.allbinary.data.tables.user.address', class).

jmethod('JcStreetAddressesEntity', s, jclinit, [],
    [nop,
        do(scall('JcAbSqlBean', jclinit, []))]).

    
jmethod('JcStreetAddressesEntity', s, jnew, [],
    [ret(alloc('JcStreetAddressesEntity', jinit_JcStreetAddressesEntity, [], false))]).

jmethod('JcStreetAddressesEntity', i, jinit_JcStreetAddressesEntity, [],
    [nop,
        do(nv(this, 'JcAbSqlBean', jinit_JcAbSqlBean, [new('JcUserDbInitInfo', [])])),
        set(fld(this, f_logUtil_StreetAddressesEntity), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcStreetAddressesEntity', s, jnew, [l_userName],
    [ret(alloc('JcStreetAddressesEntity', jinit_JcStreetAddressesEntity, [l_userName], false))]).

jmethod('JcStreetAddressesEntity', i, jinit_JcStreetAddressesEntity, [l_userName],
    [nop,
        do(nv(this, 'JcAbSqlBean', jinit_JcAbSqlBean, [new('JcUserDbInitInfo', [])])),
        set(fld(this, f_logUtil_StreetAddressesEntity), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_userName), l_userName)]).

    
jmethod('JcStreetAddressesEntity', i, jm_remove, [l_index],
    [nop,
        try([
            local(l_whereHashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
            do(send(l_whereHashMap, jm_put, [sf('JcUserData', 'USERNAME'), fld(this, f_userName)])),
            do(send(l_whereHashMap, jm_put, [sf('JcStreetAddressData', 'ID'), send(l_index, jm_toString, [])])),
            do(sup(this, 'JcAbSqlBean', jm_deleteWhere, [l_whereHashMap])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_StreetAddressesEntity), jm_putF, [fld(fld(this, f_commonStrings), f_SUCCESS), this, "remove"]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_StreetAddressesEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "remove", l_e]))], [])])], none)]).

    
jmethod('JcStreetAddressesEntity', i, jm_add, [l_address],
    [nop,
        do(send(this, jm_add, [l_address, fld(scall('JcTableDataFactory', jm_getInstance, []), f_INTEGER_MAX_VALUE_STRING)]))]).

    
jmethod('JcStreetAddressesEntity', i, jm_add, [l_address, l_index],
    [nop,
        try([
            local(l_values, new('JcBasicArrayListD', [])),
            do(send(l_values, jm_add, [l_index])),
            do(send(l_values, jm_add, [fld(this, f_userName)])),
            do(send(l_values, jm_add, [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
            do(send(l_values, jm_add, [send(l_address, jm_getName, [])])),
            do(send(l_values, jm_add, [send(l_address, jm_getStreet, [])])),
            do(send(l_values, jm_add, [send(l_address, jm_getCity, [])])),
            do(send(l_values, jm_add, [send(l_address, jm_getState, [])])),
            do(send(l_values, jm_add, [send(l_address, jm_getCode, [])])),
            do(send(l_values, jm_add, [send(l_address, jm_getCountry, [])])),
            local(l_calendar, scall('JcCalendar', jm_getInstance, [])),
            local(l_time, rt(newString, [send(send(l_calendar, jm_getTimeInMillis, []), jm_toString, [])])),
            do(send(l_values, jm_add, [l_time])),
            do(sup(this, 'JcAbSqlBean', jm_insert, [l_values])),
            do(send(this, jm_setDefault, [send(this, jm_getLastId, [])])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_StreetAddressesEntity), jm_putF, [fld(fld(this, f_commonStrings), f_SUCCESS), this, "add"]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_StreetAddressesEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "add", l_e]))], [])])], none)]).

    
jmethod('JcStreetAddressesEntity', i, jm_update, [l_address],
    [nop,
        try([
            local(l_addressHashMap, send(l_address, jm_toHashMap, [])),
            local(l_whereKeyValuePairs, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
            do(send(l_whereKeyValuePairs, jm_put, [sf('JcStreetAddressData', 'ID'), send(l_address, jm_getId, [])])),
            do(send(l_whereKeyValuePairs, jm_put, [sf('JcUserData', 'USERNAME'), fld(this, f_userName)])),
            do(sup(this, 'JcAbSqlBean', jm_updateWhere, [l_whereKeyValuePairs, l_addressHashMap])),
            do(send(this, jm_setDefault, [send(l_address, jm_getId, [])])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_StreetAddressesEntity), jm_putF, [fld(fld(this, f_commonStrings), f_SUCCESS), this, "update"]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_StreetAddressesEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "add", l_e]))], [])])], none)]).

    
jmethod('JcStreetAddressesEntity', i, jm_getLastId, [],
    [nop,
        ret(sup(this, 'JcAbSqlBean', jm_getLargestIntegerInColumnWhere, [sf('JcStreetAddressData', 'ID'), sf('JcUserData', 'USERNAME'), fld(this, f_userName)]))]).

    
jmethod('JcStreetAddressesEntity', i, jm_get, [],
    [nop,
        try([
            local(l_streetAddressVector, new('JcBasicArrayListD', [])),
            local(l_keyAndValue, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
            do(send(l_keyAndValue, jm_put, [sf('JcUserData', 'USERNAME'), fld(this, f_userName)])),
            local(l_addressList, sup(this, 'JcAbSqlBean', jm_getRows, [l_keyAndValue])),
            local(l_size, send(l_addressList, jm_size, [])),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_addressHashMap, send(l_addressList, jm_get, [l_index])),
                local(l_streetAddress, new('JcStreetAddress', [l_addressHashMap])),
                if(ne(l_streetAddress, null), [
                    do(send(l_streetAddressVector, jm_add, [l_streetAddress]))], [])]),
            ret(l_streetAddressVector)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_StreetAddressesEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, fld(fld(this, f_commonStrings), f_GET), l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcStreetAddressesEntity', i, jm_get, [l_index],
    [nop,
        try([
            local(l_keyAndValue, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
            do(send(l_keyAndValue, jm_put, [sf('JcUserData', 'USERNAME'), fld(this, f_userName)])),
            do(send(l_keyAndValue, jm_put, [sf('JcStreetAddressData', 'ID'), send(l_index, jm_toString, [])])),
            local(l_addressHashMap, sup(this, 'JcAbSqlBean', jm_getRow, [l_keyAndValue])),
            if(ne(l_addressHashMap, null), [
                ret(new('JcStreetAddress', [l_addressHashMap]))], [
                ret(null)])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_StreetAddressesEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, fld(fld(this, f_commonStrings), f_GET), l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcStreetAddressesEntity', i, jm_getDefault, [],
    [nop,
        try([
            local(l_addressHashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
            local(l_updateKeyAndValue, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
            do(send(l_updateKeyAndValue, jm_put, [sf('JcStreetAddressData', 'DEFAULT'), sf('JcStreetAddressData', 'DEFAULT')])),
            do(send(l_updateKeyAndValue, jm_put, [sf('JcUserData', 'USERNAME'), fld(this, f_userName)])),
            set(l_addressHashMap, sup(this, 'JcAbSqlBean', jm_getRow, [l_updateKeyAndValue])),
            if(ne(l_addressHashMap, null), [
                local(l_streetAddress, new('JcStreetAddress', [l_addressHashMap])),
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                    do(send(fld(this, f_logUtil_StreetAddressesEntity), jm_putF, [fld(fld(this, f_commonStrings), f_SUCCESS), this, "getDefault"]))], []),
                ret(l_streetAddress)], [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                    do(send(fld(this, f_logUtil_StreetAddressesEntity), jm_putF, ["No Default Address Found", this, "getDefault"]))], []),
                ret(null)])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_StreetAddressesEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "getDefault", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcStreetAddressesEntity', i, jm_setDefault, [l_value],
    [nop,
        try([
            local(l_updateKeyAndValue, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
            local(l_whereKeyAndValue, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
            do(send(l_whereKeyAndValue, jm_put, [sf('JcUserData', 'USERNAME'), fld(this, f_userName)])),
            local(l_streetAddress, send(this, jm_getDefault, [])),
            if(ne(l_streetAddress, null), [
                do(send(l_updateKeyAndValue, jm_put, [sf('JcStreetAddressData', 'DEFAULT'), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
                do(send(l_whereKeyAndValue, jm_put, [sf('JcStreetAddressData', 'ID'), send(l_streetAddress, jm_getId, [])])),
                do(sup(this, 'JcAbSqlBean', jm_updateWhere, [l_whereKeyAndValue, l_updateKeyAndValue]))], []),
            do(send(l_whereKeyAndValue, jm_put, [sf('JcStreetAddressData', 'ID'), l_value])),
            do(send(l_updateKeyAndValue, jm_put, [sf('JcStreetAddressData', 'DEFAULT'), sf('JcStreetAddressData', 'DEFAULT')])),
            do(sup(this, 'JcAbSqlBean', jm_updateWhere, [l_whereKeyAndValue, l_updateKeyAndValue])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_StreetAddressesEntity), jm_putF, [fld(fld(this, f_commonStrings), f_SUCCESS), this, "setDefault"]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_StreetAddressesEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "setShippingAddress", l_e]))], [])])], none)]).

    
jmethod('JcStreetAddressesEntity', i, jm_getUserName, [],
    [nop,
        ret(fld(this, f_userName))]).

    
jmethod('JcStreetAddressesEntity', i, jm_createTableStatement, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_CREATE_TABLE)]), jm_append, [send(this, jm_getTableName, [])]), jm_append, [fld(fld(this, f_sqlStrings), f_START)]), jm_append, [sf('JcStreetAddressData', 'ID')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL)]), jm_append, [sf('JcUserData', 'USERNAME')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [sf('JcStreetAddressData', 'DEFAULT')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [sf('JcStreetAddressData', 'NAME')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [sf('JcStreetAddressData', 'STREET')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN)]), jm_append, [sf('JcStreetAddressData', 'CITY')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN)]), jm_append, [sf('JcStreetAddressData', 'STATE')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN)]), jm_append, [sf('JcStreetAddressData', 'CODE')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN)]), jm_append, [sf('JcStreetAddressData', 'COUNTRY')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN)]), jm_append, [fld(scall('JcEntryData', jm_getInstance, []), f_TIMECREATED)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)]), jm_append, [fld(fld(this, f_sqlStrings), f_PRIMARY_KEY)]), jm_append, [sf('JcStreetAddressData', 'ID')]), jm_append, [fld(fld(this, f_sqlStrings), f_END)])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcStreetAddressesEntity', i, jm_createTable, [],
    [nop,
        ret(sup(this, 'JcAbSqlBean', jm_createTable, [send(this, jm_createTableStatement, [])]))]).

    
jmethod('JcStreetAddressesEntity', i, jm_drop, [],
    [nop,
        ret(sup(this, 'JcAbSqlBean', jm_dropTable, []))]).

    
jmethod('JcStreetAddressesEntity', i, jm_dropTable, [],
    [nop,
        ret(sup(this, 'JcAbSqlBean', jm_dropTable, []))]).

