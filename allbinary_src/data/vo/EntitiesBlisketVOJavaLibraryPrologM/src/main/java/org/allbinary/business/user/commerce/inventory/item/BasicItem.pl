% Generated Code Do Not Modify

jclass('JcBasicItem', 'JObject', ['JcItemInterface'], [f_logUtil = null, f_commonStrings = null, f_basicItemData = null, f_itemId = null, f_number = null, f_inBaskets = null, f_weight = null, f_enabled = null, f_newOrUsed = null, f_summary = null, f_distributor = null, f_idUsedByDistributor = null, f_producedBy = null, f_productionDate = null, f_startProductionDate = null, f_description = null, f_keywords = null, f_category = null, f_type = null, f_smallImage = null, f_mediumImage = null, f_largeImage = null, f_price = null, f_comment = null, f_customs = null, f_downloads = null, f_groups = null, f_options = null, f_permissions = null, f_specials = null, f_downloadable = false, f_timeEntered = null, f_lastModified = null], [], 'org.allbinary.business.user.commerce.inventory.item', class).

jmethod('JcBasicItem', s, jclinit, [],
    [nop]).

    
jmethod('JcBasicItem', s, jnew, [l_itemHashMap],
    [ret(alloc('JcBasicItem', jinit_JcBasicItem, [l_itemHashMap], false))]).

jmethod('JcBasicItem', i, jinit_JcBasicItem, [l_itemHashMap],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_basicItemData), scall('JcBasicItemData', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PRODUCTSEARCHLOGGING)]), [
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "Constructor(HashMap)"]))], []),
        set(fld(this, f_itemId), send(l_itemHashMap, jm_get, [fld(fld(this, f_basicItemData), f_ID)])),
        set(fld(this, f_number), send(l_itemHashMap, jm_get, [fld(fld(this, f_basicItemData), f_NUMBER)])),
        set(fld(this, f_inBaskets), send(l_itemHashMap, jm_get, [fld(fld(this, f_basicItemData), f_INBASKETS)])),
        set(fld(this, f_weight), send(l_itemHashMap, jm_get, [fld(fld(this, f_basicItemData), f_WEIGHT)])),
        set(fld(this, f_enabled), send(l_itemHashMap, jm_get, [fld(scall('JcEntryData', jm_getInstance, []), f_ENABLE)])),
        set(fld(this, f_newOrUsed), send(l_itemHashMap, jm_get, [fld(fld(this, f_basicItemData), f_NEWORUSED)])),
        set(fld(this, f_summary), send(l_itemHashMap, jm_get, [fld(fld(this, f_basicItemData), f_SUMMARY)])),
        set(fld(this, f_distributor), send(l_itemHashMap, jm_get, [fld(fld(this, f_basicItemData), f_DISTRIBUTOR)])),
        set(fld(this, f_idUsedByDistributor), send(l_itemHashMap, jm_get, [fld(fld(this, f_basicItemData), f_IDUSEDBYDISTRIBUTOR)])),
        set(fld(this, f_producedBy), send(l_itemHashMap, jm_get, [fld(fld(this, f_basicItemData), f_PRODUCEDBY)])),
        set(fld(this, f_productionDate), send(l_itemHashMap, jm_get, [fld(fld(this, f_basicItemData), f_PRODUCTIONDATE)])),
        set(fld(this, f_startProductionDate), send(l_itemHashMap, jm_get, [fld(fld(this, f_basicItemData), f_STARTPRODUCTIONDATE)])),
        set(fld(this, f_description), send(l_itemHashMap, jm_get, [fld(fld(this, f_basicItemData), f_DESCRIPTION)])),
        set(fld(this, f_keywords), send(l_itemHashMap, jm_get, [fld(fld(this, f_basicItemData), f_KEYWORDS)])),
        set(fld(this, f_category), send(l_itemHashMap, jm_get, [fld(fld(this, f_basicItemData), f_CATEGORY)])),
        set(fld(this, f_type), send(l_itemHashMap, jm_get, [fld(fld(this, f_basicItemData), f_TYPE)])),
        set(fld(this, f_smallImage), send(l_itemHashMap, jm_get, [fld(fld(this, f_basicItemData), f_SMALLIMAGE)])),
        set(fld(this, f_mediumImage), send(l_itemHashMap, jm_get, [fld(fld(this, f_basicItemData), f_MEDIUMIMAGE)])),
        set(fld(this, f_largeImage), send(l_itemHashMap, jm_get, [fld(fld(this, f_basicItemData), f_LARGEIMAGE)])),
        set(fld(this, f_timeEntered), send(l_itemHashMap, jm_get, [fld(scall('JcEntryData', jm_getInstance, []), f_TIMECREATED)])),
        set(fld(this, f_lastModified), send(l_itemHashMap, jm_get, [fld(scall('JcEntryData', jm_getInstance, []), f_LASTMODIFIED)])),
        set(fld(this, f_price), new('JcMoney', [send(l_itemHashMap, jm_get, [fld(fld(this, f_basicItemData), f_PRICE)])])),
        set(fld(this, f_comment), send(l_itemHashMap, jm_get, [fld(fld(this, f_basicItemData), f_COMMENT)])),
        set(fld(this, f_customs), send(l_itemHashMap, jm_get, [fld(fld(this, f_basicItemData), f_CUSTOMS)])),
        do(send(this, jm_setDownloads, [send(l_itemHashMap, jm_get, [fld(fld(this, f_basicItemData), f_DOWNLOADS)])])),
        set(fld(this, f_groups), send(l_itemHashMap, jm_get, [fld(fld(this, f_basicItemData), f_GROUPS)])),
        set(fld(this, f_options), send(l_itemHashMap, jm_get, [fld(fld(this, f_basicItemData), f_OPTIONS)])),
        set(fld(this, f_permissions), send(l_itemHashMap, jm_get, [fld(fld(this, f_basicItemData), f_PERMISSIONS)])),
        set(fld(this, f_specials), send(l_itemHashMap, jm_get, [fld(fld(this, f_basicItemData), f_SPECIALS)]))]).

    
