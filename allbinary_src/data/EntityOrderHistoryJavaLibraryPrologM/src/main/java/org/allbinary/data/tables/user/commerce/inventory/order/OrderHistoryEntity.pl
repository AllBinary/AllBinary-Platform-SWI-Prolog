% Generated Code Do Not Modify

jclass('JcOrderHistoryEntity', 'JcAbSqlBean', ['JcOrderHistoryEntityInterface'], [f_logUtil_OrderHistoryEntity = null, f_tableName_OrderHistoryEntity = null], [], 'org.allbinary.data.tables.user.commerce.inventory.order', class).

jmethod('JcOrderHistoryEntity', s, jclinit, [],
    [nop,
        do(scall('JcAbSqlBean', jclinit, []))]).

    
jmethod('JcOrderHistoryEntity', s, jnew, [],
    [ret(alloc('JcOrderHistoryEntity', jinit_JcOrderHistoryEntity, [], false))]).

jmethod('JcOrderHistoryEntity', i, jinit_JcOrderHistoryEntity, [],
    [nop,
        do(nv(this, 'JcAbSqlBean', jinit_JcAbSqlBean, [new('JcHistoryDbInitInfo', [])])),
        set(fld(this, f_logUtil_OrderHistoryEntity), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_tableName_OrderHistoryEntity), "orderhistory"),
        do(send(this, jm_setTableName, [fld(this, f_tableName_OrderHistoryEntity)]))]).

    
