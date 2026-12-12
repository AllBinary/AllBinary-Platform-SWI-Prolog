% Generated Code Do Not Modify

jclass('JcDateRangeOrderHistoryView', 'JcHttpStoreComponentView', ['JcValidationComponentInterface', 'JcDomNodeInterface'], [f_logUtil_DateRangeOrderHistoryView = null, f_VIEWALLORDERS = null, f_VIEWORDERSINLASTHOUR = null, f_VIEWORDERSINLASTDAY = null, f_VIEWORDERSINLASTWEEK = null, f_VIEWORDERSINLAST30DAYS = null, f_request = null, f_shipped = null, f_partiallyShipped = null, f_processing = null, f_preprocessing = null, f_cancelled = null, f_dateType = null, f_toDate = null, f_fromDate = null, f_fromYear = null, f_fromMonth = null, f_fromDay = null, f_fromHour = null, f_toYear = null, f_toMonth = null, f_toDay = null, f_toHour = null, f_command = null, f_ON = null, f_MAXLEN = 0], [], 'views.admin.orderhistory', class).

jmethod('JcDateRangeOrderHistoryView', s, jclinit, [],
    [nop,
        do(scall('JcHttpStoreComponentView', jclinit, []))]).

    
jmethod('JcDateRangeOrderHistoryView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcDateRangeOrderHistoryView', jinit_JcDateRangeOrderHistoryView, [l_transformInfoInterface], false))]).

jmethod('JcDateRangeOrderHistoryView', i, jinit_JcDateRangeOrderHistoryView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcHttpStoreComponentView', jinit_JcHttpStoreComponentView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_DateRangeOrderHistoryView), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_VIEWALLORDERS), "View All"),
        set(fld(this, f_VIEWORDERSINLASTHOUR), "Last Hour"),
        set(fld(this, f_VIEWORDERSINLASTDAY), "Last Day"),
        set(fld(this, f_VIEWORDERSINLASTWEEK), "Last Week"),
        set(fld(this, f_VIEWORDERSINLAST30DAYS), "30 Days"),
        set(fld(this, f_ON), "on"),
        set(fld(this, f_MAXLEN), 15),
        set(fld(this, f_request), send(send(this, jm_getPageContext, []), jm_getRequest, [])),
        do(send(this, jm_getFormData, []))]).

    
jmethod('JcDateRangeOrderHistoryView', i, jm_getFormData, [],
    [nop,
        set(fld(this, f_dateType), send(fld(this, f_request), jm_getParameter, [sf('JcOrderHistoryData', 'DATETYPE')])),
        set(fld(this, f_preprocessing), send(fld(this, f_request), jm_getParameter, [sf('JcOrderHistoryData', 'PREPROCESSINGNAME')])),
        set(fld(this, f_shipped), send(fld(this, f_request), jm_getParameter, [sf('JcOrderHistoryData', 'SHIPPEDNAME')])),
        set(fld(this, f_partiallyShipped), send(fld(this, f_request), jm_getParameter, [sf('JcOrderHistoryData', 'PARTIALLYSHIPPEDNAME')])),
        set(fld(this, f_processing), send(fld(this, f_request), jm_getParameter, [sf('JcOrderHistoryData', 'PROCESSINGNAME')])),
        set(fld(this, f_cancelled), send(fld(this, f_request), jm_getParameter, [sf('JcOrderHistoryData', 'CANCELLEDNAME')])),
        set(fld(this, f_fromYear), send(fld(this, f_request), jm_getParameter, [sf('JcOrderHistoryData', 'FROMYEAR')])),
        set(fld(this, f_fromMonth), send(fld(this, f_request), jm_getParameter, [sf('JcOrderHistoryData', 'FROMMONTH')])),
        set(fld(this, f_fromDay), send(fld(this, f_request), jm_getParameter, [sf('JcOrderHistoryData', 'FROMDAY')])),
        set(fld(this, f_fromHour), send(fld(this, f_request), jm_getParameter, [sf('JcOrderHistoryData', 'FROMHOUR')])),
        set(fld(this, f_toYear), send(fld(this, f_request), jm_getParameter, [sf('JcOrderHistoryData', 'TOYEAR')])),
        set(fld(this, f_toMonth), send(fld(this, f_request), jm_getParameter, [sf('JcOrderHistoryData', 'TOMONTH')])),
        set(fld(this, f_toDay), send(fld(this, f_request), jm_getParameter, [sf('JcOrderHistoryData', 'TODAY')])),
        set(fld(this, f_toHour), send(fld(this, f_request), jm_getParameter, [sf('JcOrderHistoryData', 'TOHOUR')])),
        set(fld(this, f_command), send(fld(this, f_request), jm_getParameter, [sf('JcGLOBALS2', 'ADMINCOMMAND')]))]).

    