jmethod('JcBasicItem', s, jnew, [],
    [ret(alloc('JcBasicItem', jinit_JcBasicItem, [], false))]).

jmethod('JcBasicItem', i, jinit_JcBasicItem, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_basicItemData), scall('JcBasicItemData', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PRODUCTSEARCHLOGGING)]), [
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], []),
        local(l_EMPTY, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_itemId), send(new('JcProductIdGenerator', []), jm_getNext, [])),
        set(fld(this, f_number), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_ZERO)),
        set(fld(this, f_inBaskets), l_EMPTY),
        set(fld(this, f_weight), l_EMPTY),
        set(fld(this, f_enabled), l_EMPTY),
        set(fld(this, f_newOrUsed), l_EMPTY),
        set(fld(this, f_summary), l_EMPTY),
        set(fld(this, f_distributor), l_EMPTY),
        set(fld(this, f_idUsedByDistributor), l_EMPTY),
        set(fld(this, f_producedBy), l_EMPTY),
        set(fld(this, f_productionDate), l_EMPTY),
        set(fld(this, f_startProductionDate), l_EMPTY),
        set(fld(this, f_description), l_EMPTY),
        set(fld(this, f_keywords), l_EMPTY),
        set(fld(this, f_category), l_EMPTY),
        set(fld(this, f_type), l_EMPTY),
        set(fld(this, f_smallImage), l_EMPTY),
        set(fld(this, f_mediumImage), l_EMPTY),
        set(fld(this, f_largeImage), l_EMPTY),
        set(fld(this, f_timeEntered), l_EMPTY),
        set(fld(this, f_lastModified), l_EMPTY),
        set(fld(this, f_price), new('JcMoney', [])),
        set(fld(this, f_comment), l_EMPTY),
        set(fld(this, f_customs), l_EMPTY),
        do(send(this, jm_setDownloads, [l_EMPTY])),
        set(fld(this, f_groups), l_EMPTY),
        set(fld(this, f_options), l_EMPTY),
        set(fld(this, f_permissions), l_EMPTY),
        set(fld(this, f_specials), l_EMPTY)]).

    
