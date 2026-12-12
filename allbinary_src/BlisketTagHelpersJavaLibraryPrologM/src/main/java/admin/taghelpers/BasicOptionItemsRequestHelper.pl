% Generated Code Do Not Modify

jclass('JcBasicOptionItemsRequestHelper', 'JcModifyTable', [], [f_logUtil = null, f_basicItemData = null, f_request = null, f_id = null, f_optionOneTitle = null, f_defaultOptionItem = null, f_defaultOptionValue = null, f_optionItem = null, f_optionValue = null, f_timeEntered = null, f_lastModified = null], [], 'admin.taghelpers', class).

jmethod('JcBasicOptionItemsRequestHelper', s, jclinit, [],
    [nop,
        do(scall('JcModifyTable', jclinit, []))]).

    
jmethod('JcBasicOptionItemsRequestHelper', s, jnew, [l_hashMap, l_pageContext],
    [ret(alloc('JcBasicOptionItemsRequestHelper', jinit_JcBasicOptionItemsRequestHelper, [l_hashMap, l_pageContext], false))]).

jmethod('JcBasicOptionItemsRequestHelper', i, jinit_JcBasicOptionItemsRequestHelper, [l_hashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcModifyTable', jinit_JcModifyTable, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_basicItemData), scall('JcBasicItemData', jm_getInstance, [])),
        set(fld(this, f_request), send(l_pageContext, jm_getRequest, [])),
        do(send(this, jm_getFormData, []))]).

    
jmethod('JcBasicOptionItemsRequestHelper', i, jm_getFormData, [],
    [nop,
        set(fld(this, f_optionItem), new('JcBasicArrayListD', [])),
        set(fld(this, f_optionValue), new('JcBasicArrayListD', [])),
        set(fld(this, f_id), send(fld(this, f_request), jm_getParameter, [fld(fld(this, f_basicItemData), f_ID)])),
        set(fld(this, f_optionOneTitle), send(fld(this, f_request), jm_getParameter, [sf('JcBasicOptionItemData', 'OPTION_ONE_TITLE')])),
        set(fld(this, f_defaultOptionItem), send(fld(this, f_request), jm_getParameter, [sf('JcBasicOptionItemData', 'DEFAULT_OPTION_ITEM')])),
        set(fld(this, f_defaultOptionValue), send(fld(this, f_request), jm_getParameter, [sf('JcBasicOptionItemData', 'DEFAULT_OPTION_VALUE')])),
        do(send(fld(this, f_optionItem), jm_add, [send(fld(this, f_request), jm_getParameter, [sf('JcBasicOptionItemData', 'OPTION_ONE_ONE_ITEM')])])),
        do(send(fld(this, f_optionValue), jm_add, [send(fld(this, f_request), jm_getParameter, [sf('JcBasicOptionItemData', 'OPTION_ONE_ONE_VALUE')])])),
        do(send(fld(this, f_optionItem), jm_add, [send(fld(this, f_request), jm_getParameter, [sf('JcBasicOptionItemData', 'OPTION_ONE_TWO_ITEM')])])),
        do(send(fld(this, f_optionValue), jm_add, [send(fld(this, f_request), jm_getParameter, [sf('JcBasicOptionItemData', 'OPTION_ONE_TWO_VALUE')])])),
        do(send(fld(this, f_optionItem), jm_add, [send(fld(this, f_request), jm_getParameter, [sf('JcBasicOptionItemData', 'OPTION_ONE_THREE_ITEM')])])),
        do(send(fld(this, f_optionValue), jm_add, [send(fld(this, f_request), jm_getParameter, [sf('JcBasicOptionItemData', 'OPTION_ONE_THREE_VALUE')])])),
        do(send(fld(this, f_optionItem), jm_add, [send(fld(this, f_request), jm_getParameter, [sf('JcBasicOptionItemData', 'OPTION_ONE_FOUR_ITEM')])])),
        do(send(fld(this, f_optionValue), jm_add, [send(fld(this, f_request), jm_getParameter, [sf('JcBasicOptionItemData', 'OPTION_ONE_FOUR_VALUE')])])),
        do(send(fld(this, f_optionItem), jm_add, [send(fld(this, f_request), jm_getParameter, [sf('JcBasicOptionItemData', 'OPTION_ONE_FIVE_ITEM')])])),
        do(send(fld(this, f_optionValue), jm_add, [send(fld(this, f_request), jm_getParameter, [sf('JcBasicOptionItemData', 'OPTION_ONE_FIVE_VALUE')])])),
        do(send(fld(this, f_optionItem), jm_add, [send(fld(this, f_request), jm_getParameter, [sf('JcBasicOptionItemData', 'OPTION_ONE_SIX_ITEM')])])),
        do(send(fld(this, f_optionValue), jm_add, [send(fld(this, f_request), jm_getParameter, [sf('JcBasicOptionItemData', 'OPTION_ONE_SIX_VALUE')])])),
        do(send(fld(this, f_optionItem), jm_add, [send(fld(this, f_request), jm_getParameter, [sf('JcBasicOptionItemData', 'OPTION_ONE_SEVEN_ITEM')])])),
        do(send(fld(this, f_optionValue), jm_add, [send(fld(this, f_request), jm_getParameter, [sf('JcBasicOptionItemData', 'OPTION_ONE_SEVEN_VALUE')])])),
        do(send(fld(this, f_optionItem), jm_add, [send(fld(this, f_request), jm_getParameter, [sf('JcBasicOptionItemData', 'OPTION_ONE_EIGHT_ITEM')])])),
        do(send(fld(this, f_optionValue), jm_add, [send(fld(this, f_request), jm_getParameter, [sf('JcBasicOptionItemData', 'OPTION_ONE_EIGHT_VALUE')])])),
        do(send(fld(this, f_optionItem), jm_add, [send(fld(this, f_request), jm_getParameter, [sf('JcBasicOptionItemData', 'OPTION_ONE_NINE_ITEM')])])),
        do(send(fld(this, f_optionValue), jm_add, [send(fld(this, f_request), jm_getParameter, [sf('JcBasicOptionItemData', 'OPTION_ONE_NINE_VALUE')])])),
        set(fld(this, f_timeEntered), send(fld(this, f_request), jm_getParameter, [fld(scall('JcEntryData', jm_getInstance, []), f_TIMECREATED)])),
        set(fld(this, f_lastModified), send(fld(this, f_request), jm_getParameter, [fld(scall('JcEntryData', jm_getInstance, []), f_LASTMODIFIED)]))]).

    
