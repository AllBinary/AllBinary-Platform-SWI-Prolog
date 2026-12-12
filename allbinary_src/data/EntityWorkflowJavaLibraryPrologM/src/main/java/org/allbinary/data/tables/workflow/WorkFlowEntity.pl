% Generated Code Do Not Modify

jclass('JcWorkFlowEntity', 'JcAbSqlBean', ['JcWorkFlowEntityInterface'], [f_logUtil_WorkFlowEntity = null, f_abeClientInformation = null, f_tableName_WorkFlowEntity = null, f_METHOD_GET = null, f_METHOD_UPDATE = null], [], 'org.allbinary.data.tables.workflow', class).

jmethod('JcWorkFlowEntity', s, jclinit, [],
    [nop,
        do(scall('JcAbSqlBean', jclinit, []))]).

    
jmethod('JcWorkFlowEntity', s, jnew, [],
    [ret(alloc('JcWorkFlowEntity', jinit_JcWorkFlowEntity, [], false))]).

jmethod('JcWorkFlowEntity', i, jinit_JcWorkFlowEntity, [],
    [nop,
        do(nv(this, 'JcAbSqlBean', jinit_JcAbSqlBean, [new('JcUserDbInitInfo', [])])),
        set(fld(this, f_logUtil_WorkFlowEntity), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_abeClientInformation), scall('JcServiceClientInformationInterfaceFactory', jm_getInstance, [])),
        set(fld(this, f_tableName_WorkFlowEntity), "workflows"),
        set(fld(this, f_METHOD_GET), "get()"),
        set(fld(this, f_METHOD_UPDATE), "update"),
        do(send(this, jm_setTableName, [fld(this, f_tableName_WorkFlowEntity)]))]).

    
jmethod('JcWorkFlowEntity', i, jm_insert, [l_values],
    [nop,
        try([
            do(sup(this, 'JcAbSqlBean', jm_insert, [l_values])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_WorkFlowEntity), jm_putF, [fld(fld(this, f_commonStrings), f_SUCCESS), this, fld(this, f_INSERT)]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_WorkFlowEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, fld(this, f_INSERT), l_e]))], [])])], none)]).

    
jmethod('JcWorkFlowEntity', i, jm_delete, [l_name, l_storeName],
    [nop,
        try([
            local(l_keysAndValues, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
            do(send(l_keysAndValues, jm_put, [fld(scall('JcWorkFlowData', jm_getInstance, []), f_NAME), l_name])),
            do(send(l_keysAndValues, jm_put, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME), l_storeName])),
            do(sup(this, 'JcAbSqlBean', jm_deleteWhere, [l_keysAndValues])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_WorkFlowEntity), jm_putF, [fld(fld(this, f_commonStrings), f_SUCCESS), this, fld(fld(this, f_commonStrings), f_delete)]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_WorkFlowEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, fld(fld(this, f_commonStrings), f_delete), l_e]))], [])])], none)]).

    
jmethod('JcWorkFlowEntity', i, jm_get, [l_name, l_storeName],
    [nop,
        try([
            local(l_keysAndValues, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
            do(send(l_keysAndValues, jm_put, [fld(scall('JcWorkFlowData', jm_getInstance, []), f_NAME), l_name])),
            do(send(l_keysAndValues, jm_put, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME), l_storeName])),
            local(l_hashMap, sup(this, 'JcAbSqlBean', jm_getRow, [l_keysAndValues])),
            ret(send(scall('JcDbWorkFlowFactory', jm_getInstance, []), jm_getInstance, [fld(this, f_abeClientInformation), l_hashMap]))], [c(['JcLicensingException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_WorkFlowEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, fld(this, f_METHOD_GET), l_e]))], []),
            throw(l_e)]), c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_WorkFlowEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, fld(this, f_METHOD_GET), l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcWorkFlowEntity', i, jm_get, [l_storeName],
    [nop,
        try([
            local(l_workFlowsVector, new('JcBasicArrayListD', [])),
            local(l_keysAndValues, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
            do(send(l_keysAndValues, jm_put, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME), l_storeName])),
            local(l_hashMapVector, sup(this, 'JcAbSqlBean', jm_getRows, [l_keysAndValues])),
            local(l_size, send(l_hashMapVector, jm_size, [])),
            for([local(l_i, 0)], cmp(lt, l_i, l_size), [do(pre(l_i, i, 1))], [
                local(l_workFlowHashMap, send(l_hashMapVector, jm_get, [l_i])),
                if(ne(l_workFlowHashMap, null), [
                    do(send(l_workFlowsVector, jm_add, [send(scall('JcDbWorkFlowFactory', jm_getInstance, []), jm_getInstance, [fld(this, f_abeClientInformation), l_workFlowHashMap])]))], [])]),
            ret(l_workFlowsVector)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_WorkFlowEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, fld(this, f_METHOD_GET), l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcWorkFlowEntity', i, jm_update, [l_updatedValues],
    [nop,
        try([
            local(l_wherekeysAndValues, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
            do(send(l_wherekeysAndValues, jm_put, [fld(scall('JcWorkFlowData', jm_getInstance, []), f_NAME), send(l_updatedValues, jm_get, [fld(scall('JcWorkFlowData', jm_getInstance, []), f_NAME)])])),
            do(send(l_wherekeysAndValues, jm_put, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME), send(l_updatedValues, jm_get, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME)])])),
            do(sup(this, 'JcAbSqlBean', jm_updateWhere, [l_wherekeysAndValues, l_updatedValues]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_WorkFlowEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, fld(this, f_METHOD_UPDATE), l_e]))], [])])], none)]).

    
jmethod('JcWorkFlowEntity', i, jm_createTableStatement, [],
    [nop,
        local(l_workFlowData, scall('JcWorkFlowData', jm_getInstance, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_CREATE_TABLE)]), jm_append, [fld(this, f_tableName_WorkFlowEntity)]), jm_append, [fld(fld(this, f_sqlStrings), f_START)]), jm_append, [fld(l_workFlowData, f_NAME)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [sf('JcDynamicObjectData', 'NAME')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [fld(l_workFlowData, f_DATA)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_BLOB_NOT_NULL)]), jm_append, [fld(scall('JcEntryData', jm_getInstance, []), f_TIMECREATED)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)]), jm_append, [fld(scall('JcEntryData', jm_getInstance, []), f_LASTMODIFIED)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)]), jm_append, [fld(fld(this, f_sqlStrings), f_PRIMARY_KEY)]), jm_append, [fld(l_workFlowData, f_NAME)]), jm_append, [fld(fld(this, f_sqlStrings), f_END)])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcWorkFlowEntity', i, jm_createTable, [],
    [nop,
        ret(sup(this, 'JcAbSqlBean', jm_createTable, [send(this, jm_createTableStatement, [])]))]).

    
jmethod('JcWorkFlowEntity', i, jm_dropTable, [],
    [nop,
        ret(sup(this, 'JcAbSqlBean', jm_dropTable, []))]).