jmethod('JcBasicItem', i, jm_setId, [l_itemId],
    [nop,
        set(fld(this, f_itemId), l_itemId)]).

    
jmethod('JcBasicItem', i, jm_setNumber, [l_number],
    [nop,
        set(fld(this, f_number), l_number)]).

    
jmethod('JcBasicItem', i, jm_setInBaskets, [l_value],
    [nop,
        set(fld(this, f_inBaskets), l_value)]).

    
jmethod('JcBasicItem', i, jm_setWeight, [l_value],
    [nop,
        set(fld(this, f_weight), l_value)]).

    
jmethod('JcBasicItem', i, jm_setNewOrUsed, [l_value],
    [nop,
        set(fld(this, f_newOrUsed), l_value)]).

    
jmethod('JcBasicItem', i, jm_setSummary, [l_value],
    [nop,
        set(fld(this, f_summary), l_value)]).

    
jmethod('JcBasicItem', i, jm_setDistributor, [l_value],
    [nop,
        set(fld(this, f_distributor), l_value)]).

    
jmethod('JcBasicItem', i, jm_setIdUsedByDistributor, [l_value],
    [nop,
        set(fld(this, f_idUsedByDistributor), l_value)]).

    
jmethod('JcBasicItem', i, jm_setProducedBy, [l_value],
    [nop,
        set(fld(this, f_producedBy), l_value)]).

    
jmethod('JcBasicItem', i, jm_setProductionDate, [l_value],
    [nop,
        set(fld(this, f_productionDate), l_value)]).

    
jmethod('JcBasicItem', i, jm_setStartProductionDate, [l_value],
    [nop,
        set(fld(this, f_startProductionDate), l_value)]).

    
jmethod('JcBasicItem', i, jm_setDescription, [l_value],
    [nop,
        set(fld(this, f_description), l_value)]).

    
jmethod('JcBasicItem', i, jm_setKeywords, [l_value],
    [nop,
        set(fld(this, f_keywords), l_value)]).

    
jmethod('JcBasicItem', i, jm_setCategory, [l_value],
    [nop,
        set(fld(this, f_category), l_value)]).

    
jmethod('JcBasicItem', i, jm_setType, [l_value],
    [nop,
        set(fld(this, f_type), l_value)]).

    
jmethod('JcBasicItem', i, jm_setSmallImage, [l_value],
    [nop,
        set(fld(this, f_smallImage), l_value)]).

    
jmethod('JcBasicItem', i, jm_setMediumImage, [l_value],
    [nop,
        set(fld(this, f_mediumImage), l_value)]).

    
jmethod('JcBasicItem', i, jm_setLargeImage, [l_value],
    [nop,
        set(fld(this, f_largeImage), l_value)]).

    
jmethod('JcBasicItem', i, jm_setTimeEntered, [l_value],
    [nop,
        set(fld(this, f_timeEntered), l_value)]).

    
jmethod('JcBasicItem', i, jm_setLastModified, [l_value],
    [nop,
        set(fld(this, f_lastModified), l_value)]).

    
jmethod('JcBasicItem', i, jm_setPrice, [l_value],
    [nop,
        set(fld(this, f_price), l_value)]).

    
jmethod('JcBasicItem', i, jm_setComment, [l_value],
    [nop,
        set(fld(this, f_comment), l_value)]).

    
jmethod('JcBasicItem', i, jm_setCustoms, [l_value],
    [nop,
        set(fld(this, f_customs), l_value)]).

    
jmethod('JcBasicItem', i, jm_setDownloads, [l_value],
    [nop,
        set(fld(this, f_downloads), l_value),
        if(not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [fld(this, f_downloads)])), [
            local(l_downloadInteger, scall('JcInteger', jm_valueOf, [fld(this, f_downloads)])),
            if(ne(send(l_downloadInteger, jm_intValue, []), 0), [
                do(send(this, jm_setDownloadable, [true]))], [])], [])]).

    
jmethod('JcBasicItem', i, jm_setGroups, [l_value],
    [nop,
        set(fld(this, f_groups), l_value)]).

    