jmethod('JcBasicOptionItemsRequestHelper', i, jm_getHashMap, [],
    [nop,
        local(l_values, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_values, jm_put, [fld(fld(this, f_basicItemData), f_ID), fld(this, f_id)])),
        do(send(l_values, jm_put, [sf('JcBasicOptionItemData', 'OPTION_ONE_ONE_ITEM'), send(fld(this, f_optionItem), jm_get, [0])])),
        do(send(l_values, jm_put, [sf('JcBasicOptionItemData', 'OPTION_ONE_ONE_VALUE'), send(fld(this, f_optionValue), jm_get, [0])])),
        do(send(l_values, jm_put, [sf('JcBasicOptionItemData', 'OPTION_ONE_TWO_ITEM'), send(fld(this, f_optionItem), jm_get, [1])])),
        do(send(l_values, jm_put, [sf('JcBasicOptionItemData', 'OPTION_ONE_TWO_VALUE'), send(fld(this, f_optionValue), jm_get, [1])])),
        do(send(l_values, jm_put, [sf('JcBasicOptionItemData', 'OPTION_ONE_THREE_ITEM'), send(fld(this, f_optionItem), jm_get, [2])])),
        do(send(l_values, jm_put, [sf('JcBasicOptionItemData', 'OPTION_ONE_THREE_VALUE'), send(fld(this, f_optionValue), jm_get, [2])])),
        do(send(l_values, jm_put, [sf('JcBasicOptionItemData', 'OPTION_ONE_FOUR_ITEM'), send(fld(this, f_optionItem), jm_get, [3])])),
        do(send(l_values, jm_put, [sf('JcBasicOptionItemData', 'OPTION_ONE_FOUR_VALUE'), send(fld(this, f_optionValue), jm_get, [3])])),
        do(send(l_values, jm_put, [sf('JcBasicOptionItemData', 'OPTION_ONE_FIVE_ITEM'), send(fld(this, f_optionItem), jm_get, [4])])),
        do(send(l_values, jm_put, [sf('JcBasicOptionItemData', 'OPTION_ONE_FIVE_VALUE'), send(fld(this, f_optionValue), jm_get, [4])])),
        do(send(l_values, jm_put, [sf('JcBasicOptionItemData', 'OPTION_ONE_SIX_ITEM'), send(fld(this, f_optionItem), jm_get, [5])])),
        do(send(l_values, jm_put, [sf('JcBasicOptionItemData', 'OPTION_ONE_SIX_VALUE'), send(fld(this, f_optionValue), jm_get, [5])])),
        do(send(l_values, jm_put, [sf('JcBasicOptionItemData', 'OPTION_ONE_SEVEN_ITEM'), send(fld(this, f_optionItem), jm_get, [6])])),
        do(send(l_values, jm_put, [sf('JcBasicOptionItemData', 'OPTION_ONE_SEVEN_VALUE'), send(fld(this, f_optionValue), jm_get, [6])])),
        do(send(l_values, jm_put, [sf('JcBasicOptionItemData', 'OPTION_ONE_EIGHT_ITEM'), send(fld(this, f_optionItem), jm_get, [7])])),
        do(send(l_values, jm_put, [sf('JcBasicOptionItemData', 'OPTION_ONE_EIGHT_VALUE'), send(fld(this, f_optionValue), jm_get, [7])])),
        do(send(l_values, jm_put, [sf('JcBasicOptionItemData', 'OPTION_ONE_NINE_ITEM'), send(fld(this, f_optionItem), jm_get, [8])])),
        do(send(l_values, jm_put, [sf('JcBasicOptionItemData', 'OPTION_ONE_NINE_VALUE'), send(fld(this, f_optionValue), jm_get, [8])])),
        local(l_calendar, scall('JcCalendar', jm_getInstance, [])),
        local(l_time, rt(newString, [send(send(l_calendar, jm_getTimeInMillis, []), jm_toString, [])])),
        do(send(l_values, jm_put, [fld(scall('JcEntryData', jm_getInstance, []), f_LASTMODIFIED), l_time])),
        ret(l_values)]).

    