jmethod('JcOrderHistoryEntity', i, jm_insert, [l_userName, l_order],
    [nop,
        local(l_vector, new('JcBasicArrayListD', [])),
        try([
            local(l_paymentInterface, send(new('JcPaymentEntity', []), jm_getDefault, [l_userName])),
            local(l_billingAddress, send(new('JcBillingAddressesEntity', [l_userName]), jm_getDefault, [])),
            local(l_shippingAddress, send(new('JcShippingAddressesEntity', [l_userName]), jm_getDefault, [])),
            local(l_abeClientInformation, scall('JcServiceClientInformationInterfaceFactory', jm_getInstance, [])),
            local(l_storeFrontInterface, scall('JcStoreFrontFactory', jm_getInstance, [send(l_order, jm_getStoreName, [])])),
            local(l_shippingInterface, send(new('JcShippingMethods', [l_abeClientInformation, l_storeFrontInterface]), jm_getShippingInterface, [send(l_order, jm_getShippingMethod, [])])),
            local(l_shippingCost, send(l_shippingInterface, jm_getCost, [l_order])),
            local(l_basketInterface, send(l_order, jm_getBasket, [])),
            local(l_subTotal, send(l_basketInterface, jm_getSubTotal, [])),
            local(l_taxRate, send(send(scall('JcTaxFactory', jm_getInstance, []), jm_getInstance, [l_abeClientInformation, l_storeFrontInterface]), jm_getTaxRate, [l_shippingAddress, l_storeFrontInterface])),
            local(l_tax, new('JcMoney', [])),
            local(l_total, new('JcMoney', [])),
            do(send(l_total, jm_add, [send(l_shippingCost, jm_toString, [])])),
            do(send(l_total, jm_add, [send(l_subTotal, jm_toString, [])])),
            do(send(l_tax, jm_add, [send(l_total, jm_toString, [])])),
            do(send(l_tax, jm_multiply, [l_taxRate])),
            do(send(l_total, jm_add, [send(l_tax, jm_toString, [])])),
            local(l_empty, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
            do(send(l_vector, jm_add, [send(new('JcOrderHistoryIdGenerator', []), jm_getNext, [])])),
            local(l_ZERO, fld(scall('JcTableDataFactory', jm_getInstance, []), f_ZERO_STRING)),
            do(send(l_vector, jm_add, [send(l_order, jm_getId, [])])),
            do(send(l_vector, jm_add, [l_userName])),
            do(send(l_vector, jm_add, [send(l_order, jm_getStoreName, [])])),
            local(l_calendar, scall('JcCalendar', jm_getInstance, [])),
            local(l_time, rt(newString, [send(send(l_calendar, jm_getTimeInMillis, []), jm_toString, [])])),
            do(send(l_vector, jm_add, [l_ZERO])),
            do(send(l_vector, jm_add, [l_time])),
            do(send(l_vector, jm_add, [l_ZERO])),
            do(send(l_vector, jm_add, [l_ZERO])),
            do(send(l_vector, jm_add, [sf('JcOrderHistoryData', 'PREPROCESSING')])),
            do(send(l_vector, jm_add, [send(l_order, jm_getPaymentMethod, [])])),
            if(ne(l_paymentInterface, null), [
                do(send(l_vector, jm_add, [send(l_paymentInterface, jm_getName, [])])),
                do(send(l_vector, jm_add, [send(l_paymentInterface, jm_getType, [])])),
                do(send(l_vector, jm_add, [send(l_paymentInterface, jm_getExpiration, [])])),
                local(l_random, send(new('JcRandom', []), jm_nextInt, [sf('JcSuperCrypt', 'KEYMAX')])),
                do(send(l_vector, jm_add, [send(new('JcSuperCrypt', [l_random]), jm_encrypt, [send(l_paymentInterface, jm_getNumber, [])])])),
                do(send(l_vector, jm_add, [send(l_random, jm_toString, [])]))], [
                do(send(l_vector, jm_add, [l_empty])),
                do(send(l_vector, jm_add, [l_empty])),
                do(send(l_vector, jm_add, [l_empty])),
                do(send(l_vector, jm_add, [l_empty])),
                do(send(l_vector, jm_add, [l_ZERO]))]),
            if(ne(l_billingAddress, null), [
                do(send(l_vector, jm_add, [send(l_billingAddress, jm_getName, [])])),
                do(send(l_vector, jm_add, [send(l_billingAddress, jm_getStreet, [])])),
                do(send(l_vector, jm_add, [send(l_billingAddress, jm_getCity, [])])),
                do(send(l_vector, jm_add, [send(l_billingAddress, jm_getState, [])])),
                do(send(l_vector, jm_add, [send(l_billingAddress, jm_getCode, [])])),
                do(send(l_vector, jm_add, [send(l_billingAddress, jm_getCountry, [])]))], [
                do(send(l_vector, jm_add, [l_empty])),
                do(send(l_vector, jm_add, [l_empty])),
                do(send(l_vector, jm_add, [l_empty])),
                do(send(l_vector, jm_add, [l_empty])),
                do(send(l_vector, jm_add, [l_empty])),
                do(send(l_vector, jm_add, [l_empty]))]),
            if(ne(l_shippingAddress, null), [
                do(send(l_vector, jm_add, [send(l_shippingAddress, jm_getName, [])])),
                do(send(l_vector, jm_add, [send(l_shippingAddress, jm_getStreet, [])])),
                do(send(l_vector, jm_add, [send(l_shippingAddress, jm_getCity, [])])),
                do(send(l_vector, jm_add, [send(l_shippingAddress, jm_getState, [])])),
                do(send(l_vector, jm_add, [send(l_shippingAddress, jm_getCode, [])])),
                do(send(l_vector, jm_add, [send(l_shippingAddress, jm_getCountry, [])]))], [
                do(send(l_vector, jm_add, [l_empty])),
                do(send(l_vector, jm_add, [l_empty])),
                do(send(l_vector, jm_add, [l_empty])),
                do(send(l_vector, jm_add, [l_empty])),
                do(send(l_vector, jm_add, [l_empty])),
                do(send(l_vector, jm_add, [l_empty]))]),
            do(send(l_vector, jm_add, [send(l_order, jm_getShippingMethod, [])])),
            do(send(l_vector, jm_add, [send(l_subTotal, jm_toString, [])])),
            do(send(l_vector, jm_add, [send(l_shippingCost, jm_toString, [])])),
            do(send(l_vector, jm_add, [send(l_tax, jm_toString, [])])),
            do(send(l_vector, jm_add, [send(l_total, jm_toString, [])])),
            do(send(l_vector, jm_add, [send(l_order, jm_getSpecial, [])])),
            do(send(l_vector, jm_add, [send(l_order, jm_getUserComments, [])])),
            do(send(l_vector, jm_add, [send(l_order, jm_getUserCancelComments, [])])),
            do(send(l_vector, jm_add, [send(l_order, jm_getStoreComments, [])])),
            do(send(l_vector, jm_add, [send(l_order, jm_getStoreCancelComments, [])])),
            do(send(this, jm_insert, [l_vector])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_OrderHistoryEntity), jm_putF, [fld(fld(this, f_commonStrings), f_SUCCESS), this, fld(this, f_INSERT)]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_OrderHistoryEntity), jm_put, [cat(str("Command Failed: "), str(l_vector)), this, fld(this, f_INSERT), l_e]))], [])])], none)]).

    
