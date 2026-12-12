% Generated Code Do Not Modify

jclass('JcTransformInfoEntity', 'JcAbSqlBean', ['JcTransformInfoEntityInterface'], [f_logUtil_TransformInfoEntity = null, f_tableName_TransformInfoEntity = null, f_abeClientInformation = null, f_transformInfoFactoryInterface = null, f_transformInfoObjectConfigAndManipulatorFactoryInterface = null, f_transformInfoObjectConfigGeneratorFactoryInterface = null], [], 'org.allbinary.data.tables.transform.info', class).

jmethod('JcTransformInfoEntity', s, jclinit, [],
    [nop,
        do(scall('JcAbSqlBean', jclinit, []))]).

    
jmethod('JcTransformInfoEntity', s, jnew, [l_transformInfoObjectConfigGeneratorFactoryInterface, l_transformInfoObjectConfigAndManipulatorFactoryInterface, l_transformInfoFactoryInterface],
    [ret(alloc('JcTransformInfoEntity', jinit_JcTransformInfoEntity, [l_transformInfoObjectConfigGeneratorFactoryInterface, l_transformInfoObjectConfigAndManipulatorFactoryInterface, l_transformInfoFactoryInterface], false))]).

jmethod('JcTransformInfoEntity', i, jinit_JcTransformInfoEntity, [l_transformInfoObjectConfigGeneratorFactoryInterface, l_transformInfoObjectConfigAndManipulatorFactoryInterface, l_transformInfoFactoryInterface],
    [nop,
        do(nv(this, 'JcAbSqlBean', jinit_JcAbSqlBean, [new('JcUserDbInitInfo', [])])),
        set(fld(this, f_logUtil_TransformInfoEntity), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_tableName_TransformInfoEntity), "transforminfo"),
        set(fld(this, f_abeClientInformation), scall('JcServiceClientInformationInterfaceFactory', jm_getInstance, [])),
        do(send(this, jm_setTableName, [fld(this, f_tableName_TransformInfoEntity)])),
        set(fld(this, f_transformInfoObjectConfigGeneratorFactoryInterface), l_transformInfoObjectConfigGeneratorFactoryInterface),
        set(fld(this, f_transformInfoObjectConfigAndManipulatorFactoryInterface), l_transformInfoObjectConfigAndManipulatorFactoryInterface),
        set(fld(this, f_transformInfoFactoryInterface), l_transformInfoFactoryInterface)]).

    
jmethod('JcTransformInfoEntity', i, jm_insert, [l_values],
    [nop,
        try([
            do(sup(this, 'JcAbSqlBean', jm_insert, [l_values])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_TransformInfoEntity), jm_putF, [fld(fld(this, f_commonStrings), f_SUCCESS), this, fld(this, f_INSERT)]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_TransformInfoEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, fld(this, f_INSERT), l_e]))], [])])], none)]).

    
jmethod('JcTransformInfoEntity', i, jm_delete, [l_value],
    [nop,
        try([
            do(sup(this, 'JcAbSqlBean', jm_deleteWhere, [fld(scall('JcTransformInfoData', jm_getInstance, []), f_NAME), l_value])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_TransformInfoEntity), jm_putF, [fld(fld(this, f_commonStrings), f_SUCCESS), this, fld(fld(this, f_commonStrings), f_delete)]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_TransformInfoEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, fld(fld(this, f_commonStrings), f_delete), l_e]))], [])])], none)]).

    
jmethod('JcTransformInfoEntity', i, jm_get, [l_name, l_propertiesHashMap, l_pageContext],
    [nop,
        local(l_transformInfoData, scall('JcTransformInfoData', jm_getInstance, [])),
        local(l_keysAndValues, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_keysAndValues, jm_put, [fld(l_transformInfoData, f_NAME), l_name])),
        local(l_hashMap, sup(this, 'JcAbSqlBean', jm_getRow, [l_keysAndValues])),
        if(ne(l_hashMap, null), [
            local(l_anyType, send(l_hashMap, jm_get, [fld(l_transformInfoData, f_OBJECTCONFIG)])),
            if(ne(l_anyType, null), [
                local(l_string, l_anyType),
                do(send(l_hashMap, jm_put, [fld(l_transformInfoData, f_OBJECTCONFIG), rt(newString, [scall('JcEncoder', jm_decode, [l_string])])]))], []),
            local(l_objectData, send(l_hashMap, jm_get, [fld(l_transformInfoData, f_DATA)])),
            if(ne(l_objectData, null), [
                local(l_string, l_objectData),
                do(send(l_hashMap, jm_put, [fld(l_transformInfoData, f_DATA), rt(newString, [scall('JcEncoder', jm_decode, [l_string])])]))], []),
            ret(send(fld(this, f_transformInfoFactoryInterface), jm_getInstance, [l_hashMap, l_propertiesHashMap, l_pageContext]))], [
            ret(null)])]).

    
