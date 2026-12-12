% Generated Code Do Not Modify

jclass('JcUser', 'JObject', ['JcUserInterface'], [f_logUtil = null, f_userName = null, f_prefixName = null, f_firstName = null, f_lastName = null, f_middleName = null, f_suffixName = null, f_company = null, f_positionAtCompany = null, f_mainEmail = null, f_secondaryEmail = null, f_homePhone = null, f_cellPhone = null, f_workPhone = null, f_otherContact = null, f_electronicDevice = null, f_fax = null, f_role = null, f_encryption = null, f_secret = null, f_password = null, f_enable = null, f_permissions = null, f_userConfigurationInterface = null], [], 'org.allbinary.business.user.modules', class).

jmethod('JcUser', s, jclinit, [],
    [nop]).

    
jmethod('JcUser', s, jnew, [],
    [ret(alloc('JcUser', jinit_JcUser, [], false))]).

jmethod('JcUser', i, jinit_JcUser, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_userConfigurationInterface), scall('JcUserConfigurationInterfaceFactory', jm_getInstance, [])),
        set(fld(this, f_password), new('JcPassword', [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]))]).

    
jmethod('JcUser', s, jnew, [l_request],
    [ret(alloc('JcUser', jinit_JcUser, [l_request], false))]).

jmethod('JcUser', i, jinit_JcUser, [l_request],
    [ret(overload(this, [jinit_JcUser__1, jinit_JcUser__2], [['L:JcHttpServletRequest'], ['L:JcHashMap']], [l_request]))]).

jmethod('JcUser', i, jinit_JcUser__1, [l_request],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        do(send(this, jm_getFormData, [send(new('JcRequestParams', [l_request]), jm_toHashMap, [])])),
        set(fld(this, f_userConfigurationInterface), scall('JcUserConfigurationInterfaceFactory', jm_getInstance, [send(this, jm_getRole, [])]))]).

    
jmethod('JcUser', i, jinit_JcUser__2, [l_userHashMap],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        do(send(this, jm_getFormData, [l_userHashMap])),
        set(fld(this, f_userConfigurationInterface), scall('JcUserConfigurationInterfaceFactory', jm_getInstance, [send(this, jm_getRole, [])]))]).

    
