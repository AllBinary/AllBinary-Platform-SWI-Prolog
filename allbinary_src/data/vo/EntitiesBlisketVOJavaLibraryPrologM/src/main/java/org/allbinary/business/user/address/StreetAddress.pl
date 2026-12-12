% Generated Code Do Not Modify

jclass('JcStreetAddress', 'JObject', [], [f_logUtil = null, f_id = null, f_name = null, f_street = null, f_city = null, f_state = null, f_code = null, f_country = null, f_isDefault = false], [], 'org.allbinary.business.user.address', class).

jmethod('JcStreetAddress', s, jclinit, [],
    [nop]).

    
jmethod('JcStreetAddress', s, jnew, [],
    [ret(alloc('JcStreetAddress', jinit_JcStreetAddress, [], false))]).

jmethod('JcStreetAddress', i, jinit_JcStreetAddress, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_isDefault), false)]).

    
jmethod('JcStreetAddress', s, jnew, [l_node],
    [ret(alloc('JcStreetAddress', jinit_JcStreetAddress, [l_node], false))]).

jmethod('JcStreetAddress', i, jinit_JcStreetAddress, [l_node],
    [ret(overload(this, [jinit_JcStreetAddress__1, jinit_JcStreetAddress__2, jinit_JcStreetAddress__3, jinit_JcStreetAddress__4], [['L:JcNode'], ['L:JcStreetAddress'], ['L:JcHttpServletRequest'], ['L:JcHashMap']], [l_node]))]).

jmethod('JcStreetAddress', i, jinit_JcStreetAddress__1, [l_node],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_isDefault), false),
        local(l_nameNode, scall('JcDomSearchHelper', jm_getNode, [sf('JcStreetAddressData', 'NAME'), send(l_node, jm_getChildNodes, [])])),
        set(fld(this, f_name), scall('JcDomNodeHelper', jm_getTextNodeValue, [l_nameNode])),
        local(l_streetNode, scall('JcDomSearchHelper', jm_getNode, [sf('JcStreetAddressData', 'STREET'), send(l_node, jm_getChildNodes, [])])),
        set(fld(this, f_street), scall('JcDomNodeHelper', jm_getTextNodeValue, [l_streetNode])),
        local(l_cityNode, scall('JcDomSearchHelper', jm_getNode, [sf('JcStreetAddressData', 'CITY'), send(l_node, jm_getChildNodes, [])])),
        set(fld(this, f_city), scall('JcDomNodeHelper', jm_getTextNodeValue, [l_cityNode])),
        local(l_stateNode, scall('JcDomSearchHelper', jm_getNode, [sf('JcStreetAddressData', 'STATE'), send(l_node, jm_getChildNodes, [])])),
        set(fld(this, f_state), scall('JcDomNodeHelper', jm_getTextNodeValue, [l_stateNode])),
        local(l_codeNode, scall('JcDomSearchHelper', jm_getNode, [sf('JcStreetAddressData', 'CODE'), send(l_node, jm_getChildNodes, [])])),
        set(fld(this, f_code), scall('JcDomNodeHelper', jm_getTextNodeValue, [l_codeNode])),
        local(l_countryNode, scall('JcDomSearchHelper', jm_getNode, [sf('JcStreetAddressData', 'COUNTRY'), send(l_node, jm_getChildNodes, [])])),
        set(fld(this, f_country), scall('JcDomNodeHelper', jm_getTextNodeValue, [l_countryNode])),
        do(send(this, jm_log, []))]).

    
jmethod('JcStreetAddress', i, jinit_JcStreetAddress__2, [l_streetAddress],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_isDefault), false),
        set(fld(this, f_id), send(l_streetAddress, jm_getId, [])),
        set(fld(this, f_name), send(l_streetAddress, jm_getName, [])),
        set(fld(this, f_street), send(l_streetAddress, jm_getStreet, [])),
        set(fld(this, f_city), send(l_streetAddress, jm_getCity, [])),
        set(fld(this, f_state), send(l_streetAddress, jm_getState, [])),
        set(fld(this, f_code), send(l_streetAddress, jm_getCode, [])),
        set(fld(this, f_country), send(l_streetAddress, jm_getCountry, [])),
        set(fld(this, f_isDefault), send(l_streetAddress, jm_isDefault, [])),
        do(send(this, jm_log, []))]).

    