jmethod('JcBasicItem', i, jm_setOptions, [l_value],
    [nop,
        set(fld(this, f_options), l_value)]).

    
jmethod('JcBasicItem', i, jm_setPermissions, [l_value],
    [nop,
        set(fld(this, f_permissions), l_value)]).

    
jmethod('JcBasicItem', i, jm_setSpecials, [l_value],
    [nop,
        set(fld(this, f_specials), l_value)]).

    
jmethod('JcBasicItem', i, jm_setEnabled, [l_value],
    [nop,
        set(fld(this, f_enabled), l_value)]).

    
jmethod('JcBasicItem', i, jm_getId, [],
    [nop,
        ret(fld(this, f_itemId))]).

    
jmethod('JcBasicItem', i, jm_getNumber, [],
    [nop,
        ret(fld(this, f_number))]).

    
jmethod('JcBasicItem', i, jm_getInBaskets, [],
    [nop,
        ret(fld(this, f_inBaskets))]).

    
jmethod('JcBasicItem', i, jm_getWeight, [],
    [nop,
        ret(fld(this, f_weight))]).

    
jmethod('JcBasicItem', i, jm_getNewOrUsed, [],
    [nop,
        ret(fld(this, f_newOrUsed))]).

    
jmethod('JcBasicItem', i, jm_getSummary, [],
    [nop,
        ret(fld(this, f_summary))]).

    
jmethod('JcBasicItem', i, jm_getDistributor, [],
    [nop,
        ret(fld(this, f_distributor))]).

    
jmethod('JcBasicItem', i, jm_getIdUsedByDistributor, [],
    [nop,
        ret(fld(this, f_idUsedByDistributor))]).

    
jmethod('JcBasicItem', i, jm_getProducedBy, [],
    [nop,
        ret(fld(this, f_producedBy))]).

    
jmethod('JcBasicItem', i, jm_getProductionDate, [],
    [nop,
        ret(fld(this, f_productionDate))]).

    
jmethod('JcBasicItem', i, jm_getStartProductionDate, [],
    [nop,
        ret(fld(this, f_startProductionDate))]).

    
jmethod('JcBasicItem', i, jm_getDescription, [],
    [nop,
        ret(fld(this, f_description))]).

    
jmethod('JcBasicItem', i, jm_getKeywords, [],
    [nop,
        ret(fld(this, f_keywords))]).

    
jmethod('JcBasicItem', i, jm_getCategory, [],
    [nop,
        ret(fld(this, f_category))]).

    
jmethod('JcBasicItem', i, jm_getType, [],
    [nop,
        ret(fld(this, f_type))]).

    
jmethod('JcBasicItem', i, jm_getSmallImage, [],
    [nop,
        ret(fld(this, f_smallImage))]).

    
jmethod('JcBasicItem', i, jm_getMediumImage, [],
    [nop,
        ret(fld(this, f_mediumImage))]).

    
jmethod('JcBasicItem', i, jm_getLargeImage, [],
    [nop,
        ret(fld(this, f_largeImage))]).

    
jmethod('JcBasicItem', i, jm_getTimeEntered, [],
    [nop,
        ret(fld(this, f_timeEntered))]).

    
jmethod('JcBasicItem', i, jm_getLastModified, [],
    [nop,
        ret(fld(this, f_lastModified))]).

    
jmethod('JcBasicItem', i, jm_getPrice, [],
    [nop,
        ret(fld(this, f_price))]).

    
jmethod('JcBasicItem', i, jm_getComment, [],
    [nop,
        ret(fld(this, f_comment))]).

    
jmethod('JcBasicItem', i, jm_getCustoms, [],
    [nop,
        ret(fld(this, f_customs))]).

    
jmethod('JcBasicItem', i, jm_getDownloads, [],
    [nop,
        ret(fld(this, f_downloads))]).

    
jmethod('JcBasicItem', i, jm_getGroups, [],
    [nop,
        ret(fld(this, f_groups))]).

    
jmethod('JcBasicItem', i, jm_getOptions, [],
    [nop,
        ret(fld(this, f_options))]).

    