jmethod('JcUser', i, jm_getFormData, [l_userHashMap],
    [nop,
        set(fld(this, f_userName), send(new('JcUserName', [l_userHashMap]), jm_get, [])),
        local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
        local(l_passwordString, send(l_stringUtil, jm_getNonNull, [send(l_userHashMap, jm_get, [sf('JcUserData', 'PASSWORD')])])),
        local(l_stringValidationUtil, scall('JcStringValidationUtil', jm_getInstance, [])),
        if(and(send(l_stringValidationUtil, jm_isEmpty, [fld(this, f_userName)]), send(l_stringValidationUtil, jm_isEmpty, [l_passwordString])), [
            set(fld(this, f_userName), send(l_stringUtil, jm_getNonNull, [send(l_userHashMap, jm_get, [sf('JcWeblisketSessionData', 'REMOVABLEUSERNAME')])])),
            set(l_passwordString, send(l_stringUtil, jm_getNonNull, [send(l_userHashMap, jm_get, [sf('JcWeblisketSessionData', 'REMOVABLEPASSWORD')])]))], []),
        local(l_encryption, send(l_stringUtil, jm_getNonNull, [send(l_userHashMap, jm_get, [fld(scall('JcEntryData', jm_getInstance, []), f_ENCRYPTION)])])),
        local(l_secret, send(l_stringUtil, jm_getNonNull, [send(l_userHashMap, jm_get, [sf('JcUserData', 'SECRET')])])),
        set(fld(this, f_password), new('JcPassword', [l_passwordString])),
        set(fld(this, f_prefixName), send(l_stringUtil, jm_getNonNull, [send(l_userHashMap, jm_get, [sf('JcUserData', 'PREFIXNAME')])])),
        set(fld(this, f_firstName), send(l_stringUtil, jm_getNonNull, [send(l_userHashMap, jm_get, [sf('JcUserData', 'FIRSTNAME')])])),
        set(fld(this, f_lastName), send(l_stringUtil, jm_getNonNull, [send(l_userHashMap, jm_get, [sf('JcUserData', 'LASTNAME')])])),
        set(fld(this, f_middleName), send(l_stringUtil, jm_getNonNull, [send(l_userHashMap, jm_get, [sf('JcUserData', 'MIDDLENAME')])])),
        set(fld(this, f_suffixName), send(l_stringUtil, jm_getNonNull, [send(l_userHashMap, jm_get, [sf('JcUserData', 'SUFFIXNAME')])])),
        set(fld(this, f_company), send(l_stringUtil, jm_getNonNull, [send(l_userHashMap, jm_get, [sf('JcUserData', 'COMPANY')])])),
        set(fld(this, f_positionAtCompany), send(l_stringUtil, jm_getNonNull, [send(l_userHashMap, jm_get, [sf('JcUserData', 'POSITIONATCOMPANY')])])),
        set(fld(this, f_mainEmail), send(l_stringUtil, jm_getNonNull, [send(l_userHashMap, jm_get, [sf('JcUserData', 'MAINEMAIL')])])),
        set(fld(this, f_secondaryEmail), send(l_stringUtil, jm_getNonNull, [send(l_userHashMap, jm_get, [sf('JcUserData', 'SECONDARYEMAIL')])])),
        set(fld(this, f_homePhone), send(l_stringUtil, jm_getNonNull, [send(l_userHashMap, jm_get, [sf('JcUserData', 'HOMEPHONE')])])),
        set(fld(this, f_cellPhone), send(l_stringUtil, jm_getNonNull, [send(l_userHashMap, jm_get, [sf('JcUserData', 'CELLPHONE')])])),
        set(fld(this, f_workPhone), send(l_stringUtil, jm_getNonNull, [send(l_userHashMap, jm_get, [sf('JcUserData', 'WORKPHONE')])])),
        set(fld(this, f_otherContact), send(l_stringUtil, jm_getNonNull, [send(l_userHashMap, jm_get, [sf('JcUserData', 'OTHERCONTACT')])])),
        set(fld(this, f_electronicDevice), send(l_stringUtil, jm_getNonNull, [send(l_userHashMap, jm_get, [sf('JcUserData', 'ELECTRONICDEVICE')])])),
        set(fld(this, f_fax), send(l_stringUtil, jm_getNonNull, [send(l_userHashMap, jm_get, [sf('JcUserData', 'FAX')])])),
        set(fld(this, f_role), scall('JcUserRoleB', jm_getRole, [send(l_userHashMap, jm_get, [send(sf('JcUserRoleData', 'NAME'), jm_toString, [])])])),
        set(fld(this, f_permissions), send(l_stringUtil, jm_getNonNull, [send(l_userHashMap, jm_get, [sf('JcUserData', 'PERMISSIONS')])])),
        if(and(not(send(l_stringValidationUtil, jm_isEmpty, [fld(this, f_permissions)])), eq(send(fld(this, f_permissions), jm_compareTo, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME)]), 0)), [
            set(fld(this, f_permissions), send(l_stringUtil, jm_getNonNull, [send(l_userHashMap, jm_get, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME)])]))], [
            if(eq(fld(this, f_permissions), null), [
            set(fld(this, f_permissions), "No Permissions")], [])]),
        set(fld(this, f_enable), send(l_stringUtil, jm_getNonNull, [send(l_userHashMap, jm_get, [fld(scall('JcEntryData', jm_getInstance, []), f_ENABLE)])]))]).

    