jmethod('JcStreetAddress', i, jinit_JcStreetAddress__3, [l_request],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_isDefault), false),
        do(send(this, jm_setId, [send(l_request, jm_getParameter, [sf('JcStreetAddressData', 'ID')])])),
        do(send(this, jm_setName, [send(l_request, jm_getParameter, [sf('JcStreetAddressData', 'NAME')])])),
        do(send(this, jm_setStreet, [send(l_request, jm_getParameter, [sf('JcStreetAddressData', 'STREET')])])),
        do(send(this, jm_setCity, [send(l_request, jm_getParameter, [sf('JcStreetAddressData', 'CITY')])])),
        do(send(this, jm_setState, [send(l_request, jm_getParameter, [sf('JcStreetAddressData', 'STATE')])])),
        do(send(this, jm_setCode, [send(l_request, jm_getParameter, [sf('JcStreetAddressData', 'CODE')])])),
        do(send(this, jm_setCountry, [send(l_request, jm_getParameter, [sf('JcStreetAddressData', 'COUNTRY')])])),
        do(send(this, jm_log, []))]).

    
jmethod('JcStreetAddress', s, jnew, [l_name, l_street, l_city, l_state, l_code, l_country],
    [ret(alloc('JcStreetAddress', jinit_JcStreetAddress, [l_name, l_street, l_city, l_state, l_code, l_country], false))]).

jmethod('JcStreetAddress', i, jinit_JcStreetAddress, [l_name, l_street, l_city, l_state, l_code, l_country],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_isDefault), false),
        set(fld(this, f_name), l_name),
        set(fld(this, f_street), l_street),
        set(fld(this, f_city), l_city),
        set(fld(this, f_state), l_state),
        set(fld(this, f_code), l_code),
        set(fld(this, f_country), l_country),
        do(send(this, jm_log, []))]).

    
jmethod('JcStreetAddress', i, jinit_JcStreetAddress__4, [l_address],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_isDefault), false),
        set(fld(this, f_id), send(l_address, jm_get, [sf('JcStreetAddressData', 'ID')])),
        set(fld(this, f_name), send(l_address, jm_get, [sf('JcStreetAddressData', 'NAME')])),
        set(fld(this, f_street), send(l_address, jm_get, [sf('JcStreetAddressData', 'STREET')])),
        set(fld(this, f_city), send(l_address, jm_get, [sf('JcStreetAddressData', 'CITY')])),
        set(fld(this, f_state), send(l_address, jm_get, [sf('JcStreetAddressData', 'STATE')])),
        set(fld(this, f_code), send(l_address, jm_get, [sf('JcStreetAddressData', 'CODE')])),
        set(fld(this, f_country), send(l_address, jm_get, [sf('JcStreetAddressData', 'COUNTRY')])),
        local(l_def, send(l_address, jm_get, [sf('JcStreetAddressData', 'DEFAULT')])),
        if(and(ne(l_def, null), eq(send(l_def, jm_compareTo, [sf('JcStreetAddressData', 'DEFAULT')]), 0)), [
            set(fld(this, f_isDefault), true)], [
            set(fld(this, f_isDefault), false)]),
        do(send(this, jm_log, []))]).

    
jmethod('JcStreetAddress', i, jm_log, [],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str(jesc("Created Address: \\n")), str(send(this, jm_toHashMap, []))), this, "log"]))], [])]).

    
jmethod('JcStreetAddress', i, jm_setId, [l_id],
    [nop,
        set(fld(this, f_id), l_id)]).

    
jmethod('JcStreetAddress', i, jm_setName, [l_name],
    [nop,
        set(fld(this, f_name), l_name)]).

    
jmethod('JcStreetAddress', i, jm_setStreet, [l_value],
    [nop,
        set(fld(this, f_street), l_value)]).

    
jmethod('JcStreetAddress', i, jm_setCity, [l_value],
    [nop,
        set(fld(this, f_city), l_value)]).

    
jmethod('JcStreetAddress', i, jm_setState, [l_value],
    [nop,
        set(fld(this, f_state), l_value)]).

    