jmethod('JcBasicItem', i, jm_getPermissions, [],
    [nop,
        ret(fld(this, f_permissions))]).

    
jmethod('JcBasicItem', i, jm_getSpecials, [],
    [nop,
        ret(fld(this, f_specials))]).

    
jmethod('JcBasicItem', i, jm_setDownloadable, [l_downloadable],
    [nop,
        set(fld(this, f_downloadable), l_downloadable)]).

    
jmethod('JcBasicItem', i, jm_isDownloadable, [],
    [nop,
        ret(fld(this, f_downloadable))]).

    
jmethod('JcBasicItem', i, jm_getEnabled, [],
    [nop,
        ret(fld(this, f_enabled))]).

    
jmethod('JcBasicItem', i, jm_getTotal, [],
    [nop,
        local(l_itemTotal, new('JcMoney', [fld(this, f_price)])),
        do(send(l_itemTotal, jm_multiply, [send(fld(this, f_number), jm_intValue, [])])),
        ret(l_itemTotal)]).

    
jmethod('JcBasicItem', i, jm_toHashMap, [],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PRODUCTSEARCHLOGGING)]), [
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "toHashMap"]))], []),
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_hashMap, jm_put, [fld(fld(this, f_basicItemData), f_ID), fld(this, f_itemId)])),
        do(send(l_hashMap, jm_put, [fld(fld(this, f_basicItemData), f_NUMBER), fld(this, f_number)])),
        do(send(l_hashMap, jm_put, [fld(fld(this, f_basicItemData), f_INBASKETS), fld(this, f_inBaskets)])),
        do(send(l_hashMap, jm_put, [fld(fld(this, f_basicItemData), f_WEIGHT), fld(this, f_weight)])),
        do(send(l_hashMap, jm_put, [fld(scall('JcEntryData', jm_getInstance, []), f_ENABLE), fld(this, f_enabled)])),
        do(send(l_hashMap, jm_put, [fld(fld(this, f_basicItemData), f_NEWORUSED), fld(this, f_newOrUsed)])),
        do(send(l_hashMap, jm_put, [fld(fld(this, f_basicItemData), f_SUMMARY), fld(this, f_summary)])),
        do(send(l_hashMap, jm_put, [fld(fld(this, f_basicItemData), f_DISTRIBUTOR), fld(this, f_distributor)])),
        do(send(l_hashMap, jm_put, [fld(fld(this, f_basicItemData), f_IDUSEDBYDISTRIBUTOR), fld(this, f_idUsedByDistributor)])),
        do(send(l_hashMap, jm_put, [fld(fld(this, f_basicItemData), f_PRODUCEDBY), fld(this, f_producedBy)])),
        do(send(l_hashMap, jm_put, [fld(fld(this, f_basicItemData), f_PRODUCTIONDATE), fld(this, f_productionDate)])),
        do(send(l_hashMap, jm_put, [fld(fld(this, f_basicItemData), f_STARTPRODUCTIONDATE), fld(this, f_startProductionDate)])),
        do(send(l_hashMap, jm_put, [fld(fld(this, f_basicItemData), f_DESCRIPTION), fld(this, f_description)])),
        do(send(l_hashMap, jm_put, [fld(fld(this, f_basicItemData), f_KEYWORDS), fld(this, f_keywords)])),
        do(send(l_hashMap, jm_put, [fld(fld(this, f_basicItemData), f_CATEGORY), fld(this, f_category)])),
        do(send(l_hashMap, jm_put, [fld(fld(this, f_basicItemData), f_TYPE), fld(this, f_type)])),
        do(send(l_hashMap, jm_put, [fld(fld(this, f_basicItemData), f_SMALLIMAGE), fld(this, f_smallImage)])),
        do(send(l_hashMap, jm_put, [fld(fld(this, f_basicItemData), f_MEDIUMIMAGE), fld(this, f_mediumImage)])),
        do(send(l_hashMap, jm_put, [fld(fld(this, f_basicItemData), f_LARGEIMAGE), fld(this, f_largeImage)])),
        local(l_calendar, scall('JcCalendar', jm_getInstance, [])),
        local(l_time, send(send(l_calendar, jm_getTimeInMillis, []), jm_toString, [])),
        do(send(l_hashMap, jm_put, [fld(scall('JcEntryData', jm_getInstance, []), f_LASTMODIFIED), l_time])),
        do(send(l_hashMap, jm_put, [fld(fld(this, f_basicItemData), f_PRICE), send(fld(this, f_price), jm_toString, [])])),
        do(send(l_hashMap, jm_put, [fld(fld(this, f_basicItemData), f_COMMENT), fld(this, f_comment)])),
        do(send(l_hashMap, jm_put, [fld(fld(this, f_basicItemData), f_CUSTOMS), fld(this, f_customs)])),
        do(send(l_hashMap, jm_put, [fld(fld(this, f_basicItemData), f_DOWNLOADS), send(this, jm_getDownloads, [])])),
        do(send(l_hashMap, jm_put, [fld(fld(this, f_basicItemData), f_GROUPS), fld(this, f_groups)])),
        do(send(l_hashMap, jm_put, [fld(fld(this, f_basicItemData), f_OPTIONS), fld(this, f_options)])),
        do(send(l_hashMap, jm_put, [fld(fld(this, f_basicItemData), f_PERMISSIONS), fld(this, f_permissions)])),
        do(send(l_hashMap, jm_put, [fld(fld(this, f_basicItemData), f_SPECIALS), fld(this, f_specials)])),
        ret(l_hashMap)]).

    
