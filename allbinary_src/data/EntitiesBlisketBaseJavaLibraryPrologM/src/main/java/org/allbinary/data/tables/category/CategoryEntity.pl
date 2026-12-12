% Generated Code Do Not Modify

jclass('JcCategoryEntity', 'JcAbSqlBean', ['JcCategoryEntityInterface'], [f_logUtil_CategoryEntity = null, f_tableName_CategoryEntity = null], [], 'org.allbinary.data.tables.category', class).

jmethod('JcCategoryEntity', s, jclinit, [],
    [nop,
        do(scall('JcAbSqlBean', jclinit, []))]).

    
jmethod('JcCategoryEntity', s, jnew, [l_categoryFactoryInterface],
    [ret(alloc('JcCategoryEntity', jinit_JcCategoryEntity, [l_categoryFactoryInterface], false))]).

jmethod('JcCategoryEntity', i, jinit_JcCategoryEntity, [l_categoryFactoryInterface],
    [nop,
        do(nv(this, 'JcAbSqlBean', jinit_JcAbSqlBean, [new('JcInventoryDbInitInfo', [])])),
        set(fld(this, f_logUtil_CategoryEntity), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_tableName_CategoryEntity), "categories"),
        do(send(this, jm_setTableName, [fld(this, f_tableName_CategoryEntity)]))]).

    
jmethod('JcCategoryEntity', s, jnew, [],
    [ret(alloc('JcCategoryEntity', jinit_JcCategoryEntity, [], false))]).

jmethod('JcCategoryEntity', i, jinit_JcCategoryEntity, [],
    [nop,
        do(nv(this, 'JcAbSqlBean', jinit_JcAbSqlBean, [new('JcInventoryDbInitInfo', [])])),
        set(fld(this, f_logUtil_CategoryEntity), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_tableName_CategoryEntity), "categories"),
        do(send(this, jm_setTableName, [fld(this, f_tableName_CategoryEntity)]))]).

    
jmethod('JcCategoryEntity', i, jm_insert, [l_category],
    [ret(overload(this, [jm_insert__1, jm_insert__2], [['L:JcCategory'], ['L:JcBasicArrayList']], [l_category]))]).

jmethod('JcCategoryEntity', i, jm_insert__1, [l_category],
    [nop,
        try([
            local(l_categoryVector, send(l_category, jm_toVector, [])),
            local(l_values, new('JcBasicArrayListD', [])),
            do(send(l_values, jm_add, [send(l_categoryVector, jm_get, [0])])),
            do(send(l_values, jm_add, [send(l_categoryVector, jm_get, [1])])),
            do(sup(this, 'JcAbSqlBean', jm_insert, [l_values])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_CategoryEntity), jm_putF, [fld(fld(this, f_commonStrings), f_SUCCESS), this, fld(this, f_INSERT)]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_CategoryEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, fld(this, f_INSERT), l_e]))], [])])], none)]).

    
jmethod('JcCategoryEntity', i, jm_delete, [l_value],
    [nop,
        try([
            do(sup(this, 'JcAbSqlBean', jm_deleteWhere, [fld(scall('JcCategoryData', jm_getInstance, []), f_NAME), l_value])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_CategoryEntity), jm_putF, [fld(fld(this, f_commonStrings), f_SUCCESS), this, fld(fld(this, f_commonStrings), f_delete)]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_CategoryEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, fld(fld(this, f_commonStrings), f_delete), l_e]))], [])])], none)]).

    
jmethod('JcCategoryEntity', i, jm_createTableStatement, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_CREATE_TABLE)])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_tableName_CategoryEntity)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_START)])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcCategoryData', jm_getInstance, []), f_NAME)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcCategoryData', jm_getInstance, []), f_LEVEL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_PRIMARY_KEY)])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcCategoryData', jm_getInstance, []), f_NAME)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_END)])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcCategoryEntity', i, jm_createTable, [],
    [nop,
        ret(sup(this, 'JcAbSqlBean', jm_createTable, [send(this, jm_createTableStatement, [])]))]).

    
jmethod('JcCategoryEntity', i, jm_update, [l_updatedValues],
    [nop,
        do(sup(this, 'JcAbSqlBean', jm_updateWhere, [fld(scall('JcCategoryData', jm_getInstance, []), f_NAME), send(l_updatedValues, jm_get, [fld(scall('JcCategoryData', jm_getInstance, []), f_NAME)]), l_updatedValues]))]).

    
jmethod('JcCategoryEntity', i, jm_dropTable, [],
    [nop,
        ret(sup(this, 'JcAbSqlBean', jm_dropTable, []))]).

    
jmethod('JcCategoryEntity', i, jm_insert__2, [l_values],
    [nop,
        do(sup(this, 'JcAbSqlBean', jm_insert, [l_values]))]).

