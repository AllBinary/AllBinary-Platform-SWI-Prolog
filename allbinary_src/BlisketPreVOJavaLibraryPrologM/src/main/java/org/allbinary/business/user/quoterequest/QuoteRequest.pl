% Generated Code Do Not Modify

jclass('JcQuoteRequest', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_id = null, f_userName = null, f_projectInfo = null, f_userComments = null, f_budget = null, f_timeFrame = null, f_comments = null], [], 'org.allbinary.business.user.quoterequest', class).

jmethod('JcQuoteRequest', s, jclinit, [],
    [nop]).

    
jmethod('JcQuoteRequest', s, jnew, [l_userName, l_request],
    [ret(alloc('JcQuoteRequest', jinit_JcQuoteRequest, [l_userName, l_request], false))]).

jmethod('JcQuoteRequest', i, jinit_JcQuoteRequest, [l_userName, l_request],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        local(l_quoteRequestData, scall('JcQuoteRequestData', jm_getInstance, [])),
        set(fld(this, f_id), send(new('JcQuoteRequestIdGenerator', []), jm_getNext, [])),
        do(send(this, jm_setUserName, [l_userName])),
        do(send(this, jm_setProjectInfo, [send(l_request, jm_getParameter, [fld(l_quoteRequestData, f_PROJECT_INFO)])])),
        do(send(this, jm_setUserComments, [send(l_request, jm_getParameter, [fld(l_quoteRequestData, f_CUSTOMER_COMMENTS)])])),
        do(send(this, jm_setBudget, [send(l_request, jm_getParameter, [fld(l_quoteRequestData, f_BUDGET)])])),
        do(send(this, jm_setTimeFrame, [send(l_request, jm_getParameter, [fld(l_quoteRequestData, f_TIMEFRAME)])])),
        do(send(this, jm_setComments, [send(l_request, jm_getParameter, [fld(l_quoteRequestData, f_COMMENTS)])])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPER)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Created with: "), str(send(this, jm_toHashMap, []))), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], [])]).

    
jmethod('JcQuoteRequest', s, jnew, [l_hashMap],
    [ret(alloc('JcQuoteRequest', jinit_JcQuoteRequest, [l_hashMap], false))]).

jmethod('JcQuoteRequest', i, jinit_JcQuoteRequest, [l_hashMap],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        local(l_quoteRequestData, scall('JcQuoteRequestData', jm_getInstance, [])),
        set(fld(this, f_id), send(l_hashMap, jm_get, [fld(l_quoteRequestData, f_ID)])),
        do(send(this, jm_setUserName, [send(l_hashMap, jm_get, [sf('JcUserData', 'USERNAME')])])),
        do(send(this, jm_setProjectInfo, [send(l_hashMap, jm_get, [fld(l_quoteRequestData, f_PROJECT_INFO)])])),
        do(send(this, jm_setUserComments, [send(l_hashMap, jm_get, [fld(l_quoteRequestData, f_CUSTOMER_COMMENTS)])])),
        do(send(this, jm_setBudget, [send(l_hashMap, jm_get, [fld(l_quoteRequestData, f_BUDGET)])])),
        do(send(this, jm_setTimeFrame, [send(l_hashMap, jm_get, [fld(l_quoteRequestData, f_TIMEFRAME)])])),
        do(send(this, jm_setComments, [send(l_hashMap, jm_get, [fld(l_quoteRequestData, f_COMMENTS)])])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPER)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Created with: "), str(send(this, jm_toHashMap, []))), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], [])]).

    
jmethod('JcQuoteRequest', i, jm_isValid, [],
    [nop,
        try([
            local(l_valid, true),
            if(or(or(eq(fld(this, f_userName), null), cmp(lt, send(fld(this, f_userName), jm_length, []), 4)), cmp(gt, send(fld(this, f_userName), jm_length, []), 250)), [
                set(l_valid, false)], []),
            if(or(or(eq(fld(this, f_projectInfo), null), cmp(lt, send(fld(this, f_projectInfo), jm_length, []), 0)), cmp(gt, send(fld(this, f_projectInfo), jm_length, []), sf('JcAbSqlData', 'MAXBLOB'))), [
                set(l_valid, false)], []),
            if(or(or(eq(fld(this, f_userComments), null), cmp(lt, send(fld(this, f_userComments), jm_length, []), 0)), cmp(gt, send(fld(this, f_userComments), jm_length, []), sf('JcAbSqlData', 'MAXBLOB'))), [
                set(l_valid, false)], []),
            if(or(or(eq(fld(this, f_budget), null), cmp(lt, send(fld(this, f_budget), jm_length, []), 0)), cmp(gt, send(fld(this, f_budget), jm_length, []), sf('JcAbSqlData', 'MAXBLOB'))), [
                set(l_valid, false)], []),
            if(or(or(eq(fld(this, f_timeFrame), null), cmp(lt, send(fld(this, f_timeFrame), jm_length, []), 0)), cmp(gt, send(fld(this, f_timeFrame), jm_length, []), sf('JcAbSqlData', 'MAXBLOB'))), [
                set(l_valid, false)], []),
            if(or(or(eq(fld(this, f_comments), null), cmp(lt, send(fld(this, f_comments), jm_length, []), 0)), cmp(gt, send(fld(this, f_comments), jm_length, []), sf('JcAbSqlData', 'MAXBLOB'))), [
                set(l_valid, false)], []),
            ret(l_valid)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Failed to validate form", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcQuoteRequest', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            if(or(or(eq(fld(this, f_userName), null), cmp(lt, send(fld(this, f_userName), jm_length, []), 4)), cmp(gt, send(fld(this, f_userName), jm_length, []), 250)), [
                do(send(l_stringBuffer, jm_append, ["Please enter a User Name with more than 4 characters.<br>"]))], []),
            if(or(or(eq(fld(this, f_projectInfo), null), cmp(lt, send(fld(this, f_projectInfo), jm_length, []), 0)), cmp(gt, send(fld(this, f_projectInfo), jm_length, []), sf('JcAbSqlData', 'MAXBLOB'))), [
                do(send(l_stringBuffer, jm_append, [cat(str(cat(str("Please enter Project Info with less than "), str(sf('JcAbSqlData', 'MAXBLOB')))), str(" characters.<br>"))]))], []),
            if(or(or(eq(fld(this, f_userComments), null), cmp(lt, send(fld(this, f_userComments), jm_length, []), 0)), cmp(gt, send(fld(this, f_userComments), jm_length, []), sf('JcAbSqlData', 'MAXBLOB'))), [
                do(send(l_stringBuffer, jm_append, [cat(str(cat(str("Please enter User Comments with less than "), str(sf('JcAbSqlData', 'MAXBLOB')))), str(" characters.<br>"))]))], []),
            if(or(or(eq(fld(this, f_budget), null), cmp(lt, send(fld(this, f_budget), jm_length, []), 0)), cmp(gt, send(fld(this, f_budget), jm_length, []), sf('JcAbSqlData', 'MAXBLOB'))), [
                do(send(l_stringBuffer, jm_append, [cat(str(cat(str("Please enter Budget with less than "), str(sf('JcAbSqlData', 'MAXBLOB')))), str(" characters.<br>"))]))], []),
            if(or(or(eq(fld(this, f_timeFrame), null), cmp(lt, send(fld(this, f_timeFrame), jm_length, []), 0)), cmp(gt, send(fld(this, f_timeFrame), jm_length, []), sf('JcAbSqlData', 'MAXBLOB'))), [
                do(send(l_stringBuffer, jm_append, [cat(str(cat(str("Please enter time frame with less than "), str(sf('JcAbSqlData', 'MAXBLOB')))), str(" characters.<br>"))]))], []),
            if(or(or(eq(fld(this, f_comments), null), cmp(lt, send(fld(this, f_comments), jm_length, []), 0)), cmp(gt, send(fld(this, f_comments), jm_length, []), sf('JcAbSqlData', 'MAXBLOB'))), [
                do(send(l_stringBuffer, jm_append, [cat(str(cat(str("Please enter comments with less than "), str(sf('JcAbSqlData', 'MAXBLOB')))), str(" characters.<br>"))]))], []),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Validating Form")])], none)]).

    
jmethod('JcQuoteRequest', i, jm_toVector, [],
    [nop,
        local(l_values, new('JcBasicArrayListD', [])),
        do(send(l_values, jm_add, [fld(this, f_id)])),
        do(send(l_values, jm_add, [fld(this, f_userName)])),
        do(send(l_values, jm_add, [fld(this, f_projectInfo)])),
        do(send(l_values, jm_add, [fld(this, f_userComments)])),
        do(send(l_values, jm_add, [fld(this, f_budget)])),
        do(send(l_values, jm_add, [fld(this, f_timeFrame)])),
        do(send(l_values, jm_add, [fld(this, f_comments)])),
        local(l_calendar, scall('JcCalendar', jm_getInstance, [])),
        local(l_time, rt(newString, [send(send(l_calendar, jm_getTimeInMillis, []), jm_toString, [])])),
        do(send(l_values, jm_add, [l_time])),
        do(send(l_values, jm_add, [l_time])),
        ret(l_values)]).

    
jmethod('JcQuoteRequest', i, jm_toHashMap, [],
    [nop,
        local(l_quoteRequestData, scall('JcQuoteRequestData', jm_getInstance, [])),
        local(l_values, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_values, jm_put, [sf('JcUserData', 'USERNAME'), fld(this, f_userName)])),
        do(send(l_values, jm_put, [fld(l_quoteRequestData, f_PROJECT_INFO), fld(this, f_projectInfo)])),
        do(send(l_values, jm_put, [fld(l_quoteRequestData, f_CUSTOMER_COMMENTS), fld(this, f_userComments)])),
        do(send(l_values, jm_put, [fld(l_quoteRequestData, f_BUDGET), fld(this, f_budget)])),
        do(send(l_values, jm_put, [fld(l_quoteRequestData, f_TIMEFRAME), fld(this, f_timeFrame)])),
        do(send(l_values, jm_put, [fld(l_quoteRequestData, f_COMMENTS), fld(this, f_comments)])),
        local(l_calendar, scall('JcCalendar', jm_getInstance, [])),
        local(l_time, rt(newString, [send(send(l_calendar, jm_getTimeInMillis, []), jm_toString, [])])),
        do(send(l_values, jm_put, [fld(scall('JcEntryData', jm_getInstance, []), f_LASTMODIFIED), l_time])),
        ret(l_values)]).

    
jmethod('JcQuoteRequest', i, jm_setUserName, [l_value],
    [nop,
        set(fld(this, f_userName), l_value)]).

    
jmethod('JcQuoteRequest', i, jm_setProjectInfo, [l_value],
    [nop,
        set(fld(this, f_projectInfo), l_value)]).

    
jmethod('JcQuoteRequest', i, jm_setUserComments, [l_value],
    [nop,
        set(fld(this, f_userComments), l_value)]).

    
jmethod('JcQuoteRequest', i, jm_setBudget, [l_value],
    [nop,
        set(fld(this, f_budget), l_value)]).

    
jmethod('JcQuoteRequest', i, jm_setTimeFrame, [l_value],
    [nop,
        set(fld(this, f_timeFrame), l_value)]).

    
jmethod('JcQuoteRequest', i, jm_setComments, [l_value],
    [nop,
        set(fld(this, f_comments), l_value),
        local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
        if(eq(fld(this, f_comments), null), [
            set(fld(this, f_comments), fld(l_stringUtil, f_EMPTY_STRING))], [])]).

    
jmethod('JcQuoteRequest', i, jm_getUserName, [],
    [nop,
        ret(fld(this, f_userName))]).

    
jmethod('JcQuoteRequest', i, jm_getProjectInfo, [],
    [nop,
        ret(fld(this, f_projectInfo))]).

    
jmethod('JcQuoteRequest', i, jm_getUserComments, [],
    [nop,
        ret(fld(this, f_userComments))]).

    
jmethod('JcQuoteRequest', i, jm_getBudget, [],
    [nop,
        ret(fld(this, f_budget))]).

    
jmethod('JcQuoteRequest', i, jm_getTimeFrame, [],
    [nop,
        ret(fld(this, f_timeFrame))]).

    
jmethod('JcQuoteRequest', i, jm_getComments, [],
    [nop,
        ret(fld(this, f_comments))]).