jmethod('JcBasicOptionItemsRequestHelper', i, jm_insert, [],
    [nop,
        try([
            local(l_calendar, scall('JcCalendar', jm_getInstance, [])),
            local(l_time, rt(newString, [send(send(l_calendar, jm_getTimeInMillis, []), jm_toString, [])])),
            local(l_values, new('JcBasicArrayListD', [])),
            do(send(l_values, jm_add, [fld(this, f_id)])),
            local(l_size, send(fld(this, f_optionValue), jm_size, [])),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                do(send(l_values, jm_add, [send(fld(this, f_optionValue), jm_get, [l_index])])),
                do(send(l_values, jm_add, [send(fld(this, f_optionItem), jm_get, [l_index])]))]),
            do(send(l_values, jm_add, [l_time])),
            do(send(l_values, jm_add, [l_time])),
            do(send(send(scall('JcBasicOptionItemsEntityFactory', jm_getInstance, []), jm_getBasicOptionItemsEntityInstance, []), jm_insert, [l_values])),
            local(l_success, cat(str(cat(str("Successfully inserted "), str(fld(this, f_id)))), str(" into items table"))),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "insert()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, cat(str(cat(str("Failed to insert "), str(fld(this, f_id)))), str(" into items table"))),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "inserts()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcBasicOptionItemsRequestHelper', i, jm_delete, [],
    [nop,
        try([
            do(send(send(scall('JcBasicOptionItemsEntityFactory', jm_getInstance, []), jm_getBasicOptionItemsEntityInstance, []), jm_delete, [fld(this, f_id)])),
            local(l_success, "Successfully deleted"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "delete()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to delete"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "delete()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcBasicOptionItemsRequestHelper', i, jm_update, [],
    [nop,
        try([
            local(l_success, "Update Pricing Successful"),
            local(l_values, send(this, jm_getHashMap, [])),
            do(send(send(scall('JcBasicOptionItemsEntityFactory', jm_getInstance, []), jm_getBasicOptionItemsEntityInstance, []), jm_update, [l_values])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(new('JcStringMaker', []), jm_append, [fld(this, f_id)]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)]), jm_append, [l_success]), jm_toString, []), this, "update()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, cat(str("Failed to update: "), str(fld(this, f_id)))),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "update()", l_e]))], []),
            ret(l_error)])], none)]).

