% Generated Code Do Not Modify

jclass('JcXmlOptionItemsRequestHelper', 'JcModifyTable', [], [f_logUtil = null, f_basicItemData = null, f_request = null, f_id = null, f_xmlFileStatus = null, f_optionXmlFile = null, f_timeEntered = null, f_lastModified = null], [], 'admin.taghelpers', class).

jmethod('JcXmlOptionItemsRequestHelper', s, jclinit, [],
    [nop,
        do(scall('JcModifyTable', jclinit, []))]).

    
jmethod('JcXmlOptionItemsRequestHelper', s, jnew, [l_hashMap, l_pageContext],
    [ret(alloc('JcXmlOptionItemsRequestHelper', jinit_JcXmlOptionItemsRequestHelper, [l_hashMap, l_pageContext], false))]).

jmethod('JcXmlOptionItemsRequestHelper', i, jinit_JcXmlOptionItemsRequestHelper, [l_hashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcModifyTable', jinit_JcModifyTable, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_basicItemData), scall('JcBasicItemData', jm_getInstance, [])),
        set(fld(this, f_request), send(l_pageContext, jm_getRequest, [])),
        do(send(this, jm_getFormData, []))]).

    
jmethod('JcXmlOptionItemsRequestHelper', i, jm_getFormData, [],
    [nop,
        set(fld(this, f_id), send(fld(this, f_request), jm_getParameter, [fld(fld(this, f_basicItemData), f_ID)])),
        set(fld(this, f_xmlFileStatus), send(fld(this, f_request), jm_getParameter, [sf('JcXmlOptionItemData', 'XML_FILE_STATUS')])),
        set(fld(this, f_optionXmlFile), send(fld(this, f_request), jm_getParameter, [sf('JcXmlOptionItemData', 'OPTION_XML_FILE')])),
        set(fld(this, f_timeEntered), send(fld(this, f_request), jm_getParameter, [fld(scall('JcEntryData', jm_getInstance, []), f_TIMECREATED)])),
        set(fld(this, f_lastModified), send(fld(this, f_request), jm_getParameter, [fld(scall('JcEntryData', jm_getInstance, []), f_LASTMODIFIED)]))]).

    
jmethod('JcXmlOptionItemsRequestHelper', i, jm_getHashMap, [],
    [nop,
        local(l_values, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_values, jm_put, [fld(fld(this, f_basicItemData), f_ID), fld(this, f_id)])),
        do(send(l_values, jm_put, [sf('JcXmlOptionItemData', 'XML_FILE_STATUS'), fld(this, f_xmlFileStatus)])),
        do(send(l_values, jm_put, [sf('JcXmlOptionItemData', 'OPTION_XML_FILE'), fld(this, f_optionXmlFile)])),
        local(l_calendar, scall('JcCalendar', jm_getInstance, [])),
        local(l_time, rt(newString, [send(send(l_calendar, jm_getTimeInMillis, []), jm_toString, [])])),
        do(send(l_values, jm_put, [fld(scall('JcEntryData', jm_getInstance, []), f_LASTMODIFIED), l_time])),
        ret(l_values)]).

    
jmethod('JcXmlOptionItemsRequestHelper', i, jm_insert, [],
    [nop,
        try([
            local(l_calendar, scall('JcCalendar', jm_getInstance, [])),
            local(l_time, rt(newString, [send(send(l_calendar, jm_getTimeInMillis, []), jm_toString, [])])),
            local(l_values, new('JcBasicArrayListD', [])),
            do(send(l_values, jm_add, [fld(this, f_id)])),
            do(send(l_values, jm_add, [fld(this, f_xmlFileStatus)])),
            do(send(l_values, jm_add, [fld(this, f_optionXmlFile)])),
            do(send(l_values, jm_add, [l_time])),
            do(send(l_values, jm_add, [l_time])),
            do(send(send(scall('JcXmlOptionItemsEntityFactory', jm_getInstance, []), jm_getXmlOptionItemsEntityInstance, []), jm_insert, [l_values])),
            local(l_success, cat(str(cat(str("Successfully inserted "), str(fld(this, f_id)))), str(" into items table"))),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "insert()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, cat(str(cat(str("Failed to insert "), str(fld(this, f_id)))), str(" into items table"))),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "inserts()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcXmlOptionItemsRequestHelper', i, jm_delete, [],
    [nop,
        try([
            do(send(send(scall('JcXmlOptionItemsEntityFactory', jm_getInstance, []), jm_getXmlOptionItemsEntityInstance, []), jm_delete, [fld(this, f_id)])),
            local(l_success, "Successfully deleted"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "delete()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to delete"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "delete()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcXmlOptionItemsRequestHelper', i, jm_update, [],
    [nop,
        try([
            local(l_success, "Update Successful"),
            local(l_values, send(this, jm_getHashMap, [])),
            do(send(send(scall('JcXmlOptionItemsEntityFactory', jm_getInstance, []), jm_getXmlOptionItemsEntityInstance, []), jm_update, [l_values])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(new('JcStringMaker', []), jm_append, [fld(this, f_id)]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)]), jm_append, [l_success]), jm_toString, []), this, "update()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, cat(str("Failed to update: "), str(fld(this, f_id)))),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "update()", l_e]))], []),
            ret(l_error)])], none)]).

