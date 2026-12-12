% Generated Code Do Not Modify

jclass('JcBasicGroupItemsRequestHelper', 'JcModifyTable', [], [f_logUtil = null, f_basicItemData = null, f_request = null, f_id = null, f_itemOne = null, f_itemTwo = null, f_itemThree = null, f_itemFour = null, f_itemFive = null, f_itemSix = null, f_itemSeven = null, f_itemEight = null, f_itemNine = null, f_itemTen = null, f_timeEntered = null, f_lastModified = null], [], 'admin.taghelpers', class).

jmethod('JcBasicGroupItemsRequestHelper', s, jclinit, [],
    [nop,
        do(scall('JcModifyTable', jclinit, []))]).

    
jmethod('JcBasicGroupItemsRequestHelper', s, jnew, [l_hashMap, l_pageContext],
    [ret(alloc('JcBasicGroupItemsRequestHelper', jinit_JcBasicGroupItemsRequestHelper, [l_hashMap, l_pageContext], false))]).

jmethod('JcBasicGroupItemsRequestHelper', i, jinit_JcBasicGroupItemsRequestHelper, [l_hashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcModifyTable', jinit_JcModifyTable, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_basicItemData), scall('JcBasicItemData', jm_getInstance, [])),
        set(fld(this, f_request), send(l_pageContext, jm_getRequest, [])),
        do(send(this, jm_getFormData, []))]).

    
jmethod('JcBasicGroupItemsRequestHelper', i, jm_getFormData, [],
    [nop,
        set(fld(this, f_id), send(fld(this, f_request), jm_getParameter, [fld(fld(this, f_basicItemData), f_ID)])),
        set(fld(this, f_itemOne), send(fld(this, f_request), jm_getParameter, [sf('JcBasicGroupItemData', 'ITEM_ONE')])),
        set(fld(this, f_itemTwo), send(fld(this, f_request), jm_getParameter, [sf('JcBasicGroupItemData', 'ITEM_TWO')])),
        set(fld(this, f_itemThree), send(fld(this, f_request), jm_getParameter, [sf('JcBasicGroupItemData', 'ITEM_THREE')])),
        set(fld(this, f_itemFour), send(fld(this, f_request), jm_getParameter, [sf('JcBasicGroupItemData', 'ITEM_FOUR')])),
        set(fld(this, f_itemFive), send(fld(this, f_request), jm_getParameter, [sf('JcBasicGroupItemData', 'ITEM_FIVE')])),
        set(fld(this, f_itemSix), send(fld(this, f_request), jm_getParameter, [sf('JcBasicGroupItemData', 'ITEM_SIX')])),
        set(fld(this, f_itemSeven), send(fld(this, f_request), jm_getParameter, [sf('JcBasicGroupItemData', 'ITEM_SEVEN')])),
        set(fld(this, f_itemEight), send(fld(this, f_request), jm_getParameter, [sf('JcBasicGroupItemData', 'ITEM_EIGHT')])),
        set(fld(this, f_itemNine), send(fld(this, f_request), jm_getParameter, [sf('JcBasicGroupItemData', 'ITEM_NINE')])),
        set(fld(this, f_itemTen), send(fld(this, f_request), jm_getParameter, [sf('JcBasicGroupItemData', 'ITEM_TEN')])),
        set(fld(this, f_timeEntered), send(fld(this, f_request), jm_getParameter, [fld(scall('JcEntryData', jm_getInstance, []), f_TIMECREATED)])),
        set(fld(this, f_lastModified), send(fld(this, f_request), jm_getParameter, [fld(scall('JcEntryData', jm_getInstance, []), f_LASTMODIFIED)]))]).

    