jmethod('JcUser', i, jm_isValid, [],
    [nop,
        try([
            local(l_valid, true),
            if(not(send(send(scall('JcUserName', jm_getInstance, []), jm_isValid, [fld(this, f_userName)]), jm_booleanValue, [])), [
                set(l_valid, false)], []),
            if(not(send(send(fld(this, f_password), jm_isValid, []), jm_booleanValue, [])), [
                set(l_valid, false)], []),
            local(l_stringValidationUtil, scall('JcStringValidationUtil', jm_getInstance, [])),
            if(not(send(l_stringValidationUtil, jm_isValidRequired, [fld(this, f_firstName), 1, sf('JcUserData', 'MAXLEN')])), [
                set(l_valid, false)], []),
            if(not(send(l_stringValidationUtil, jm_isValidRequired, [fld(this, f_lastName), 1, sf('JcUserData', 'MAXLEN')])), [
                set(l_valid, false)], []),
            if(or(not(send(l_stringValidationUtil, jm_isValidRequired, [fld(this, f_mainEmail), 1, sf('JcUserData', 'MAXLEN')])), eq(send(fld(this, f_mainEmail), jm_indexOf, ["@"]), neg(i, 1))), [
                set(l_valid, false)], []),
            ret(l_valid)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VALIDATIONERROR)]), [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(fld(this, f_logUtil), jm_put, ["Failed to validate form", this, fld(l_commonStrings, f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcUser', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringValidationUtil, scall('JcStringValidationUtil', jm_getInstance, [])),
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [scall('JcUserName', jm_getValidationInfo, [fld(this, f_userName)])])),
            do(send(l_stringBuffer, jm_append, [send(fld(this, f_password), jm_getValidationInfo, [])])),
            if(not(send(l_stringValidationUtil, jm_isValidRequired, [fld(this, f_firstName), 1, sf('JcUserData', 'MAXLEN')])), [
                do(send(l_stringBuffer, jm_append, ["Please enter a valid First Name.<br />"]))], []),
            if(not(send(l_stringValidationUtil, jm_isValidRequired, [fld(this, f_lastName), 1, sf('JcUserData', 'MAXLEN')])), [
                do(send(l_stringBuffer, jm_append, ["Please enter a valid Last Name.<br />"]))], []),
            if(or(not(send(l_stringValidationUtil, jm_isValidRequired, [fld(this, f_mainEmail), 1, sf('JcUserData', 'MAXLEN')])), eq(send(fld(this, f_mainEmail), jm_indexOf, ["@"]), neg(i, 1))), [
                do(send(l_stringBuffer, jm_append, ["Please enter a valid email address.<br />"]))], []),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Validating Form")])], none)]).

    
jmethod('JcUser', i, jm_setUserName, [l_value],
    [nop,
        set(fld(this, f_userName), l_value)]).

    
jmethod('JcUser', i, jm_setPrefixName, [l_value],
    [nop,
        set(fld(this, f_prefixName), l_value)]).

    
jmethod('JcUser', i, jm_setFirstName, [l_value],
    [nop,
        set(fld(this, f_firstName), l_value)]).

    
jmethod('JcUser', i, jm_setLastName, [l_value],
    [nop,
        set(fld(this, f_lastName), l_value)]).

    
jmethod('JcUser', i, jm_setMiddleName, [l_value],
    [nop,
        set(fld(this, f_middleName), l_value)]).

    
jmethod('JcUser', i, jm_setSuffixName, [l_value],
    [nop,
        set(fld(this, f_suffixName), l_value)]).

    
jmethod('JcUser', i, jm_setCompany, [l_value],
    [nop,
        set(fld(this, f_company), l_value)]).

    
jmethod('JcUser', i, jm_setPositionAtCompany, [l_value],
    [nop,
        set(fld(this, f_positionAtCompany), l_value)]).

    
jmethod('JcUser', i, jm_setMainEmail, [l_value],
    [nop,
        set(fld(this, f_mainEmail), l_value)]).

    
jmethod('JcUser', i, jm_setSecondaryEmail, [l_value],
    [nop,
        set(fld(this, f_secondaryEmail), l_value)]).

    
jmethod('JcUser', i, jm_setHomePhone, [l_value],
    [nop,
        set(fld(this, f_homePhone), l_value)]).

    
jmethod('JcUser', i, jm_setCellPhone, [l_value],
    [nop,
        set(fld(this, f_cellPhone), l_value)]).

    
jmethod('JcUser', i, jm_setWorkPhone, [l_value],
    [nop,
        set(fld(this, f_workPhone), l_value)]).

    
jmethod('JcUser', i, jm_setOtherContact, [l_value],
    [nop,
        set(fld(this, f_otherContact), l_value)]).

    
jmethod('JcUser', i, jm_setElectronicContact, [l_value],
    [nop,
        set(fld(this, f_electronicDevice), l_value)]).

    
jmethod('JcUser', i, jm_setFax, [l_value],
    [nop,
        set(fld(this, f_fax), l_value)]).

    
jmethod('JcUser', i, jm_setRole, [l_role],
    [nop,
        set(fld(this, f_role), l_role)]).

    
jmethod('JcUser', i, jm_setPermissions, [l_value],
    [nop,
        set(fld(this, f_permissions), l_value)]).

    
jmethod('JcUser', i, jm_setEncryption, [l_value],
    [nop,
        set(fld(this, f_encryption), l_value)]).

    
jmethod('JcUser', i, jm_setSecret, [l_value],
    [nop,
        set(fld(this, f_secret), l_value)]).

    
jmethod('JcUser', i, jm_setPassword, [l_value],
    [nop,
        do(send(fld(this, f_password), jm_set, [l_value]))]).

    
jmethod('JcUser', i, jm_enable, [],
    [nop,
        do(send(this, jm_setEnable, ["Yes"]))]).

    
jmethod('JcUser', i, jm_disable, [],
    [nop,
        do(send(this, jm_setEnable, ["No"]))]).

    
jmethod('JcUser', i, jm_setEnable, [l_enable],
    [nop,
        set(fld(this, f_enable), l_enable)]).

    
jmethod('JcUser', i, jm_getUserName, [],
    [nop,
        ret(fld(this, f_userName))]).

    
jmethod('JcUser', i, jm_getPrefixName, [],
    [nop,
        ret(fld(this, f_prefixName))]).

    
jmethod('JcUser', i, jm_getFirstName, [],
    [nop,
        ret(fld(this, f_firstName))]).

    
jmethod('JcUser', i, jm_getLastName, [],
    [nop,
        ret(fld(this, f_lastName))]).

    
jmethod('JcUser', i, jm_getMiddleName, [],
    [nop,
        ret(fld(this, f_middleName))]).

    
jmethod('JcUser', i, jm_getSuffixName, [],
    [nop,
        ret(fld(this, f_suffixName))]).

    
jmethod('JcUser', i, jm_getCompany, [],
    [nop,
        ret(fld(this, f_company))]).

    
jmethod('JcUser', i, jm_getPositionAtCompany, [],
    [nop,
        ret(fld(this, f_positionAtCompany))]).

    
jmethod('JcUser', i, jm_getMainEmail, [],
    [nop,
        ret(fld(this, f_mainEmail))]).

    
jmethod('JcUser', i, jm_getSecondaryEmail, [],
    [nop,
        ret(fld(this, f_secondaryEmail))]).

    
jmethod('JcUser', i, jm_getHomePhone, [],
    [nop,
        ret(fld(this, f_homePhone))]).

    
jmethod('JcUser', i, jm_getCellPhone, [],
    [nop,
        ret(fld(this, f_cellPhone))]).

    
jmethod('JcUser', i, jm_getWorkPhone, [],
    [nop,
        ret(fld(this, f_workPhone))]).

    
jmethod('JcUser', i, jm_getOtherContact, [],
    [nop,
        ret(fld(this, f_otherContact))]).

    
jmethod('JcUser', i, jm_getElectronicContact, [],
    [nop,
        ret(fld(this, f_electronicDevice))]).

    
jmethod('JcUser', i, jm_getFax, [],
    [nop,
        ret(fld(this, f_fax))]).

    
jmethod('JcUser', i, jm_getRole, [],
    [nop,
        ret(fld(this, f_role))]).

    
jmethod('JcUser', i, jm_getPermissions, [],
    [nop,
        ret(fld(this, f_permissions))]).

    
jmethod('JcUser', i, jm_getEncryption, [],
    [nop,
        ret(fld(this, f_encryption))]).

    
jmethod('JcUser', i, jm_getSecret, [],
    [nop,
        ret(fld(this, f_secret))]).

    
jmethod('JcUser', i, jm_getPassword, [],
    [nop,
        ret(send(fld(this, f_password), jm_get, []))]).

    
jmethod('JcUser', i, jm_toVector, [],
    [nop,
        local(l_values, new('JcBasicArrayListD', [])),
        do(send(l_values, jm_add, [fld(this, f_userName)])),
        do(send(l_values, jm_add, [fld(this, f_prefixName)])),
        do(send(l_values, jm_add, [fld(this, f_firstName)])),
        do(send(l_values, jm_add, [fld(this, f_lastName)])),
        do(send(l_values, jm_add, [fld(this, f_middleName)])),
        do(send(l_values, jm_add, [fld(this, f_suffixName)])),
        do(send(l_values, jm_add, [fld(this, f_company)])),
        do(send(l_values, jm_add, [fld(this, f_positionAtCompany)])),
        do(send(l_values, jm_add, [fld(this, f_mainEmail)])),
        do(send(l_values, jm_add, [fld(this, f_secondaryEmail)])),
        do(send(l_values, jm_add, [fld(this, f_homePhone)])),
        do(send(l_values, jm_add, [fld(this, f_cellPhone)])),
        do(send(l_values, jm_add, [fld(this, f_workPhone)])),
        do(send(l_values, jm_add, [fld(this, f_otherContact)])),
        do(send(l_values, jm_add, [fld(this, f_electronicDevice)])),
        do(send(l_values, jm_add, [fld(this, f_fax)])),
        do(send(l_values, jm_add, [send(send(this, jm_getRole, []), jm_toString, [])])),
        local(l_userConfigurationDomDocumentMapping, new('JcUserConfigurationDomDocumentMapping', [send(this, jm_getUserConfigurationInterface, [])])),
        do(send(l_values, jm_add, [send(l_userConfigurationDomDocumentMapping, jm_toDomDocumentString, [])])),
        do(send(l_values, jm_add, [fld(this, f_permissions)])),
        do(send(l_values, jm_addAllList, [send(fld(this, f_password), jm_toVector, [fld(this, f_secret)])])),
        do(send(l_values, jm_add, [fld(this, f_enable)])),
        local(l_calendar, scall('JcCalendar', jm_getInstance, [])),
        local(l_time, rt(newString, [send(send(l_calendar, jm_getTimeInMillis, []), jm_toString, [])])),
        do(send(l_values, jm_add, [l_time])),
        do(send(l_values, jm_add, [l_time])),
        ret(l_values)]).

    
jmethod('JcUser', i, jm_toHashMap, [],
    [nop,
        local(l_values, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_values, jm_put, [sf('JcUserData', 'USERNAME'), fld(this, f_userName)])),
        do(send(l_values, jm_put, [sf('JcUserData', 'PREFIXNAME'), fld(this, f_prefixName)])),
        do(send(l_values, jm_put, [sf('JcUserData', 'FIRSTNAME'), fld(this, f_firstName)])),
        do(send(l_values, jm_put, [sf('JcUserData', 'LASTNAME'), fld(this, f_lastName)])),
        do(send(l_values, jm_put, [sf('JcUserData', 'MIDDLENAME'), fld(this, f_middleName)])),
        do(send(l_values, jm_put, [sf('JcUserData', 'SUFFIXNAME'), fld(this, f_suffixName)])),
        do(send(l_values, jm_put, [sf('JcUserData', 'COMPANY'), fld(this, f_company)])),
        do(send(l_values, jm_put, [sf('JcUserData', 'POSITIONATCOMPANY'), fld(this, f_positionAtCompany)])),
        do(send(l_values, jm_put, [sf('JcUserData', 'MAINEMAIL'), fld(this, f_mainEmail)])),
        do(send(l_values, jm_put, [sf('JcUserData', 'SECONDARYEMAIL'), fld(this, f_secondaryEmail)])),
        do(send(l_values, jm_put, [sf('JcUserData', 'HOMEPHONE'), fld(this, f_homePhone)])),
        do(send(l_values, jm_put, [sf('JcUserData', 'CELLPHONE'), fld(this, f_cellPhone)])),
        do(send(l_values, jm_put, [sf('JcUserData', 'WORKPHONE'), fld(this, f_workPhone)])),
        do(send(l_values, jm_put, [sf('JcUserData', 'OTHERCONTACT'), fld(this, f_otherContact)])),
        do(send(l_values, jm_put, [sf('JcUserData', 'ELECTRONICDEVICE'), fld(this, f_electronicDevice)])),
        do(send(l_values, jm_put, [sf('JcUserData', 'FAX'), fld(this, f_fax)])),
        if(ne(send(this, jm_getRole, []), null), [
            do(send(l_values, jm_put, [send(sf('JcUserRoleData', 'NAME'), jm_toString, []), send(send(this, jm_getRole, []), jm_toString, [])]))], []),
        local(l_userConfigurationDomDocumentMapping, new('JcUserConfigurationDomDocumentMapping', [send(this, jm_getUserConfigurationInterface, [])])),
        do(send(l_values, jm_put, [sf('JcUserData', 'CONFIGURATION'), send(l_userConfigurationDomDocumentMapping, jm_toDomDocumentString, [])])),
        do(send(l_values, jm_put, [sf('JcUserData', 'PERMISSIONS'), fld(this, f_permissions)])),
        do(send(l_values, jm_putAll, [send(fld(this, f_password), jm_toHashMap, [fld(this, f_secret)])])),
        do(send(l_values, jm_put, [fld(scall('JcEntryData', jm_getInstance, []), f_ENABLE), fld(this, f_enable)])),
        local(l_calendar, scall('JcCalendar', jm_getInstance, [])),
        local(l_time, rt(newString, [send(send(l_calendar, jm_getTimeInMillis, []), jm_toString, [])])),
        do(send(l_values, jm_put, [fld(scall('JcEntryData', jm_getInstance, []), f_LASTMODIFIED), l_time])),
        ret(l_values)]).

    
jmethod('JcUser', i, jm_toPasswordHashMap, [],
    [nop,
        ret(send(fld(this, f_password), jm_toHashMap, [fld(this, f_secret)]))]).

    
jmethod('JcUser', i, jm_validateSession, [l_weblisketSession],
    [nop,
        do(send(l_weblisketSession, jm_setAuthenticated, [])),
        do(send(l_weblisketSession, jm_setRole, [send(this, jm_getRole, [])])),
        do(send(l_weblisketSession, jm_setUserName, [send(this, jm_getUserName, [])]))]).

    
jmethod('JcUser', i, jm_updateSession, [l_weblisketSession],
    [nop]).

    
jmethod('JcUser', i, jm_isSessionValid, [],
    [nop,
        ret(true)]).

    
jmethod('JcUser', i, jm_getKey, [],
    [nop,
        ret(fld(this, f_userName))]).

    
jmethod('JcUser', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcUser', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcUser', i, jm_getUserConfigurationInterface, [],
    [nop,
        ret(fld(this, f_userConfigurationInterface))]).

    
jmethod('JcUser', i, jm_setUserConfigurationInterface, [l_userConfigurationInterface],
    [nop,
        set(fld(this, f_userConfigurationInterface), l_userConfigurationInterface)]).

