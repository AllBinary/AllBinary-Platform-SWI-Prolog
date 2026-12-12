% Generated Code Do Not Modify

jclass('JcDownloadableItemView', 'JObject', ['JcDomNodeInterface'], [f_logUtil = null, f_commonStrings = null, f_downloadableItem = null], [], 'org.allbinary.business.user.commerce.inventory.item.download', class).

jmethod('JcDownloadableItemView', s, jclinit, [],
    [nop]).

    
jmethod('JcDownloadableItemView', s, jnew, [l_downloadableItem],
    [ret(alloc('JcDownloadableItemView', jinit_JcDownloadableItemView, [l_downloadableItem], false))]).

jmethod('JcDownloadableItemView', i, jinit_JcDownloadableItemView, [l_downloadableItem],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_downloadableItem), l_downloadableItem)]).

    
jmethod('JcDownloadableItemView', i, jm_toXmlNode, [l_document],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PRODUCTSEARCHLOGGING)]), [
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "toXmlNode"]))], []),
        local(l_hashMap, send(fld(this, f_downloadableItem), jm_toHashMap, [])),
        local(l_totalTime, send(send(fld(this, f_downloadableItem), jm_getValidTime, []), jm_longValue, [])),
        local(l_calendar, scall('JcCalendar', jm_getInstance, [])),
        local(l_year, send(l_calendar, jm_get, [sf('JcCalendar', 'YEAR')])),
        local(l_month, send(l_calendar, jm_get, [sf('JcCalendar', 'MONTH')])),
        local(l_day, send(l_calendar, jm_get, [sf('JcCalendar', 'DAY_OF_MONTH')])),
        local(l_hour, send(l_calendar, jm_get, [sf('JcCalendar', 'HOUR')])),
        local(l_minute, send(l_calendar, jm_get, [sf('JcCalendar', 'MINUTE')])),
        local(l_second, send(l_calendar, jm_get, [sf('JcCalendar', 'SECOND')])),
        do(send(l_calendar, jm_setTimeInMillis, [bin(l, add, send(l_calendar, jm_getTimeInMillis, []), l_totalTime)])),
        local(l_yearDelta, send(l_calendar, jm_get, [sf('JcCalendar', 'YEAR')])),
        local(l_monthDelta, send(l_calendar, jm_get, [sf('JcCalendar', 'MONTH')])),
        local(l_dayDelta, send(l_calendar, jm_get, [sf('JcCalendar', 'DAY_OF_MONTH')])),
        local(l_hourDelta, send(l_calendar, jm_get, [sf('JcCalendar', 'HOUR')])),
        local(l_minuteDelta, send(l_calendar, jm_get, [sf('JcCalendar', 'MINUTE')])),
        local(l_secondDelta, send(l_calendar, jm_get, [sf('JcCalendar', 'SECOND')])),
        do(send(l_hashMap, jm_put, [sf('JcDownloadItemData', 'VALID_TIME_YEARS'), bin(i, sub, l_yearDelta, l_year)])),
        do(send(l_hashMap, jm_put, [sf('JcDownloadItemData', 'VALID_TIME_MONTHS'), bin(i, sub, l_monthDelta, l_month)])),
        do(send(l_hashMap, jm_put, [sf('JcDownloadItemData', 'VALID_TIME_DAYS'), bin(i, sub, l_dayDelta, l_day)])),
        do(send(l_hashMap, jm_put, [sf('JcDownloadItemData', 'VALID_TIME_HOURS'), bin(i, sub, l_hourDelta, l_hour)])),
        do(send(l_hashMap, jm_put, [sf('JcDownloadItemData', 'VALID_TIME_MINUTES'), bin(i, sub, l_minuteDelta, l_minute)])),
        do(send(l_hashMap, jm_put, [sf('JcDownloadItemData', 'VALID_TIME_SECONDS'), bin(i, sub, l_secondDelta, l_second)])),
        local(l_keySet, send(l_hashMap, jm_keySet, [])),
        local(l_node, send(l_document, jm_createElement, [sf('JcDownloadItemData', 'NAME')])),
        local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
        local(l_nameArray, send(l_keySet, jm_toArray, [])),
        local(l_size, alen(l_nameArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_name, idx(l_nameArray, l_index)),
            local(l_value, send(l_hashMap, jm_get, [l_name])),
            set(l_value, send(l_stringUtil, jm_getNonNull, [l_value])),
            do(send(l_node, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_document, l_name, l_value])]))]),
        ret(l_node)]).

    
jmethod('JcDownloadableItemView', i, jm_toXmlDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcDownloadableItemView', i, jm_view, [],
    [nop,
        ret(null)]).