jmethod('JcOrderHistoryEntity', i, jm_insert, [l_values],
    [nop,
        try([
            do(sup(this, 'JcAbSqlBean', jm_insert, [l_values])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_OrderHistoryEntity), jm_putF, [fld(fld(this, f_commonStrings), f_SUCCESS), this, fld(this, f_INSERT)]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_OrderHistoryEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, fld(this, f_INSERT), l_e]))], [])])], none)]).

    
jmethod('JcOrderHistoryEntity', i, jm_setStatus, [l_orderId, l_status],
    [nop,
        try([
            local(l_calendar, scall('JcCalendar', jm_getInstance, [])),
            local(l_time, rt(newString, [send(send(l_calendar, jm_getTimeInMillis, []), jm_toString, [])])),
            local(l_updateHashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
            do(send(l_updateHashMap, jm_put, [sf('JcOrderHistoryData', 'STATUS'), l_status])),
            if(eq(send(l_status, jm_compareTo, [sf('JcOrderHistoryData', 'CANCELLED')]), 0), [
                do(send(l_updateHashMap, jm_put, [sf('JcOrderHistoryData', 'CANCELDATE'), l_time]))], [
                if(eq(send(l_status, jm_compareTo, [sf('JcOrderHistoryData', 'SHIPPED')]), 0), [
                do(send(l_updateHashMap, jm_put, [sf('JcOrderHistoryData', 'SHIPPEDDATE'), l_time]))], [])]),
            do(sup(this, 'JcAbSqlBean', jm_updateWhere, [sf('JcOrderData', 'ID'), l_orderId, l_updateHashMap]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_OrderHistoryEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "setStatus", l_e]))], [])])], none)]).

    
jmethod('JcOrderHistoryEntity', i, jm_setPaymentMethod, [l_orderId, l_paymentMethod],
    [nop,
        try([
            local(l_calendar, scall('JcCalendar', jm_getInstance, [])),
            local(l_time, rt(newString, [send(send(l_calendar, jm_getTimeInMillis, []), jm_toString, [])])),
            local(l_updateHashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
            do(send(l_updateHashMap, jm_put, [sf('JcPaymentData', 'METHOD'), l_paymentMethod])),
            do(send(l_updateHashMap, jm_put, [sf('JcOrderHistoryData', 'TRANSDATE'), l_time])),
            do(sup(this, 'JcAbSqlBean', jm_updateWhere, [sf('JcOrderData', 'ID'), l_orderId, l_updateHashMap]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_OrderHistoryEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "setPaymentMethod", l_e]))], [])])], none)]).

    
jmethod('JcOrderHistoryEntity', i, jm_getStoreOrders, [l_storeFrontInterface],
    [nop,
        local(l_orderReviewVector, new('JcBasicArrayListD', [])),
        local(l_whereHashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_whereHashMap, jm_put, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME), send(l_storeFrontInterface, jm_getName, [])])),
        local(l_orderHashMapVector, sup(this, 'JcAbSqlBean', jm_getRows, [l_whereHashMap])),
        local(l_size, send(l_orderHashMapVector, jm_size, [])),
        for([local(l_i, 0)], cmp(lt, l_i, l_size), [do(pre(l_i, i, 1))], [
            local(l_orderReviewHashMap, send(l_orderHashMapVector, jm_get, [l_i])),
            local(l_orderReview, new('JcOrderHistory', [new('JcBasket', []), l_orderReviewHashMap])),
            do(send(l_orderReviewVector, jm_add, [l_orderReview]))]),
        ret(l_orderReviewVector)]).

    
