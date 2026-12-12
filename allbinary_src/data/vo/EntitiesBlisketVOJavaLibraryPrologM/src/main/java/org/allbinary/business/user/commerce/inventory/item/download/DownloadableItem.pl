% Generated Code Do Not Modify

jclass('JcDownloadableItem', 'JObject', [], [f_id = null, f_basicItemId = null, f_enabled = null, f_system = null, f_platform = null, f_specialName = null, f_version = null, f_changes = null, f_licenseFile = null, f_file = null, f_size = null, f_validTime = null, f_retries = null], [], 'org.allbinary.business.user.commerce.inventory.item.download', class).

jmethod('JcDownloadableItem', s, jclinit, [],
    [nop]).

    
jmethod('JcDownloadableItem', s, jnew, [l_id],
    [ret(alloc('JcDownloadableItem', jinit_JcDownloadableItem, [l_id], false))]).

jmethod('JcDownloadableItem', i, jinit_JcDownloadableItem, [l_id],
    [ret(overload(this, [jinit_JcDownloadableItem__1, jinit_JcDownloadableItem__2], [['T'], ['L:JcHashMap']], [l_id]))]).

jmethod('JcDownloadableItem', i, jinit_JcDownloadableItem__1, [l_id],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        local(l_EMPTY_STRING, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_id), send(new('JcProductIdGenerator', []), jm_getNext, [])),
        set(fld(this, f_basicItemId), l_id),
        set(fld(this, f_enabled), fld(scall('JcEntryData', jm_getInstance, []), f_YES)),
        set(fld(this, f_system), "Java"),
        set(fld(this, f_platform), "Android"),
        set(fld(this, f_specialName), l_EMPTY_STRING),
        set(fld(this, f_version), l_EMPTY_STRING),
        set(fld(this, f_changes), l_EMPTY_STRING),
        set(fld(this, f_licenseFile), l_EMPTY_STRING),
        set(fld(this, f_file), l_EMPTY_STRING),
        set(fld(this, f_size), 0),
        set(fld(this, f_validTime), 0),
        set(fld(this, f_retries), l_EMPTY_STRING)]).

    
jmethod('JcDownloadableItem', i, jinit_JcDownloadableItem__2, [l_hashMap],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_id), send(l_hashMap, jm_get, [sf('JcDownloadItemData', 'ID')])),
        set(fld(this, f_basicItemId), send(l_hashMap, jm_get, [fld(scall('JcBasicItemData', jm_getInstance, []), f_ID)])),
        set(fld(this, f_enabled), send(l_hashMap, jm_get, [fld(scall('JcEntryData', jm_getInstance, []), f_ENABLE)])),
        set(fld(this, f_system), send(l_hashMap, jm_get, [sf('JcDownloadItemData', 'SYSTEM')])),
        set(fld(this, f_platform), send(l_hashMap, jm_get, [sf('JcDownloadItemData', 'PLATFORM')])),
        set(fld(this, f_specialName), send(l_hashMap, jm_get, [sf('JcDownloadItemData', 'SPECIAL_NAME')])),
        set(fld(this, f_version), send(l_hashMap, jm_get, [sf('JcDownloadItemData', 'VERSION')])),
        set(fld(this, f_changes), send(l_hashMap, jm_get, [sf('JcDownloadItemData', 'CHANGES')])),
        set(fld(this, f_licenseFile), send(l_hashMap, jm_get, [sf('JcDownloadItemData', 'LICENSE_FILE')])),
        set(fld(this, f_file), send(l_hashMap, jm_get, [sf('JcDownloadItemData', 'FILE')])),
        local(l_value, send(l_hashMap, jm_get, [sf('JcDownloadItemData', 'SIZE')])),
        if(not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [l_value])), [
            set(fld(this, f_size), scall('JcLong', jm_valueOf, [l_value]))], [
            set(fld(this, f_size), 0)]),
        local(l_validTime, send(l_hashMap, jm_get, [sf('JcDownloadItemData', 'VALID_TIME')])),
        if(not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [l_validTime])), [
            set(fld(this, f_validTime), scall('JcLong', jm_valueOf, [l_validTime]))], [
            local(l_totalYears, send(l_hashMap, jm_get, [sf('JcDownloadItemData', 'VALID_TIME_YEARS')])),
            local(l_totalMonths, send(l_hashMap, jm_get, [sf('JcDownloadItemData', 'VALID_TIME_MONTHS')])),
            local(l_totalDays, send(l_hashMap, jm_get, [sf('JcDownloadItemData', 'VALID_TIME_DAYS')])),
            local(l_totalHours, send(l_hashMap, jm_get, [sf('JcDownloadItemData', 'VALID_TIME_HOURS')])),
            local(l_totalMinutes, send(l_hashMap, jm_get, [sf('JcDownloadItemData', 'VALID_TIME_MINUTES')])),
            local(l_totalSeconds, send(l_hashMap, jm_get, [sf('JcDownloadItemData', 'VALID_TIME_SECONDS')])),
            local(l_totalTime, send(scall('JcTimeUtil', jm_getInstance, []), jm_getTotalTime, [l_totalYears, l_totalMonths, l_totalDays, l_totalHours, l_totalMinutes, l_totalSeconds])),
            set(fld(this, f_validTime), l_totalTime)]),
        set(fld(this, f_retries), send(l_hashMap, jm_get, [sf('JcDownloadItemData', 'RETRIES')]))]).

    