jmethod('JcBasicGroupItemsRequestHelper', i, jm_getHashMap, [],
    [nop,
        local(l_values, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_values, jm_put, [fld(fld(this, f_basicItemData), f_ID), fld(this, f_id)])),
        do(send(l_values, jm_put, [sf('JcBasicGroupItemData', 'ITEM_ONE'), fld(this, f_itemOne)])),
        do(send(l_values, jm_put, [sf('JcBasicGroupItemData', 'ITEM_TWO'), fld(this, f_itemTwo)])),
        do(send(l_values, jm_put, [sf('JcBasicGroupItemData', 'ITEM_THREE'), fld(this, f_itemThree)])),
        do(send(l_values, jm_put, [sf('JcBasicGroupItemData', 'ITEM_FOUR'), fld(this, f_itemFour)])),
        do(send(l_values, jm_put, [sf('JcBasicGroupItemData', 'ITEM_FIVE'), fld(this, f_itemFive)])),
        do(send(l_values, jm_put, [sf('JcBasicGroupItemData', 'ITEM_SIX'), fld(this, f_itemSix)])),
        do(send(l_values, jm_put, [sf('JcBasicGroupItemData', 'ITEM_SEVEN'), fld(this, f_itemSeven)])),
        do(send(l_values, jm_put, [sf('JcBasicGroupItemData', 'ITEM_EIGHT'), fld(this, f_itemEight)])),
        do(send(l_values, jm_put, [sf('JcBasicGroupItemData', 'ITEM_NINE'), fld(this, f_itemNine)])),
        do(send(l_values, jm_put, [sf('JcBasicGroupItemData', 'ITEM_TEN'), fld(this, f_itemTen)])),
        local(l_calendar, scall('JcCalendar', jm_getInstance, [])),
        local(l_time, rt(newString, [send(send(l_calendar, jm_getTimeInMillis, []), jm_toString, [])])),
        do(send(l_values, jm_put, [fld(scall('JcEntryData', jm_getInstance, []), f_LASTMODIFIED), l_time])),
        ret(l_values)]).

    
jmethod('JcBasicGroupItemsRequestHelper', i, jm_insert, [],
    [nop,
        try([
            local(l_calendar, scall('JcCalendar', jm_getInstance, [])),
            local(l_time, rt(newString, [send(send(l_calendar, jm_getTimeInMillis, []), jm_toString, [])])),
            local(l_values, new('JcBasicArrayListD', [])),
            do(send(l_values, jm_add, [fld(this, f_id)])),
            do(send(l_values, jm_add, [fld(this, f_itemOne)])),
            do(send(l_values, jm_add, [fld(this, f_itemTwo)])),
            do(send(l_values, jm_add, [fld(this, f_itemThree)])),
            do(send(l_values, jm_add, [fld(this, f_itemFour)])),
            do(send(l_values, jm_add, [fld(this, f_itemFive)])),
            do(send(l_values, jm_add, [fld(this, f_itemSix)])),
            do(send(l_values, jm_add, [fld(this, f_itemSeven)])),
            do(send(l_values, jm_add, [fld(this, f_itemEight)])),
            do(send(l_values, jm_add, [fld(this, f_itemNine)])),
            do(send(l_values, jm_add, [fld(this, f_itemTen)])),
            do(send(l_values, jm_add, [l_time])),
            do(send(l_values, jm_add, [l_time])),
            do(send(send(scall('JcBasicGroupItemsEntityFactory', jm_getInstance, []), jm_getBasicGroupItemsEntityInstance, []), jm_insert, [l_values])),
            local(l_success, cat(str(cat(str("Successfully inserted "), str(fld(this, f_id)))), str(" into items table"))),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "insert()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, cat(str(cat(str("Failed to insert "), str(fld(this, f_id)))), str(" into items table"))),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "inserts()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcBasicGroupItemsRequestHelper', i, jm_delete, [],
    [nop,
        try([
            do(send(send(scall('JcBasicGroupItemsEntityFactory', jm_getInstance, []), jm_getBasicGroupItemsEntityInstance, []), jm_delete, [fld(this, f_id)])),
            local(l_success, "Successfully deleted"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "delete()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to delete"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "delete()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcBasicGroupItemsRequestHelper', i, jm_update, [],
    [nop,
        try([
            local(l_success, "Update Pricing Successful"),
            local(l_values, send(this, jm_getHashMap, [])),
            do(send(send(scall('JcBasicGroupItemsEntityFactory', jm_getInstance, []), jm_getBasicGroupItemsEntityInstance, []), jm_update, [l_values])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(new('JcStringMaker', []), jm_append, [fld(this, f_id)]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)]), jm_append, [l_success]), jm_toString, []), this, "update()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, cat(str("Failed to update: "), str(fld(this, f_id)))),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "update()", l_e]))], []),
            ret(l_error)])], none)]).

