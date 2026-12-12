% Generated Code Do Not Modify

jclass('JcAdvertisementCampaignInternalEntity', 'JcAbSqlBean', ['JcAdvertisementCampaignInternalEntityInterface'], [f_logUtil_AdvertisementCampaignInternalEntity = null, f_tableName_AdvertisementCampaignInternalEntity = null], [], 'org.allbinary.data.tables.advertisement.campaign.internal', class).

jmethod('JcAdvertisementCampaignInternalEntity', s, jclinit, [],
    [nop,
        do(scall('JcAbSqlBean', jclinit, []))]).

    
jmethod('JcAdvertisementCampaignInternalEntity', s, jnew, [],
    [ret(alloc('JcAdvertisementCampaignInternalEntity', jinit_JcAdvertisementCampaignInternalEntity, [], false))]).

jmethod('JcAdvertisementCampaignInternalEntity', i, jinit_JcAdvertisementCampaignInternalEntity, [],
    [nop,
        do(nv(this, 'JcAbSqlBean', jinit_JcAbSqlBean, [new('JcUserDbInitInfo', [])])),
        set(fld(this, f_logUtil_AdvertisementCampaignInternalEntity), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_tableName_AdvertisementCampaignInternalEntity), "adCampaignInternal"),
        do(send(this, jm_setTableName, [fld(this, f_tableName_AdvertisementCampaignInternalEntity)]))]).

    
jmethod('JcAdvertisementCampaignInternalEntity', i, jm_delete, [l_value],
    [nop,
        try([
            do(sup(this, 'JcAbSqlBean', jm_deleteWhere, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME), l_value])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_AdvertisementCampaignInternalEntity), jm_putF, [fld(fld(this, f_commonStrings), f_SUCCESS), this, fld(fld(this, f_commonStrings), f_delete)]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_AdvertisementCampaignInternalEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, fld(fld(this, f_commonStrings), f_delete), l_e]))], [])])], none)]).

    
jmethod('JcAdvertisementCampaignInternalEntity', i, jm_getCampaignsInStore, [l_storeName],
    [nop,
        local(l_keysAndValues, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_keysAndValues, jm_put, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME), l_storeName])),
        local(l_hashMapVector, sup(this, 'JcAbSqlBean', jm_getRows, [l_keysAndValues])),
        local(l_vector, new('JcBasicArrayListD', [])),
        local(l_size, send(l_hashMapVector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_hashMap, send(l_hashMapVector, jm_get, [l_index])),
            if(ne(l_hashMap, null), [
                do(send(l_vector, jm_add, [new('JcAdvertisementCampaign', [l_hashMap])]))], [])]),
        ret(new('JcAdvertisementCampaigns', [l_vector]))]).

    
jmethod('JcAdvertisementCampaignInternalEntity', i, jm_get, [l_storeName, l_name],
    [nop,
        local(l_keysAndValues, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_keysAndValues, jm_put, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME), l_storeName])),
        do(send(l_keysAndValues, jm_put, [fld(scall('JcAdvertisementCampaignData', jm_getInstance, []), f_NAME), l_name])),
        local(l_hashMap, sup(this, 'JcAbSqlBean', jm_getRow, [l_keysAndValues])),
        if(ne(l_hashMap, null), [
            ret(new('JcAdvertisementCampaign', [l_hashMap]))], [
            ret(null)])]).

    
jmethod('JcAdvertisementCampaignInternalEntity', i, jm_update, [l_updatedValues],
    [nop,
        do(sup(this, 'JcAbSqlBean', jm_updateWhere, [fld(send(scall('JcEntryData', jm_getInstance, []), jm_getInstance, []), f_ID), send(l_updatedValues, jm_get, [fld(send(scall('JcEntryData', jm_getInstance, []), jm_getInstance, []), f_ID)]), l_updatedValues]))]).

    
jmethod('JcAdvertisementCampaignInternalEntity', i, jm_createTableStatement, [],
    [nop,
        local(l_entryData, send(scall('JcEntryData', jm_getInstance, []), jm_getInstance, [])),
        local(l_advertisementCampaignData, scall('JcAdvertisementCampaignData', jm_getInstance, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_CREATE_TABLE)])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getTableName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_START)])),
        do(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(l_stringBuffer, jm_append, [fld(l_entryData, f_ID)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)]), jm_append, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [fld(l_advertisementCampaignData, f_NAME)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [fld(l_advertisementCampaignData, f_DESCRIPTION)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [fld(l_advertisementCampaignData, f_CONFIG)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_BLOB_NOT_NULL)]), jm_append, [fld(scall('JcTimeData', jm_getInstance, []), f_START)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)]), jm_append, [fld(scall('JcTimeData', jm_getInstance, []), f_END)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)]), jm_append, [fld(l_entryData, f_TIMECREATED)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)]), jm_append, [fld(l_entryData, f_LASTMODIFIED)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)]), jm_append, [fld(fld(this, f_sqlStrings), f_PRIMARY_KEY)]), jm_append, [fld(l_entryData, f_ID)]), jm_append, [fld(fld(this, f_sqlStrings), f_END)])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcAdvertisementCampaignInternalEntity', i, jm_createTable, [],
    [nop,
        local(l_returnStr, sup(this, 'JcAbSqlBean', jm_createTable, [send(this, jm_createTableStatement, [])])),
        ret(l_returnStr)]).

    
jmethod('JcAdvertisementCampaignInternalEntity', i, jm_dropTable, [],
    [nop,
        ret(sup(this, 'JcAbSqlBean', jm_dropTable, []))]).

    
jmethod('JcAdvertisementCampaignInternalEntity', i, jm_insert, [l_values],
    [nop,
        do(sup(this, 'JcAbSqlBean', jm_insert, [l_values]))]).