jmethod('JcDownloadableItem', i, jm_toVector, [],
    [nop,
        local(l_calendar, scall('JcCalendar', jm_getInstance, [])),
        local(l_time, send(send(l_calendar, jm_getTimeInMillis, []), jm_toString, [])),
        local(l_values, new('JcBasicArrayListD', [])),
        do(send(l_values, jm_add, [send(this, jm_getId, [])])),
        do(send(l_values, jm_add, [fld(this, f_basicItemId)])),
        do(send(l_values, jm_add, [fld(this, f_enabled)])),
        do(send(l_values, jm_add, [send(this, jm_getSpecialName, [])])),
        do(send(l_values, jm_add, [send(this, jm_getVersion, [])])),
        do(send(l_values, jm_add, [send(this, jm_getChanges, [])])),
        do(send(l_values, jm_add, [send(this, jm_getSystem, [])])),
        do(send(l_values, jm_add, [send(this, jm_getPlatform, [])])),
        do(send(l_values, jm_add, [send(this, jm_getLicenseFile, [])])),
        do(send(l_values, jm_add, [send(this, jm_getFile, [])])),
        do(send(l_values, jm_add, [send(send(this, jm_getSize, []), jm_toString, [])])),
        do(send(l_values, jm_add, [send(send(this, jm_getValidTime, []), jm_toString, [])])),
        do(send(l_values, jm_add, [send(this, jm_getRetries, [])])),
        do(send(l_values, jm_add, [l_time])),
        do(send(l_values, jm_add, [l_time])),
        ret(l_values)]).

    
jmethod('JcDownloadableItem', i, jm_toHashMap, [],
    [nop,
        local(l_values, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_values, jm_put, [sf('JcDownloadItemData', 'ID'), send(this, jm_getId, [])])),
        do(send(l_values, jm_put, [fld(scall('JcBasicItemData', jm_getInstance, []), f_ID), fld(this, f_basicItemId)])),
        do(send(l_values, jm_put, [fld(scall('JcEntryData', jm_getInstance, []), f_ENABLE), fld(this, f_enabled)])),
        do(send(l_values, jm_put, [sf('JcDownloadItemData', 'SYSTEM'), send(this, jm_getSystem, [])])),
        do(send(l_values, jm_put, [sf('JcDownloadItemData', 'PLATFORM'), send(this, jm_getPlatform, [])])),
        do(send(l_values, jm_put, [sf('JcDownloadItemData', 'SPECIAL_NAME'), send(this, jm_getSpecialName, [])])),
        do(send(l_values, jm_put, [sf('JcDownloadItemData', 'VERSION'), send(this, jm_getVersion, [])])),
        do(send(l_values, jm_put, [sf('JcDownloadItemData', 'CHANGES'), send(this, jm_getChanges, [])])),
        do(send(l_values, jm_put, [sf('JcDownloadItemData', 'LICENSE_FILE'), send(this, jm_getLicenseFile, [])])),
        do(send(l_values, jm_put, [sf('JcDownloadItemData', 'FILE'), send(this, jm_getFile, [])])),
        do(send(l_values, jm_put, [sf('JcDownloadItemData', 'SIZE'), send(send(this, jm_getSize, []), jm_toString, [])])),
        do(send(l_values, jm_put, [sf('JcDownloadItemData', 'VALID_TIME'), send(send(this, jm_getValidTime, []), jm_toString, [])])),
        do(send(l_values, jm_put, [sf('JcDownloadItemData', 'RETRIES'), send(this, jm_getRetries, [])])),
        local(l_calendar, scall('JcCalendar', jm_getInstance, [])),
        local(l_time, rt(newString, [send(send(l_calendar, jm_getTimeInMillis, []), jm_toString, [])])),
        do(send(l_values, jm_put, [fld(scall('JcEntryData', jm_getInstance, []), f_LASTMODIFIED), l_time])),
        ret(l_values)]).

    
jmethod('JcDownloadableItem', i, jm_getId, [],
    [nop,
        ret(fld(this, f_id))]).

    
jmethod('JcDownloadableItem', i, jm_getSystem, [],
    [nop,
        ret(fld(this, f_system))]).

    
jmethod('JcDownloadableItem', i, jm_getPlatform, [],
    [nop,
        ret(fld(this, f_platform))]).

    
jmethod('JcDownloadableItem', i, jm_getSpecialName, [],
    [nop,
        ret(fld(this, f_specialName))]).

    
jmethod('JcDownloadableItem', i, jm_getVersion, [],
    [nop,
        ret(fld(this, f_version))]).

    
jmethod('JcDownloadableItem', i, jm_getChanges, [],
    [nop,
        ret(fld(this, f_changes))]).

    
jmethod('JcDownloadableItem', i, jm_getLicenseFile, [],
    [nop,
        ret(fld(this, f_licenseFile))]).

    
jmethod('JcDownloadableItem', i, jm_getFile, [],
    [nop,
        ret(fld(this, f_file))]).

    
jmethod('JcDownloadableItem', i, jm_getSize, [],
    [nop,
        ret(fld(this, f_size))]).

    
jmethod('JcDownloadableItem', i, jm_getValidTime, [],
    [nop,
        ret(fld(this, f_validTime))]).

    
jmethod('JcDownloadableItem', i, jm_getRetries, [],
    [nop,
        ret(fld(this, f_retries))]).