jmethod('JcDateRangeOrderHistoryView', i, jm_addDomNodeInterfaces, [],
    [nop,
        do(send(this, jm_addDomNodeInterface, [this]))]).

    
jmethod('JcDateRangeOrderHistoryView', i, jm_view, [],
    [nop,
        try([
            do(send(this, jm_addDomNodeInterfaces, [])),
            ret(sup(this, 'JcHttpStoreComponentView', jm_view, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil_DateRangeOrderHistoryView), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view()", l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcDateRangeOrderHistoryView', i, jm_toXmlNode, [l_document],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                local(l_stringBuffer, new('JcStringMaker', [])),
                do(send(l_stringBuffer, jm_append, ["Attempt to View orders in (fromDate="])),
                do(send(l_stringBuffer, jm_append, [fld(this, f_fromDate)])),
                do(send(l_stringBuffer, jm_append, [",toDate="])),
                do(send(l_stringBuffer, jm_append, [fld(this, f_toDate)])),
                do(send(l_stringBuffer, jm_append, [") and status"])),
                do(send(fld(this, f_logUtil_DateRangeOrderHistoryView), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "view"]))], []),
            local(l_node, send(l_document, jm_createElement, [sf('JcOrderData', 'ORDERS')])),
            if(and(ne(fld(this, f_preprocessing), null), eq(send(fld(this, f_preprocessing), jm_compareTo, [fld(this, f_ON)]), 0)), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    do(send(fld(this, f_logUtil_DateRangeOrderHistoryView), jm_putF, ["Adding Preprocessing Orders", this, "toXmlNode"]))], []),
                local(l_orderHistoryVector, send(scall('JcOrderHistoryEntityFactory', jm_getInstance, []), jm_getOrders, [sf('JcOrderHistoryData', 'PREPROCESSING'), fld(this, f_fromDate), fld(this, f_toDate)])),
                local(l_size, send(l_orderHistoryVector, jm_size, [])),
                for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                    local(l_orderHistory, send(l_orderHistoryVector, jm_get, [l_index])),
                    do(send(l_node, jm_appendChild, [send(l_orderHistory, jm_toXmlNode, [l_document])]))])], []),
            if(and(ne(fld(this, f_shipped), null), eq(send(fld(this, f_shipped), jm_compareTo, [fld(this, f_ON)]), 0)), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    do(send(fld(this, f_logUtil_DateRangeOrderHistoryView), jm_putF, ["Adding Shipped Orders", this, "toXmlNode"]))], []),
                local(l_orderHistoryVector, send(scall('JcOrderHistoryEntityFactory', jm_getInstance, []), jm_getOrders, [sf('JcOrderHistoryData', 'SHIPPED'), fld(this, f_fromDate), fld(this, f_toDate)])),
                local(l_size, send(l_orderHistoryVector, jm_size, [])),
                for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                    local(l_orderHistory, send(l_orderHistoryVector, jm_get, [l_index])),
                    do(send(l_node, jm_appendChild, [send(l_orderHistory, jm_toXmlNode, [l_document])]))])], []),
            if(and(ne(fld(this, f_partiallyShipped), null), eq(send(fld(this, f_partiallyShipped), jm_compareTo, [fld(this, f_ON)]), 0)), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    do(send(fld(this, f_logUtil_DateRangeOrderHistoryView), jm_putF, ["Adding Partially Shipped Orders", this, "toDomNode"]))], []),
                local(l_orderHistoryVector, send(scall('JcOrderHistoryEntityFactory', jm_getInstance, []), jm_getOrders, [sf('JcOrderHistoryData', 'PARTIALLYSHIPPED'), fld(this, f_fromDate), fld(this, f_toDate)])),
                local(l_size, send(l_orderHistoryVector, jm_size, [])),
                for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                    local(l_orderHistory, send(l_orderHistoryVector, jm_get, [l_index])),
                    do(send(l_node, jm_appendChild, [send(l_orderHistory, jm_toXmlNode, [l_document])]))])], []),
            if(and(ne(fld(this, f_processing), null), eq(send(fld(this, f_processing), jm_compareTo, [fld(this, f_ON)]), 0)), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    do(send(fld(this, f_logUtil_DateRangeOrderHistoryView), jm_putF, ["Adding Processing Orders", this, "toXmlNode"]))], []),
                local(l_orderHistoryVector, send(scall('JcOrderHistoryEntityFactory', jm_getInstance, []), jm_getOrders, [sf('JcOrderHistoryData', 'PROCESSING'), fld(this, f_fromDate), fld(this, f_toDate)])),
                local(l_size, send(l_orderHistoryVector, jm_size, [])),
                for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                    local(l_orderHistory, send(l_orderHistoryVector, jm_get, [l_index])),
                    do(send(l_node, jm_appendChild, [send(l_orderHistory, jm_toXmlNode, [l_document])]))])], []),
            if(and(ne(fld(this, f_cancelled), null), eq(send(fld(this, f_cancelled), jm_compareTo, [fld(this, f_ON)]), 0)), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    do(send(fld(this, f_logUtil_DateRangeOrderHistoryView), jm_putF, ["Adding Cancelled Orders", this, "view"]))], []),
                local(l_orderHistoryVector, send(scall('JcOrderHistoryEntityFactory', jm_getInstance, []), jm_getOrders, [sf('JcOrderHistoryData', 'CANCELLED'), fld(this, f_fromDate), fld(this, f_toDate)])),
                local(l_size, send(l_orderHistoryVector, jm_size, [])),
                for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                    local(l_orderHistory, send(l_orderHistoryVector, jm_get, [l_index])),
                    do(send(l_node, jm_appendChild, [send(l_orderHistory, jm_toXmlNode, [l_document])]))])], []),
            do(send(l_node, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcOrderHistoryData', 'PREPROCESSINGNAME'), sf('JcOrderHistoryData', 'PREPROCESSING')])])),
            do(send(l_node, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcOrderHistoryData', 'PROCESSINGNAME'), sf('JcOrderHistoryData', 'PROCESSING')])])),
            do(send(l_node, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcOrderHistoryData', 'CANCELLEDNAME'), sf('JcOrderHistoryData', 'CANCELLED')])])),
            do(send(l_node, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcOrderHistoryData', 'PARTIALLYSHIPPEDNAME'), sf('JcOrderHistoryData', 'PARTIALLYSHIPPED')])])),
            do(send(l_node, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcOrderHistoryData', 'SHIPPEDNAME'), sf('JcOrderHistoryData', 'SHIPPED')])])),
            do(send(l_node, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcGLOBALS2', 'VIEWNAME'), sf('JcGLOBALS2', 'VIEW')])])),
            ret(l_node)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_XSLLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil_DateRangeOrderHistoryView), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "toXmlNode", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcDateRangeOrderHistoryView', i, jm_isValid, [],
    [nop,
        try([
            local(l_isValid, true),
            if(or(eq(fld(this, f_dateType), null), and(ne(send(fld(this, f_dateType), jm_compareTo, [sf('JcOrderHistoryData', 'TYPELONG')]), 0), ne(send(fld(this, f_dateType), jm_compareTo, [sf('JcOrderHistoryData', 'TYPECAESAR')]), 0))), [
                set(l_isValid, false)], []),
            if(ne(fld(this, f_dateType), null), [
                if(eq(send(fld(this, f_dateType), jm_compareTo, [sf('JcOrderHistoryData', 'TYPELONG')]), 0), [
                    local(l_calendar, scall('JcCalendar', jm_getInstance, [])),
                    local(l_currentTime, send(l_calendar, jm_getTimeInMillis, [])),
                    local(l_rangeDate, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
                    if(eq(send(fld(this, f_command), jm_compareTo, [fld(this, f_VIEWORDERSINLASTHOUR)]), 0), [
                        local(l_oneHour, bin(l, mul, bin(l, mul, 60, 60), 1000)),
                        set(l_rangeDate, send(l_oneHour, jm_toString, []))], [
                        if(eq(send(fld(this, f_command), jm_compareTo, [fld(this, f_VIEWORDERSINLASTDAY)]), 0), [
                        local(l_oneDay, bin(l, mul, bin(l, mul, bin(l, mul, 24, 60), 60), 1000)),
                        set(l_rangeDate, send(l_oneDay, jm_toString, []))], [
                        if(eq(send(fld(this, f_command), jm_compareTo, [fld(this, f_VIEWORDERSINLASTWEEK)]), 0), [
                        local(l_oneWeek, bin(l, mul, bin(l, mul, bin(l, mul, bin(l, mul, 7, 24), 60), 60), 1000)),
                        set(l_rangeDate, send(l_oneWeek, jm_toString, []))], [
                        if(eq(send(fld(this, f_command), jm_compareTo, [fld(this, f_VIEWORDERSINLAST30DAYS)]), 0), [
                        local(l_thirtyDays, bin(l, mul, bin(l, mul, bin(l, mul, bin(l, mul, 30, 24), 60), 60), 1000)),
                        set(l_rangeDate, send(l_thirtyDays, jm_toString, []))], [
                        if(eq(send(fld(this, f_command), jm_compareTo, [fld(this, f_VIEWALLORDERS)]), 0), [
                        set(l_rangeDate, send(l_currentTime, jm_toString, []))], [])])])])]),
                    local(l_rangeDateLong, send(l_rangeDate, jm_longValue, [])),
                    set(fld(this, f_fromDate), send(bin(l, sub, l_currentTime, l_rangeDateLong), jm_toString, [])),
                    local(l_time, rt(newString, [send(l_currentTime, jm_toString, [])])),
                    set(fld(this, f_toDate), l_time)], [
                    if(eq(send(fld(this, f_dateType), jm_compareTo, [sf('JcOrderHistoryData', 'TYPECAESAR')]), 0), [
                    local(l_calendar, scall('JcCalendar', jm_getInstance, [])),
                    do(send(scall('JcTimeUtil', jm_getInstance, []), jm_setCalendar, [l_calendar, fld(this, f_fromYear), fld(this, f_fromMonth), fld(this, f_fromDay), fld(this, f_fromHour)])),
                    set(fld(this, f_fromDate), send(send(l_calendar, jm_getTimeInMillis, []), jm_toString, [])),
                    do(send(scall('JcTimeUtil', jm_getInstance, []), jm_setCalendar, [l_calendar, fld(this, f_toYear), fld(this, f_toMonth), fld(this, f_toDay), fld(this, f_toHour)])),
                    set(fld(this, f_toDate), send(send(l_calendar, jm_getTimeInMillis, []), jm_toString, []))], [])]),
                if(or(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [fld(this, f_toDate)]), cmp(gt, send(fld(this, f_toDate), jm_length, []), fld(this, f_MAXLEN))), [
                    set(l_isValid, false)], []),
                if(or(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [fld(this, f_fromDate)]), cmp(gt, send(fld(this, f_fromDate), jm_length, []), fld(this, f_MAXLEN))), [
                    set(l_isValid, false)], [])], []),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                local(l_stringBuffer, new('JcStringMaker', [])),
                do(send(l_stringBuffer, jm_append, ["Attempt to View orders in (fromDate="])),
                do(send(l_stringBuffer, jm_append, [fld(this, f_fromDate)])),
                do(send(l_stringBuffer, jm_append, [",toDate="])),
                do(send(l_stringBuffer, jm_append, [fld(this, f_toDate)])),
                do(send(l_stringBuffer, jm_append, [")"])),
                do(send(fld(this, f_logUtil_DateRangeOrderHistoryView), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
            ret(l_isValid)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil_DateRangeOrderHistoryView), jm_put, ["Exception in validation", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcDateRangeOrderHistoryView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcDateRangeOrderHistoryView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcDateRangeOrderHistoryView', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_result, new('JcStringMaker', [])),
            if(or(eq(fld(this, f_dateType), null), and(ne(send(fld(this, f_dateType), jm_compareTo, [sf('JcOrderHistoryData', 'TYPELONG')]), 0), ne(send(fld(this, f_dateType), jm_compareTo, [sf('JcOrderHistoryData', 'TYPECAESAR')]), 0))), [
                do(send(l_result, jm_append, ["DATETYPE not recognized"]))], []),
            if(or(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [fld(this, f_toDate)]), cmp(gt, send(fld(this, f_toDate), jm_length, []), fld(this, f_MAXLEN))), [
                do(send(l_result, jm_append, ["Invalid To Date"]))], []),
            if(or(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [fld(this, f_fromDate)]), cmp(gt, send(fld(this, f_fromDate), jm_length, []), fld(this, f_MAXLEN))), [
                do(send(l_result, jm_append, ["Invalid From Date"]))], []),
            ret(send(l_result, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_DateRangeOrderHistoryView), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Getting Validation Info")])], none)]).

    
jmethod('JcDateRangeOrderHistoryView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcHttpStoreComponentView', jm_getTransformInfoInterface, []))]).