jmethod('JcOrderHistoryEntity', i, jm_getOrders, [l_userName],
    [nop,
        local(l_orderReviewVector, new('JcBasicArrayListD', [])),
        local(l_whereHashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_whereHashMap, jm_put, [sf('JcUserData', 'USERNAME'), l_userName])),
        local(l_orderHashMapVector, sup(this, 'JcAbSqlBean', jm_getRows, [l_whereHashMap])),
        local(l_size, send(l_orderHashMapVector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_orderReviewHashMap, send(l_orderHashMapVector, jm_get, [l_index])),
            local(l_orderReview, new('JcOrderHistory', [new('JcBasket', []), l_orderReviewHashMap])),
            do(send(l_orderReviewVector, jm_add, [l_orderReview]))]),
        ret(l_orderReviewVector)]).

    
jmethod('JcOrderHistoryEntity', i, jm_getOrders, [l_status, l_fromDate, l_toDate],
    [nop,
        local(l_orderReviewVector, new('JcBasicArrayListD', [])),
        local(l_whereHashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_whereHashMap, jm_put, [sf('JcOrderHistoryData', 'STATUS'), l_status])),
        local(l_orderHashMapVector, sup(this, 'JcAbSqlBean', jm_getRowsWhereBetween, [l_whereHashMap, sf('JcOrderHistoryData', 'ORDERDATE'), l_fromDate, l_toDate])),
        local(l_size, send(l_orderHashMapVector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_orderReviewHashMap, send(l_orderHashMapVector, jm_get, [l_index])),
            local(l_orderReview, new('JcOrderHistory', [new('JcBasket', []), l_orderReviewHashMap])),
            do(send(l_orderReviewVector, jm_add, [l_orderReview]))]),
        ret(l_orderReviewVector)]).

    
jmethod('JcOrderHistoryEntity', i, jm_getOrders, [l_fromDate, l_toDate],
    [nop,
        local(l_orderReviewVector, new('JcBasicArrayListD', [])),
        local(l_orderHashMapVector, sup(this, 'JcAbSqlBean', jm_getRowsWhereBetween, [sf('JcOrderHistoryData', 'ORDERDATE'), l_fromDate, l_toDate])),
        local(l_size, send(l_orderHashMapVector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_orderReviewHashMap, send(l_orderHashMapVector, jm_get, [l_index])),
            local(l_orderReview, new('JcOrderHistory', [new('JcBasket', []), l_orderReviewHashMap])),
            do(send(l_orderReviewVector, jm_add, [l_orderReview]))]),
        ret(l_orderReviewVector)]).

    
jmethod('JcOrderHistoryEntity', i, jm_getOrder, [l_id],
    [nop,
        local(l_whereHashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_whereHashMap, jm_put, [sf('JcOrderData', 'ID'), l_id])),
        local(l_orderReviewHashMap, sup(this, 'JcAbSqlBean', jm_getRow, [l_whereHashMap])),
        if(ne(l_orderReviewHashMap, null), [
            local(l_orderHistory, new('JcOrderHistory', [new('JcBasket', []), l_orderReviewHashMap])),
            ret(l_orderHistory)], [
            ret(null)])]).

    
