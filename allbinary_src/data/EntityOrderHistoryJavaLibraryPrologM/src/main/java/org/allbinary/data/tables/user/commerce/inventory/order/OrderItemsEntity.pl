% Generated Code Do Not Modify

jclass('JcOrderItemsEntity', 'JcAbSqlBean', ['JcOrderItemsEntityInterface'], [f_logUtil_OrderItemsEntity = null, f_basicItemData = null, f_tableName_OrderItemsEntity = null], [], 'org.allbinary.data.tables.user.commerce.inventory.order', class).

jmethod('JcOrderItemsEntity', s, jclinit, [],
    [nop,
        do(scall('JcAbSqlBean', jclinit, []))]).

    
jmethod('JcOrderItemsEntity', s, jnew, [],
    [ret(alloc('JcOrderItemsEntity', jinit_JcOrderItemsEntity, [], false))]).

jmethod('JcOrderItemsEntity', i, jinit_JcOrderItemsEntity, [],
    [nop,
        do(nv(this, 'JcAbSqlBean', jinit_JcAbSqlBean, [new('JcHistoryDbInitInfo', [])])),
        set(fld(this, f_logUtil_OrderItemsEntity), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_basicItemData), scall('JcBasicItemData', jm_getInstance, [])),
        set(fld(this, f_tableName_OrderItemsEntity), "orderitems"),
        do(send(this, jm_setTableName, [fld(this, f_tableName_OrderItemsEntity)]))]).

    
jmethod('JcOrderItemsEntity', i, jm_insert, [l_userName, l_order],
    [nop,
        local(l_vector, new('JcBasicArrayListD', [])),
        try([
            local(l_basket, send(l_order, jm_getBasket, [])),
            local(l_items, send(l_basket, jm_getIds, [])),
            local(l_ZERO_STRING, fld(scall('JcTableDataFactory', jm_getInstance, []), f_ZERO_STRING)),
            local(l_EMPTY_STRING, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
            local(l_inventoryEntity, send(scall('JcInventoryEntityFactory', jm_getInstance, []), jm_getInventoryEntityInstance, [])),
            local(l_itemsArray, send(l_items, jm_toArray, [])),
            local(l_itemsSize, alen(l_itemsArray)),
            for([local(l_i, 0)], cmp(lt, l_i, l_itemsSize), [do(pre(l_i, i, 1))], [
                local(l_item, idx(l_itemsArray, l_i)),
                local(l_itemInterface, send(l_inventoryEntity, jm_getItem, [l_item])),
                set(l_vector, new('JcBasicArrayListD', [])),
                do(send(l_vector, jm_add, [send(new('JcOrderItemIdGenerator', []), jm_getNext, [])])),
                do(send(l_vector, jm_add, [send(l_order, jm_getId, [])])),
                do(send(l_vector, jm_add, [fld(scall('JcTableDataFactory', jm_getInstance, []), f_INTEGER_MAX_VALUE_STRING)])),
                do(send(l_vector, jm_add, [l_userName])),
                do(send(l_vector, jm_add, [send(l_order, jm_getStoreName, [])])),
                do(send(l_vector, jm_add, [send(l_itemInterface, jm_getId, [])])),
                do(send(l_vector, jm_add, [send(send(l_basket, jm_getNumberOf, [l_item]), jm_toString, [])])),
                do(send(l_vector, jm_add, [send(l_itemInterface, jm_getNewOrUsed, [])])),
                do(send(l_vector, jm_add, [send(l_itemInterface, jm_getSummary, [])])),
                do(send(l_vector, jm_add, [send(l_itemInterface, jm_getDistributor, [])])),
                do(send(l_vector, jm_add, [send(l_itemInterface, jm_getIdUsedByDistributor, [])])),
                do(send(l_vector, jm_add, [send(l_itemInterface, jm_getProducedBy, [])])),
                do(send(l_vector, jm_add, [send(l_itemInterface, jm_getProductionDate, [])])),
                do(send(l_vector, jm_add, [send(l_itemInterface, jm_getStartProductionDate, [])])),
                do(send(l_vector, jm_add, [send(l_itemInterface, jm_getDescription, [])])),
                do(send(l_vector, jm_add, [send(l_itemInterface, jm_getKeywords, [])])),
                do(send(l_vector, jm_add, [send(l_itemInterface, jm_getCategory, [])])),
                do(send(l_vector, jm_add, [send(l_itemInterface, jm_getType, [])])),
                do(send(l_vector, jm_add, [send(l_itemInterface, jm_getSmallImage, [])])),
                do(send(l_vector, jm_add, [send(l_itemInterface, jm_getMediumImage, [])])),
                do(send(l_vector, jm_add, [send(l_itemInterface, jm_getLargeImage, [])])),
                do(send(l_vector, jm_add, [send(l_itemInterface, jm_getWeight, [])])),
                do(send(l_vector, jm_add, [send(send(l_itemInterface, jm_getPrice, []), jm_toString, [])])),
                do(send(l_vector, jm_add, [send(l_itemInterface, jm_getComment, [])])),
                do(send(l_vector, jm_add, [send(l_itemInterface, jm_getCustoms, [])])),
                do(send(l_vector, jm_add, [send(l_itemInterface, jm_getDownloads, [])])),
                do(send(l_vector, jm_add, [l_EMPTY_STRING])),
                do(send(l_vector, jm_add, [l_EMPTY_STRING])),
                do(send(l_vector, jm_add, [l_EMPTY_STRING])),
                do(send(l_vector, jm_add, [l_EMPTY_STRING])),
                do(send(l_vector, jm_add, [l_EMPTY_STRING])),
                do(send(l_vector, jm_add, [l_EMPTY_STRING])),
                do(send(l_vector, jm_add, [l_EMPTY_STRING])),
                do(send(l_vector, jm_add, [l_EMPTY_STRING])),
                do(send(l_vector, jm_add, [l_EMPTY_STRING])),
                do(send(l_vector, jm_add, [l_EMPTY_STRING])),
                do(send(l_vector, jm_add, [l_EMPTY_STRING])),
                do(send(l_vector, jm_add, [l_EMPTY_STRING])),
                do(send(l_vector, jm_add, [l_EMPTY_STRING])),
                do(send(l_vector, jm_add, [l_ZERO_STRING])),
                do(send(l_vector, jm_add, [l_ZERO_STRING])),
                do(send(l_vector, jm_add, [l_ZERO_STRING])),
                do(send(l_vector, jm_add, [l_ZERO_STRING])),
                do(send(this, jm_insert, [l_vector]))]),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_OrderItemsEntity), jm_putF, [cat(str("Command Success Added: "), str(send(l_items, jm_size, []))), this, fld(this, f_INSERT)]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_OrderItemsEntity), jm_put, [cat(str("Command Failed: "), str(send(l_vector, jm_toString, []))), this, fld(this, f_INSERT), l_e]))], [])])], none)]).

    