jmethod('JcBasicItem', i, jm_toVector, [],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PRODUCTSEARCHLOGGING)]), [
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "toVector"]))], []),
        local(l_values, new('JcBasicArrayListD', [])),
        do(send(l_values, jm_add, [fld(this, f_itemId)])),
        do(send(l_values, jm_add, [fld(this, f_number)])),
        do(send(l_values, jm_add, [fld(this, f_inBaskets)])),
        do(send(l_values, jm_add, [fld(this, f_weight)])),
        do(send(l_values, jm_add, [fld(this, f_enabled)])),
        do(send(l_values, jm_add, [fld(this, f_newOrUsed)])),
        do(send(l_values, jm_add, [fld(this, f_summary)])),
        do(send(l_values, jm_add, [fld(this, f_distributor)])),
        do(send(l_values, jm_add, [fld(this, f_idUsedByDistributor)])),
        do(send(l_values, jm_add, [fld(this, f_producedBy)])),
        do(send(l_values, jm_add, [fld(this, f_productionDate)])),
        do(send(l_values, jm_add, [fld(this, f_startProductionDate)])),
        do(send(l_values, jm_add, [fld(this, f_description)])),
        do(send(l_values, jm_add, [fld(this, f_keywords)])),
        do(send(l_values, jm_add, [fld(this, f_category)])),
        do(send(l_values, jm_add, [fld(this, f_type)])),
        do(send(l_values, jm_add, [send(this, jm_getSmallImage, [])])),
        do(send(l_values, jm_add, [send(this, jm_getMediumImage, [])])),
        do(send(l_values, jm_add, [send(this, jm_getLargeImage, [])])),
        local(l_calendar, scall('JcCalendar', jm_getInstance, [])),
        local(l_time, send(send(l_calendar, jm_getTimeInMillis, []), jm_toString, [])),
        do(send(l_values, jm_add, [l_time])),
        do(send(l_values, jm_add, [l_time])),
        do(send(l_values, jm_add, [send(fld(this, f_price), jm_toString, [])])),
        do(send(l_values, jm_add, [fld(this, f_comment)])),
        do(send(l_values, jm_add, [fld(this, f_customs)])),
        do(send(l_values, jm_add, [send(this, jm_getDownloads, [])])),
        do(send(l_values, jm_add, [fld(this, f_groups)])),
        do(send(l_values, jm_add, [fld(this, f_options)])),
        do(send(l_values, jm_add, [fld(this, f_permissions)])),
        do(send(l_values, jm_add, [fld(this, f_specials)])),
        ret(l_values)]).

    
jmethod('JcBasicItem', i, jm_getKey, [],
    [nop,
        ret(send(this, jm_getId, []))]).