jmethod('JcOrderHistoryEntity', i, jm_createTableStatement, [],
    [nop,
        local(l_entryData, scall('JcEntryData', jm_getInstance, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["CREATE TABLE "])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_tableName_OrderHistoryEntity)])),
        do(send(l_stringBuffer, jm_append, [" ("])),
        do(send(l_stringBuffer, jm_append, [fld(l_entryData, f_ID)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [sf('JcOrderData', 'ID')])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [sf('JcUserData', 'USERNAME')])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [sf('JcOrderHistoryData', 'SHIPPEDDATE')])),
        do(send(l_stringBuffer, jm_append, [" BIGINT(19) UNSIGNED ,"])),
        do(send(l_stringBuffer, jm_append, [sf('JcOrderHistoryData', 'ORDERDATE')])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [sf('JcOrderHistoryData', 'TRANSDATE')])),
        do(send(l_stringBuffer, jm_append, [" BIGINT(19) UNSIGNED ,"])),
        do(send(l_stringBuffer, jm_append, [sf('JcOrderHistoryData', 'CANCELDATE')])),
        do(send(l_stringBuffer, jm_append, [" BIGINT(19) UNSIGNED ,"])),
        do(send(l_stringBuffer, jm_append, [sf('JcOrderHistoryData', 'STATUS')])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [sf('JcPaymentData', 'METHOD')])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [sf('JcPaymentData', 'NAME')])),
        do(send(l_stringBuffer, jm_append, [" VARCHAR(255) ,"])),
        do(send(l_stringBuffer, jm_append, [sf('JcPaymentData', 'TYPE')])),
        do(send(l_stringBuffer, jm_append, [" VARCHAR(255) ,"])),
        do(send(l_stringBuffer, jm_append, [sf('JcPaymentData', 'EXPIRATION')])),
        do(send(l_stringBuffer, jm_append, [" VARCHAR(255) ,"])),
        do(send(l_stringBuffer, jm_append, [sf('JcPaymentData', 'NUMBER')])),
        do(send(l_stringBuffer, jm_append, [" VARCHAR(255) ,"])),
        do(send(l_stringBuffer, jm_append, [fld(l_entryData, f_ENCRYPTION)])),
        do(send(l_stringBuffer, jm_append, [" BIGINT(19) UNSIGNED ,"])),
        do(send(l_stringBuffer, jm_append, [sf('JcBillingAddressData', 'NAME')])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [sf('JcBillingAddressData', 'STREET')])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [sf('JcBillingAddressData', 'CITY')])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [sf('JcBillingAddressData', 'STATE')])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [sf('JcBillingAddressData', 'CODE')])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [sf('JcBillingAddressData', 'COUNTRY')])),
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
        do(send(l_stringBuffer, jm_append, [sf('JcOrderHistoryData', 'SUBTOTAL')])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [sf('JcOrderHistoryData', 'SHIPPINGCOST')])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [sf('JcOrderHistoryData', 'TAX')])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [sf('JcOrderHistoryData', 'TOTAL')])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(l_entryData, f_SPECIAL)])),
        do(send(l_stringBuffer, jm_append, [" VARCHAR(255) ,"])),
        do(send(l_stringBuffer, jm_append, [sf('JcOrderData', 'CUSTOMERCOMMENT')])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_BLOB_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [sf('JcOrderData', 'CUSTOMERCANCELCOMMENT')])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_BLOB_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [sf('JcOrderData', 'STORECOMMENT')])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_BLOB_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [sf('JcOrderData', 'STORECANCELCOMMENT')])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_BLOB_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, ["PRIMARY KEY("])),
        do(send(l_stringBuffer, jm_append, [fld(l_entryData, f_ID)])),
        do(send(l_stringBuffer, jm_append, [") )"])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcOrderHistoryEntity', i, jm_createTable, [],
    [nop,
        ret(sup(this, 'JcAbSqlBean', jm_createTable, [send(this, jm_createTableStatement, [])]))]).

    
jmethod('JcOrderHistoryEntity', i, jm_dropTable, [],
    [nop,
        ret(sup(this, 'JcAbSqlBean', jm_dropTable, []))]).

    
jmethod('JcOrderHistoryEntity', i, jm_update, [l_whereHashMap, l_orderHashMap],
    [nop,
        try([
            do(send(this, jm_updateWhere, [l_whereHashMap, l_orderHashMap]))], [c(['JcException'], l_e, [
            throw(l_e)])], none)]).