jmethod('JcStreetAddress', i, jm_setCode, [l_value],
    [nop,
        set(fld(this, f_code), l_value)]).

    
jmethod('JcStreetAddress', i, jm_setCountry, [l_value],
    [nop,
        set(fld(this, f_country), l_value)]).

    
jmethod('JcStreetAddress', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcStreetAddress', i, jm_getStreet, [],
    [nop,
        ret(fld(this, f_street))]).

    
jmethod('JcStreetAddress', i, jm_getCity, [],
    [nop,
        ret(fld(this, f_city))]).

    
jmethod('JcStreetAddress', i, jm_getState, [],
    [nop,
        ret(fld(this, f_state))]).

    
jmethod('JcStreetAddress', i, jm_getCode, [],
    [nop,
        ret(fld(this, f_code))]).

    
jmethod('JcStreetAddress', i, jm_getCountry, [],
    [nop,
        ret(fld(this, f_country))]).

    
jmethod('JcStreetAddress', i, jm_getId, [],
    [nop,
        ret(fld(this, f_id))]).

    
jmethod('JcStreetAddress', i, jm_isDefault, [],
    [nop,
        ret(fld(this, f_isDefault))]).

    
jmethod('JcStreetAddress', i, jm_isEmpty, [],
    [nop,
        local(l_EMPTY_STRING, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        if(and(and(and(and(and(and(and(and(and(and(and(eq(send(this, jm_getName, []), null), eq(send(send(this, jm_getName, []), jm_compareTo, [l_EMPTY_STRING]), 0)), eq(send(this, jm_getStreet, []), null)), eq(send(send(this, jm_getStreet, []), jm_compareTo, [l_EMPTY_STRING]), 0)), eq(send(this, jm_getCity, []), null)), eq(send(send(this, jm_getCity, []), jm_compareTo, [l_EMPTY_STRING]), 0)), eq(send(this, jm_getState, []), null)), eq(send(send(this, jm_getState, []), jm_compareTo, [l_EMPTY_STRING]), 0)), eq(send(this, jm_getCode, []), null)), eq(send(send(this, jm_getCode, []), jm_compareTo, [l_EMPTY_STRING]), 0)), eq(send(this, jm_getCountry, []), null)), eq(send(send(this, jm_getCountry, []), jm_compareTo, [l_EMPTY_STRING]), 0)), [
            ret(true)], []),
        ret(false)]).

    
jmethod('JcStreetAddress', i, jm_isValid, [],
    [nop,
        local(l_EMPTY_STRING, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        if(or(or(or(or(or(or(or(or(or(or(or(eq(send(this, jm_getName, []), null), eq(send(send(this, jm_getName, []), jm_compareTo, [l_EMPTY_STRING]), 0)), eq(send(this, jm_getStreet, []), null)), eq(send(send(this, jm_getStreet, []), jm_compareTo, [l_EMPTY_STRING]), 0)), eq(send(this, jm_getCity, []), null)), eq(send(send(this, jm_getCity, []), jm_compareTo, [l_EMPTY_STRING]), 0)), eq(send(this, jm_getState, []), null)), eq(send(send(this, jm_getState, []), jm_compareTo, [l_EMPTY_STRING]), 0)), eq(send(this, jm_getCode, []), null)), eq(send(send(this, jm_getCode, []), jm_compareTo, [l_EMPTY_STRING]), 0)), eq(send(this, jm_getCountry, []), null)), eq(send(send(this, jm_getCountry, []), jm_compareTo, [l_EMPTY_STRING]), 0)), [
            ret(false)], []),
        ret(true)]).

    
jmethod('JcStreetAddress', i, jm_validationInfo, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["Address Failed To Validate - All fields must contain data.<br></br>"])),
        local(l_stringValidationUtil, scall('JcStringValidationUtil', jm_getInstance, [])),
        if(not(send(l_stringValidationUtil, jm_isValidRequired, [send(this, jm_getName, []), sf('JcStreetAddressData', 'MIN'), sf('JcStreetAddressData', 'MAX')])), [
            do(send(l_stringBuffer, jm_append, ["Please enter a valid name"])),
            do(send(l_stringBuffer, jm_append, ["<br></br>"]))], []),
        if(not(send(l_stringValidationUtil, jm_isValidRequired, [send(this, jm_getStreet, []), sf('JcStreetAddressData', 'MIN'), sf('JcStreetAddressData', 'MAX')])), [
            do(send(l_stringBuffer, jm_append, ["Please enter a valid street"])),
            do(send(l_stringBuffer, jm_append, ["<br></br>"]))], []),
        if(not(send(l_stringValidationUtil, jm_isValidRequired, [send(this, jm_getCity, []), sf('JcStreetAddressData', 'MIN'), sf('JcStreetAddressData', 'MAX')])), [
            do(send(l_stringBuffer, jm_append, ["Please enter a valid city"])),
            do(send(l_stringBuffer, jm_append, ["<br></br>"]))], []),
        if(not(send(l_stringValidationUtil, jm_isValidRequired, [send(this, jm_getState, []), sf('JcStreetAddressData', 'MIN'), sf('JcStreetAddressData', 'MAX')])), [
            do(send(l_stringBuffer, jm_append, ["Please enter a valid state"])),
            do(send(l_stringBuffer, jm_append, ["<br></br>"]))], []),
        if(not(send(l_stringValidationUtil, jm_isValidRequired, [send(this, jm_getCode, []), sf('JcStreetAddressData', 'MIN'), sf('JcStreetAddressData', 'MAX')])), [
            do(send(l_stringBuffer, jm_append, ["Please enter a valid zipcode"])),
            do(send(l_stringBuffer, jm_append, ["<br></br>"]))], []),
        if(not(send(l_stringValidationUtil, jm_isValidRequired, [send(this, jm_getCountry, []), sf('JcStreetAddressData', 'MIN'), sf('JcStreetAddressData', 'MAX')])), [
            do(send(l_stringBuffer, jm_append, ["Please enter a valid country"])),
            do(send(l_stringBuffer, jm_append, ["<br></br>"]))], []),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcStreetAddress', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcStreetAddress', i, jm_toValidationInfoNode, [l_document],
    [nop,
        try([
            local(l_node, send(l_document, jm_createElement, [sf('JcStreetAddressData', 'FORM')])),
            do(send(l_node, jm_appendChild, [send(this, jm_toXmlNode, [l_document])])),
            ret(l_node)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGINGERROR)]), [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, "toValidationInfoNode", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcStreetAddress', i, jm_toHashMap, [],
    [nop,
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_hashMap, jm_put, [sf('JcStreetAddressData', 'ID'), fld(this, f_id)])),
        do(send(l_hashMap, jm_put, [sf('JcStreetAddressData', 'NAME'), fld(this, f_name)])),
        do(send(l_hashMap, jm_put, [sf('JcStreetAddressData', 'STREET'), fld(this, f_street)])),
        do(send(l_hashMap, jm_put, [sf('JcStreetAddressData', 'CITY'), fld(this, f_city)])),
        do(send(l_hashMap, jm_put, [sf('JcStreetAddressData', 'STATE'), fld(this, f_state)])),
        do(send(l_hashMap, jm_put, [sf('JcStreetAddressData', 'CODE'), fld(this, f_code)])),
        do(send(l_hashMap, jm_put, [sf('JcStreetAddressData', 'COUNTRY'), fld(this, f_country)])),
        ret(l_hashMap)]).

    
jmethod('JcStreetAddress', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
        local(l_hashMap, send(this, jm_toHashMap, [])),
        local(l_keySet, send(l_hashMap, jm_keySet, [])),
        local(l_keyArray, send(l_keySet, jm_toArray, [])),
        local(l_size, alen(l_keyArray)),
        local(l_node, send(l_document, jm_createElement, [sf('JcStreetAddressData', 'ADDRESS')])),
        for([local(l_i, 0)], cmp(lt, l_i, l_size), [do(pre(l_i, i, 1))], [
            local(l_name, idx(l_keyArray, l_i)),
            local(l_value, send(l_stringUtil, jm_getNonNull, [send(l_hashMap, jm_get, [l_name])])),
            do(send(l_node, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_document, l_name, l_value])]))]),
        ret(l_node)]).