jmethod('JcOrderItemsEntity', i, jm_setStatus, [l_orderId, l_groupId, l_status],
    [nop,
        try([
            local(l_whereHashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
            local(l_updateHashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
            do(send(l_whereHashMap, jm_put, [sf('JcOrderData', 'ID'), l_orderId])),
            do(send(l_whereHashMap, jm_put, [sf('JcShippingMethodData', 'GROUP'), l_groupId])),
            do(send(l_updateHashMap, jm_put, [sf('JcOrderHistoryData', 'STATUS'), l_status])),
            do(sup(this, 'JcAbSqlBean', jm_updateWhere, [l_whereHashMap, l_updateHashMap]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_OrderItemsEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "setStatus", l_e]))], [])])], none)]).

    
jmethod('JcOrderItemsEntity', i, jm_isEverythingShipped, [l_orderId],
    [nop,
        try([
            local(l_itemStatusVector, sup(this, 'JcAbSqlBean', jm_getColumnWhere, [sf('JcOrderHistoryData', 'STATUS'), sf('JcOrderData', 'ID'), l_orderId])),
            local(l_size, send(l_itemStatusVector, jm_size, [])),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_status, send(l_itemStatusVector, jm_get, [l_index])),
                if(ne(send(l_status, jm_compareTo, [sf('JcOrderHistoryData', 'SHIPPED')]), 0), [
                    ret(false)], [])]),
            ret(true)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_OrderItemsEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "isEverythingShipped", l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcOrderItemsEntity', i, jm_getBasketReview, [l_orderId],
    [nop,
        try([
            local(l_basketReview, new('JcBasketReview', [])),
            local(l_keyValues, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
            do(send(l_keyValues, jm_put, [sf('JcOrderData', 'ID'), l_orderId])),
            local(l_items, sup(this, 'JcAbSqlBean', jm_getRows, [l_keyValues])),
            local(l_entryData, scall('JcEntryData', jm_getInstance, [])),
            if(and(ne(l_items, null), cmp(gt, send(l_items, jm_size, []), 0)), [
                local(l_EMPTY_STRING, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
                local(l_itemsArray, send(l_items, jm_toArray, [])),
                local(l_itemsSize, alen(l_itemsArray)),
                for([local(l_i, 0)], cmp(lt, l_i, l_itemsSize), [do(pre(l_i, i, 1))], [
                    local(l_itemHashMap, idx(l_itemsArray, l_i)),
                    do(send(l_itemHashMap, jm_put, [fld(fld(this, f_basicItemData), f_INBASKETS), l_EMPTY_STRING])),
                    do(send(l_itemHashMap, jm_put, [fld(l_entryData, f_ENABLE), l_EMPTY_STRING])),
                    do(send(l_itemHashMap, jm_put, [fld(l_entryData, f_TIMECREATED), l_EMPTY_STRING])),
                    do(send(l_itemHashMap, jm_put, [fld(l_entryData, f_LASTMODIFIED), l_EMPTY_STRING])),
                    do(send(l_itemHashMap, jm_put, [fld(fld(this, f_basicItemData), f_GROUPS), l_EMPTY_STRING])),
                    do(send(l_itemHashMap, jm_put, [fld(fld(this, f_basicItemData), f_OPTIONS), l_EMPTY_STRING])),
                    do(send(l_itemHashMap, jm_put, [fld(fld(this, f_basicItemData), f_PERMISSIONS), l_EMPTY_STRING])),
                    do(send(l_itemHashMap, jm_put, [fld(fld(this, f_basicItemData), f_SPECIALS), l_EMPTY_STRING])),
                    local(l_item, new('JcItem', [l_itemHashMap])),
                    do(send(l_basketReview, jm_addItem, [l_item]))]),
                ret(l_basketReview)], [
                ret(null)])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_OrderItemsEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "getBasketReview", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcOrderItemsEntity', i, jm_createTableStatement, [],
    [nop,
        local(l_entryData, scall('JcEntryData', jm_getInstance, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["CREATE TABLE "])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_tableName_OrderItemsEntity)])),
        do(send(l_stringBuffer, jm_append, [" ("])),
        do(send(l_stringBuffer, jm_append, [fld(l_entryData, f_ID)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [sf('JcOrderData', 'ID')])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [sf('JcShippingMethodData', 'GROUP')])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [sf('JcUserData', 'USERNAME')])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_ID)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_NUMBER)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_NEWORUSED)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_SUMMARY)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_DISTRIBUTOR)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_IDUSEDBYDISTRIBUTOR)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_PRODUCEDBY)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_PRODUCTIONDATE)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_STARTPRODUCTIONDATE)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_DESCRIPTION)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_BLOB_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_KEYWORDS)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_CATEGORY)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_TYPE)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_SMALLIMAGE)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_MEDIUMIMAGE)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_LARGEIMAGE)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_WEIGHT)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_PRICE)])),
        do(send(l_stringBuffer, jm_append, [" VARCHAR(20) NOT NULL,"])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_COMMENT)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_BLOB_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_CUSTOMS)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_DOWNLOADS)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [sf('JcShippingMethodData', 'COST')])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [sf('JcOrderHistoryData', 'TAX')])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [sf('JcShippingAddressData', 'NAME')])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [sf('JcShippingAddressData', 'STREET')])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [sf('JcShippingAddressData', 'CITY')])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [sf('JcShippingAddressData', 'STATE')])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [sf('JcShippingAddressData', 'CODE')])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [sf('JcShippingAddressData', 'COUNTRY')])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [sf('JcShippingMethodData', 'NAME')])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(l_entryData, f_SPECIAL)])),
        do(send(l_stringBuffer, jm_append, [" VARCHAR(255) ,"])),
        do(send(l_stringBuffer, jm_append, [sf('JcOrderHistoryData', 'STATUS')])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [sf('JcOrderHistoryData', 'CANCELINFO')])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [sf('JcOrderHistoryData', 'CANCELTYPE')])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [sf('JcOrderHistoryData', 'SHIPPEDDATE')])),
        do(send(l_stringBuffer, jm_append, [" BIGINT(19) UNSIGNED ,"])),
        do(send(l_stringBuffer, jm_append, [sf('JcOrderHistoryData', 'ORDERDATE')])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [sf('JcOrderHistoryData', 'TRANSDATE')])),
        do(send(l_stringBuffer, jm_append, [" BIGINT(19) UNSIGNED ,"])),
        do(send(l_stringBuffer, jm_append, [sf('JcOrderHistoryData', 'CANCELDATE')])),
        do(send(l_stringBuffer, jm_append, [" BIGINT(19) UNSIGNED ,"])),
        do(send(l_stringBuffer, jm_append, ["PRIMARY KEY("])),
        do(send(l_stringBuffer, jm_append, [fld(l_entryData, f_ID)])),
        do(send(l_stringBuffer, jm_append, [") )"])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcOrderItemsEntity', i, jm_createTable, [],
    [nop,
        ret(sup(this, 'JcAbSqlBean', jm_createTable, [send(this, jm_createTableStatement, [])]))]).

    
jmethod('JcOrderItemsEntity', i, jm_dropTable, [],
    [nop,
        ret(sup(this, 'JcAbSqlBean', jm_dropTable, []))]).

    
jmethod('JcOrderItemsEntity', i, jm_insert, [l_values],
    [nop,
        do(sup(this, 'JcAbSqlBean', jm_insert, [l_values]))]).