jmethod('JcTransformInfoEntity', i, jm_getObjectConfigs, [l_storeName],
    [nop,
        local(l_objectConfigVector, new('JcBasicArrayListD', [])),
        local(l_objectConfigColumnVector, send(this, jm_getColumnWhere, [fld(scall('JcTransformInfoData', jm_getInstance, []), f_OBJECTCONFIG), fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME), l_storeName])),
        local(l_size, send(l_objectConfigColumnVector, jm_size, [])),
        for([local(l_i, 0)], cmp(lt, l_i, l_size), [do(pre(l_i, i, 1))], [
            local(l_objectConfigString, send(l_objectConfigColumnVector, jm_get, [l_i])),
            set(l_objectConfigString, rt(newString, [scall('JcEncoder', jm_decode, [l_objectConfigString])])),
            do(send(l_objectConfigVector, jm_add, [send(fld(this, f_transformInfoObjectConfigAndManipulatorFactoryInterface), jm_getInstance, [fld(this, f_abeClientInformation), this, scall('JcDomDocumentHelper', jm_create, [l_objectConfigString])])]))]),
        ret(l_objectConfigVector)]).

    
jmethod('JcTransformInfoEntity', i, jm_getNames, [l_storeName],
    [nop,
        local(l_viewNameVector, new('JcBasicArrayListD', [])),
        local(l_columnVector, send(this, jm_getColumnWhere, [fld(scall('JcTransformInfoData', jm_getInstance, []), f_NAME), fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME), l_storeName])),
        local(l_size, send(l_columnVector, jm_size, [])),
        for([local(l_i, 0)], cmp(lt, l_i, l_size), [do(pre(l_i, i, 1))], [
            local(l_viewNameString, send(l_columnVector, jm_get, [l_i])),
            do(send(l_viewNameVector, jm_add, [l_viewNameString]))]),
        ret(l_viewNameVector)]).

    
jmethod('JcTransformInfoEntity', i, jm_createTableStatement, [],
    [nop,
        local(l_transformInfoData, scall('JcTransformInfoData', jm_getInstance, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_CREATE_TABLE)])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_tableName_TransformInfoEntity)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_START)])),
        do(send(l_stringBuffer, jm_append, [fld(l_transformInfoData, f_NAME)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(l_transformInfoData, f_OBJECTFILENAME)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(l_transformInfoData, f_OBJECT)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_BLOB_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(l_transformInfoData, f_OBJECTCONFIGFILENAME)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(l_transformInfoData, f_OBJECTCONFIG)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_BLOB_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(l_transformInfoData, f_TEMPLATEFILENAME)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(l_transformInfoData, f_TEMPLATE)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_BLOB_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(l_transformInfoData, f_DATAFILENAME)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(l_transformInfoData, f_DATA)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_BLOB_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcEntryData', jm_getInstance, []), f_LASTMODIFIED)])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcEntryData', jm_getInstance, []), f_TIMECREATED)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_PRIMARY_KEY)])),
        do(send(l_stringBuffer, jm_append, [fld(l_transformInfoData, f_NAME)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_END)])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcTransformInfoEntity', i, jm_createTable, [],
    [nop,
        ret(sup(this, 'JcAbSqlBean', jm_createTable, [send(this, jm_createTableStatement, [])]))]).

    
jmethod('JcTransformInfoEntity', i, jm_update, [l_updatedValues],
    [nop,
        do(sup(this, 'JcAbSqlBean', jm_updateWhere, [fld(scall('JcTransformInfoData', jm_getInstance, []), f_NAME), send(l_updatedValues, jm_get, [fld(scall('JcTransformInfoData', jm_getInstance, []), f_NAME)]), l_updatedValues]))]).

    
jmethod('JcTransformInfoEntity', i, jm_dropTable, [],
    [nop,
        ret(sup(this, 'JcAbSqlBean', jm_dropTable, []))]).

