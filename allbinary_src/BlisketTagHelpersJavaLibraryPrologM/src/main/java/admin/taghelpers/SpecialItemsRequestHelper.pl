% Generated Code Do Not Modify

jclass('JcSpecialItemsRequestHelper', 'JcModifyTable', [], [f_logUtil = null, f_basicItemData = null, f_request = null, f_id = null, f_enabled = null, f_number = null, f_startTime = null, f_endTime = null, f_price = null, f_timeEntered = null, f_lastModified = null], [], 'admin.taghelpers', class).

jmethod('JcSpecialItemsRequestHelper', s, jclinit, [],
    [nop,
        do(scall('JcModifyTable', jclinit, []))]).

    
jmethod('JcSpecialItemsRequestHelper', s, jnew, [l_hashMap, l_pageContext],
    [ret(alloc('JcSpecialItemsRequestHelper', jinit_JcSpecialItemsRequestHelper, [l_hashMap, l_pageContext], false))]).

jmethod('JcSpecialItemsRequestHelper', i, jinit_JcSpecialItemsRequestHelper, [l_hashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcModifyTable', jinit_JcModifyTable, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_basicItemData), scall('JcBasicItemData', jm_getInstance, [])),
        set(fld(this, f_request), send(l_pageContext, jm_getRequest, [])),
        do(send(this, jm_getFormData, []))]).

    
jmethod('JcSpecialItemsRequestHelper', i, jm_getFormData, [],
    [nop,
        set(fld(this, f_id), send(fld(this, f_request), jm_getParameter, [fld(fld(this, f_basicItemData), f_ID)])),
        set(fld(this, f_number), send(fld(this, f_request), jm_getParameter, [fld(fld(this, f_basicItemData), f_NUMBER)])),
        set(fld(this, f_enabled), send(fld(this, f_request), jm_getParameter, [fld(scall('JcEntryData', jm_getInstance, []), f_ENABLE)])),
        set(fld(this, f_startTime), send(fld(this, f_request), jm_getParameter, [sf('JcSpecialItemData', 'START_TIME')])),
        set(fld(this, f_endTime), send(fld(this, f_request), jm_getParameter, [sf('JcSpecialItemData', 'END_TIME')])),
        set(fld(this, f_price), send(fld(this, f_request), jm_getParameter, [fld(fld(this, f_basicItemData), f_PRICE)])),
        set(fld(this, f_timeEntered), send(fld(this, f_request), jm_getParameter, [fld(scall('JcEntryData', jm_getInstance, []), f_TIMECREATED)])),
        set(fld(this, f_lastModified), send(fld(this, f_request), jm_getParameter, [fld(scall('JcEntryData', jm_getInstance, []), f_LASTMODIFIED)]))]).

    
jmethod('JcSpecialItemsRequestHelper', i, jm_getHashMap, [],
    [nop,
        local(l_values, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_values, jm_put, [fld(fld(this, f_basicItemData), f_ID), fld(this, f_id)])),
        do(send(l_values, jm_put, [fld(fld(this, f_basicItemData), f_NUMBER), fld(this, f_number)])),
        do(send(l_values, jm_put, [fld(scall('JcEntryData', jm_getInstance, []), f_ENABLE), fld(this, f_enabled)])),
        do(send(l_values, jm_put, [sf('JcSpecialItemData', 'START_TIME'), fld(this, f_startTime)])),
        do(send(l_values, jm_put, [sf('JcSpecialItemData', 'END_TIME'), fld(this, f_endTime)])),
        do(send(l_values, jm_put, [fld(fld(this, f_basicItemData), f_PRICE), fld(this, f_price)])),
        local(l_calendar, scall('JcCalendar', jm_getInstance, [])),
        local(l_time, rt(newString, [send(send(l_calendar, jm_getTimeInMillis, []), jm_toString, [])])),
        do(send(l_values, jm_put, [fld(scall('JcEntryData', jm_getInstance, []), f_LASTMODIFIED), l_time])),
        ret(l_values)]).

    
jmethod('JcSpecialItemsRequestHelper', i, jm_insert, [],
    [nop,
        try([
            local(l_calendar, scall('JcCalendar', jm_getInstance, [])),
            local(l_time, rt(newString, [send(send(l_calendar, jm_getTimeInMillis, []), jm_toString, [])])),
            local(l_values, new('JcBasicArrayListD', [])),
            do(send(l_values, jm_add, [fld(this, f_id)])),
            do(send(l_values, jm_add, [fld(this, f_number)])),
            do(send(l_values, jm_add, [fld(this, f_enabled)])),
            do(send(l_values, jm_add, [fld(this, f_startTime)])),
            do(send(l_values, jm_add, [fld(this, f_endTime)])),
            do(send(l_values, jm_add, [fld(this, f_price)])),
            do(send(l_values, jm_add, [l_time])),
            do(send(l_values, jm_add, [l_time])),
            do(send(send(scall('JcSpecialItemsEntityFactory', jm_getInstance, []), jm_getSpecialItemsEntityInstance, []), jm_insert, [l_values])),
            local(l_success, cat(str(cat(str("Successfully inserted "), str(fld(this, f_id)))), str(" into items table"))),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "insert()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, cat(str(cat(str("Failed to insert "), str(fld(this, f_id)))), str(" into items table"))),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "inserts()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcSpecialItemsRequestHelper', i, jm_delete, [],
    [nop,
        try([
            do(send(send(scall('JcSpecialItemsEntityFactory', jm_getInstance, []), jm_getSpecialItemsEntityInstance, []), jm_delete, [fld(this, f_id)])),
            local(l_success, "Successfully deleted"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "delete()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to delete"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "delete()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcSpecialItemsRequestHelper', i, jm_update, [],
    [nop,
        try([
            local(l_success, "Update Successful"),
            local(l_values, send(this, jm_getHashMap, [])),
            do(send(send(scall('JcSpecialItemsEntityFactory', jm_getInstance, []), jm_getSpecialItemsEntityInstance, []), jm_update, [l_values])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(new('JcStringMaker', []), jm_append, [fld(this, f_id)]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)]), jm_append, [l_success]), jm_toString, []), this, "update()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, cat(str("Failed to update: "), str(fld(this, f_id)))),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "update()", l_e]))], []),
            ret(l_error)])], none)]).

