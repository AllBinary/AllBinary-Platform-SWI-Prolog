% Generated Code Do Not Modify

jclass('JcInitializer', 'JObject', [], [f_logUtil = null, f_userJdbcDriver = null, f_userName = null, f_userUserName = null, f_userPassword = null, f_userSchema = null, f_userServer = null, f_userPort = null, f_historyJdbcDriver = null, f_historyName = null, f_historyUserName = null, f_historyPassword = null, f_historySchema = null, f_historyServer = null, f_historyPort = null, f_logJdbcDriver = null, f_logName = null, f_logUserName = null, f_logPassword = null, f_logSchema = null, f_logServer = null, f_logPort = null, f_inventoryJdbcDriver = null, f_inventoryName = null, f_inventoryUserName = null, f_inventoryPassword = null, f_inventorySchema = null, f_inventoryServer = null, f_inventoryPort = null, f_staticPagesJdbcDriver = null, f_staticPagesName = null, f_staticPagesUserName = null, f_staticPagesPassword = null, f_staticPagesSchema = null, f_staticPagesServer = null, f_staticPagesPort = null], ['MAXDB' = 0, 'MAX' = 0, 'MIN' = 0, 'MINPASSWORD' = 0], 'org.allbinary.business.installer', class).

jmethod('JcInitializer', s, jclinit, [],
    [nop,
        set(sf('JcInitializer', 'MAXDB'), 30),
        set(sf('JcInitializer', 'MAX'), 16),
        set(sf('JcInitializer', 'MIN'), 4),
        set(sf('JcInitializer', 'MINPASSWORD'), 0)]).

    
jmethod('JcInitializer', s, jnew, [l_map],
    [ret(alloc('JcInitializer', jinit_JcInitializer, [l_map], false))]).

jmethod('JcInitializer', i, jinit_JcInitializer, [l_map],
    [ret(overload(this, [jinit_JcInitializer__1, jinit_JcInitializer__2], [['L:JcMap'], ['L:JcHashMap']], [l_map]))]).

jmethod('JcInitializer', i, jinit_JcInitializer__1, [l_map],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        local(l_keys, send(l_map, jm_keySet, [])),
        local(l_keyArray, send(l_keys, jm_toArray, [])),
        local(l_size, alen(l_keyArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_key, idx(l_keyArray, l_index)),
            local(l_values, send(l_map, jm_get, [l_key])),
            do(send(l_hashMap, jm_put, [rt(newString, [l_key]), rt(newString, [idx(l_values, 0)])])),
            do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
            do(send(l_stringBuffer, jm_append, ["key: "])),
            do(send(l_stringBuffer, jm_append, [l_key])),
            do(send(l_stringBuffer, jm_append, [" Value: "])),
            do(send(l_stringBuffer, jm_append, [idx(l_values, 0)])),
            do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "getFormData()"]))]),
        do(send(this, jm_getFormData, [l_hashMap]))]).

    
jmethod('JcInitializer', i, jinit_JcInitializer__2, [l_initHashMap],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        do(send(this, jm_getFormData, [l_initHashMap]))]).

    
jmethod('JcInitializer', i, jm_getFormData, [l_hashMap],
    [nop,
        try([
            local(l_initializerData, scall('JcInitializerData', jm_getInstance, [])),
            set(fld(this, f_userJdbcDriver), send(l_hashMap, jm_get, [fld(l_initializerData, f_CUSTOMERJDBCDRIVER)])),
            set(fld(this, f_userName), send(l_hashMap, jm_get, [fld(l_initializerData, f_CUSTOMERNAME)])),
            set(fld(this, f_userUserName), send(l_hashMap, jm_get, [fld(l_initializerData, f_CUSTOMERUSERNAME)])),
            set(fld(this, f_userPassword), send(l_hashMap, jm_get, [fld(l_initializerData, f_CUSTOMERPASSWORD)])),
            set(fld(this, f_userSchema), send(l_hashMap, jm_get, [fld(l_initializerData, f_CUSTOMERSCHEMA)])),
            set(fld(this, f_userServer), send(l_hashMap, jm_get, [fld(l_initializerData, f_CUSTOMERSERVER)])),
            set(fld(this, f_userPort), send(l_hashMap, jm_get, [fld(l_initializerData, f_CUSTOMERPORT)])),
            set(fld(this, f_historyJdbcDriver), send(l_hashMap, jm_get, [fld(l_initializerData, f_HISTORYJDBCDRIVER)])),
            set(fld(this, f_historyName), send(l_hashMap, jm_get, [fld(l_initializerData, f_HISTORYNAME)])),
            set(fld(this, f_historyUserName), send(l_hashMap, jm_get, [fld(l_initializerData, f_HISTORYUSERNAME)])),
            set(fld(this, f_historyPassword), send(l_hashMap, jm_get, [fld(l_initializerData, f_HISTORYPASSWORD)])),
            set(fld(this, f_historySchema), send(l_hashMap, jm_get, [fld(l_initializerData, f_HISTORYSCHEMA)])),
            set(fld(this, f_historyServer), send(l_hashMap, jm_get, [fld(l_initializerData, f_HISTORYSERVER)])),
            set(fld(this, f_historyPort), send(l_hashMap, jm_get, [fld(l_initializerData, f_HISTORYPORT)])),
            set(fld(this, f_logJdbcDriver), send(l_hashMap, jm_get, [fld(l_initializerData, f_LOGJDBCDRIVER)])),
            set(fld(this, f_logName), send(l_hashMap, jm_get, [fld(l_initializerData, f_LOGNAME)])),
            set(fld(this, f_logUserName), send(l_hashMap, jm_get, [fld(l_initializerData, f_LOGUSERNAME)])),
            set(fld(this, f_logPassword), send(l_hashMap, jm_get, [fld(l_initializerData, f_LOGPASSWORD)])),
            set(fld(this, f_logSchema), send(l_hashMap, jm_get, [fld(l_initializerData, f_LOGSCHEMA)])),
            set(fld(this, f_logServer), send(l_hashMap, jm_get, [fld(l_initializerData, f_LOGSERVER)])),
            set(fld(this, f_logPort), send(l_hashMap, jm_get, [fld(l_initializerData, f_LOGPORT)])),
            set(fld(this, f_inventoryJdbcDriver), send(l_hashMap, jm_get, [fld(l_initializerData, f_INVENTORYJDBCDRIVER)])),
            set(fld(this, f_inventoryName), send(l_hashMap, jm_get, [fld(l_initializerData, f_INVENTORYNAME)])),
            set(fld(this, f_inventoryUserName), send(l_hashMap, jm_get, [fld(l_initializerData, f_INVENTORYUSERNAME)])),
            set(fld(this, f_inventoryPassword), send(l_hashMap, jm_get, [fld(l_initializerData, f_INVENTORYPASSWORD)])),
            set(fld(this, f_inventorySchema), send(l_hashMap, jm_get, [fld(l_initializerData, f_INVENTORYSCHEMA)])),
            set(fld(this, f_inventoryServer), send(l_hashMap, jm_get, [fld(l_initializerData, f_INVENTORYSERVER)])),
            set(fld(this, f_inventoryPort), send(l_hashMap, jm_get, [fld(l_initializerData, f_INVENTORYPORT)])),
            set(fld(this, f_staticPagesJdbcDriver), send(l_hashMap, jm_get, [fld(l_initializerData, f_STATICPAGESJDBCDRIVER)])),
            set(fld(this, f_staticPagesName), send(l_hashMap, jm_get, [fld(l_initializerData, f_STATICPAGESNAME)])),
            set(fld(this, f_staticPagesUserName), send(l_hashMap, jm_get, [fld(l_initializerData, f_STATICPAGESUSERNAME)])),
            set(fld(this, f_staticPagesPassword), send(l_hashMap, jm_get, [fld(l_initializerData, f_STATICPAGESPASSWORD)])),
            set(fld(this, f_staticPagesSchema), send(l_hashMap, jm_get, [fld(l_initializerData, f_STATICPAGESSCHEMA)])),
            set(fld(this, f_staticPagesServer), send(l_hashMap, jm_get, [fld(l_initializerData, f_STATICPAGESSERVER)])),
            set(fld(this, f_staticPagesPort), send(l_hashMap, jm_get, [fld(l_initializerData, f_STATICPAGESPORT)]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, ["Unable to get form data", this, "getFormData()", l_e]))])], none)]).

    
jmethod('JcInitializer', i, jm_isJdbcDriverValid, [l_jdbcDriverClassPathString],
    [nop,
        try([
            do(send(scall('JcClass', jm_forName, [l_jdbcDriverClassPathString]), jm_newInstance, [])),
            ret(true)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PRELOADERERROR)]), [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcInitializer', i, jm_isValid, [],
    [nop,
        local(l_isValid, true),
        if(not(send(this, jm_isJdbcDriverValid, [fld(this, f_userJdbcDriver)])), [
            set(l_isValid, false)], []),
        local(l_stringValidationUtil, scall('JcStringValidationUtil', jm_getInstance, [])),
        if(not(send(l_stringValidationUtil, jm_isValidRequired, [fld(this, f_userName), sf('JcInitializer', 'MIN'), sf('JcInitializer', 'MAXDB')])), [
            set(l_isValid, false)], []),
        if(not(send(l_stringValidationUtil, jm_isValidRequired, [fld(this, f_userUserName), sf('JcInitializer', 'MIN'), sf('JcInitializer', 'MAX')])), [
            set(l_isValid, false)], []),
        if(not(send(l_stringValidationUtil, jm_isValidNotRequired, [fld(this, f_userPassword), sf('JcInitializer', 'MINPASSWORD'), sf('JcInitializer', 'MAX')])), [
            set(l_isValid, false)], []),
        if(not(send(this, jm_isJdbcDriverValid, [fld(this, f_historyJdbcDriver)])), [
            set(l_isValid, false)], []),
        if(not(send(l_stringValidationUtil, jm_isValidRequired, [fld(this, f_historyName), sf('JcInitializer', 'MIN'), sf('JcInitializer', 'MAXDB')])), [
            set(l_isValid, false)], []),
        if(not(send(l_stringValidationUtil, jm_isValidRequired, [fld(this, f_historyUserName), sf('JcInitializer', 'MIN'), sf('JcInitializer', 'MAX')])), [
            set(l_isValid, false)], []),
        if(not(send(l_stringValidationUtil, jm_isValidNotRequired, [fld(this, f_historyPassword), sf('JcInitializer', 'MINPASSWORD'), sf('JcInitializer', 'MAX')])), [
            set(l_isValid, false)], []),
        if(not(send(this, jm_isJdbcDriverValid, [fld(this, f_logJdbcDriver)])), [
            set(l_isValid, false)], []),
        if(not(send(l_stringValidationUtil, jm_isValidRequired, [fld(this, f_logName), sf('JcInitializer', 'MIN'), sf('JcInitializer', 'MAXDB')])), [
            set(l_isValid, false)], []),
        if(not(send(l_stringValidationUtil, jm_isValidRequired, [fld(this, f_logUserName), sf('JcInitializer', 'MIN'), sf('JcInitializer', 'MAX')])), [
            set(l_isValid, false)], []),
        if(not(send(l_stringValidationUtil, jm_isValidNotRequired, [fld(this, f_logPassword), sf('JcInitializer', 'MINPASSWORD'), sf('JcInitializer', 'MAX')])), [
            set(l_isValid, false)], []),
        if(not(send(this, jm_isJdbcDriverValid, [fld(this, f_inventoryJdbcDriver)])), [
            set(l_isValid, false)], []),
        if(not(send(l_stringValidationUtil, jm_isValidRequired, [fld(this, f_inventoryName), sf('JcInitializer', 'MIN'), sf('JcInitializer', 'MAXDB')])), [
            set(l_isValid, false)], []),
        if(not(send(l_stringValidationUtil, jm_isValidRequired, [fld(this, f_inventoryUserName), sf('JcInitializer', 'MIN'), sf('JcInitializer', 'MAX')])), [
            set(l_isValid, false)], []),
        if(not(send(l_stringValidationUtil, jm_isValidNotRequired, [fld(this, f_inventoryPassword), sf('JcInitializer', 'MINPASSWORD'), sf('JcInitializer', 'MAX')])), [
            set(l_isValid, false)], []),
        if(not(send(this, jm_isJdbcDriverValid, [fld(this, f_staticPagesJdbcDriver)])), [
            set(l_isValid, false)], []),
        if(not(send(l_stringValidationUtil, jm_isValidRequired, [fld(this, f_staticPagesName), sf('JcInitializer', 'MIN'), sf('JcInitializer', 'MAXDB')])), [
            set(l_isValid, false)], []),
        if(not(send(l_stringValidationUtil, jm_isValidRequired, [fld(this, f_staticPagesUserName), sf('JcInitializer', 'MIN'), sf('JcInitializer', 'MAX')])), [
            set(l_isValid, false)], []),
        if(not(send(l_stringValidationUtil, jm_isValidNotRequired, [fld(this, f_staticPagesPassword), sf('JcInitializer', 'MINPASSWORD'), sf('JcInitializer', 'MAX')])), [
            set(l_isValid, false)], []),
        ret(l_isValid)]).

    
jmethod('JcInitializer', i, jm_getJdbcDriverValidationInfo, [l_jdbcDriver],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["The JDBC driver ("])),
        do(send(l_stringBuffer, jm_append, [l_jdbcDriver])),
        do(send(l_stringBuffer, jm_append, [") you have provided is not valid.<br/>"])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcInitializer', i, jm_getJdbcDriverSolutionInfo, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["The following describes the possible problems and solutions regarding the Jdbc Driver error(s):<p/>"])),
        do(send(l_stringBuffer, jm_append, ["1. A JDBC driver you specified is not in your classpath.<br/>"])),
        do(send(l_stringBuffer, jm_append, ["Solution 1: Move the JDBC driver into any directory specified in the existing classpath. <br/>"])),
        do(send(l_stringBuffer, jm_append, ["Solution 2: Add the directory that contains the JDBC driver to the classpath.<br/>"])),
        do(send(l_stringBuffer, jm_append, ["Solution 3: Add the JDBC driver to the WEB-INF/lib directory where you installed this webapp.<br/>"])),
        do(send(l_stringBuffer, jm_append, ["2. The JDBC driver you specified does not exit.<br/>"])),
        do(send(l_stringBuffer, jm_append, ["Solution: Get a JDBC driver. <br/>"])),
        do(send(l_stringBuffer, jm_append, ["3. The JDBC driver you specified is not valid.<br/>"])),
        do(send(l_stringBuffer, jm_append, ["Solution: Use a valid JDBC driver.<p/>"])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcInitializer', i, jm_getInvalidInfo, [],
    [nop,
        local(l_isJdbcDriversValid, true),
        local(l_stringBuffer, new('JcStringMaker', [])),
        if(not(send(this, jm_isJdbcDriverValid, [fld(this, f_userJdbcDriver)])), [
            set(l_isJdbcDriversValid, false),
            do(send(l_stringBuffer, jm_append, [send(this, jm_getJdbcDriverValidationInfo, [fld(this, f_userJdbcDriver)])]))], []),
        local(l_stringValidationUtil, scall('JcStringValidationUtil', jm_getInstance, [])),
        if(not(send(l_stringValidationUtil, jm_isValidRequired, [fld(this, f_userName), sf('JcInitializer', 'MIN'), sf('JcInitializer', 'MAXDB')])), [
            do(send(l_stringBuffer, jm_append, [cat(str(cat(str(cat(str(cat(str("User db name should be < "), str(sf('JcInitializer', 'MAXDB')))), str(" and > "))), str(sf('JcInitializer', 'MIN')))), str(" characters in length.<br />"))]))], []),
        if(not(send(l_stringValidationUtil, jm_isValidRequired, [fld(this, f_userUserName), sf('JcInitializer', 'MIN'), sf('JcInitializer', 'MAX')])), [
            do(send(l_stringBuffer, jm_append, [cat(str(cat(str(cat(str(cat(str("User db username should be < "), str(sf('JcInitializer', 'MAX')))), str(" and > "))), str(sf('JcInitializer', 'MIN')))), str(" characters in length.<br />"))]))], []),
        if(not(send(l_stringValidationUtil, jm_isValidNotRequired, [fld(this, f_userPassword), sf('JcInitializer', 'MINPASSWORD'), sf('JcInitializer', 'MAX')])), [
            do(send(l_stringBuffer, jm_append, [cat(str(cat(str(cat(str(cat(str("User DB password should be < "), str(sf('JcInitializer', 'MAX')))), str(" and > "))), str(sf('JcInitializer', 'MINPASSWORD')))), str(" characters in length.<br />"))]))], []),
        if(not(send(this, jm_isJdbcDriverValid, [fld(this, f_historyJdbcDriver)])), [
            set(l_isJdbcDriversValid, false),
            do(send(l_stringBuffer, jm_append, [send(this, jm_getJdbcDriverValidationInfo, [fld(this, f_historyJdbcDriver)])]))], []),
        if(not(send(l_stringValidationUtil, jm_isValidRequired, [fld(this, f_historyName), sf('JcInitializer', 'MIN'), sf('JcInitializer', 'MAXDB')])), [
            do(send(l_stringBuffer, jm_append, [cat(str(cat(str(cat(str(cat(str("History db should be < "), str(sf('JcInitializer', 'MAXDB')))), str(" and > "))), str(sf('JcInitializer', 'MIN')))), str(" characters in length.<br />"))]))], []),
        if(not(send(l_stringValidationUtil, jm_isValidRequired, [fld(this, f_historyUserName), sf('JcInitializer', 'MIN'), sf('JcInitializer', 'MAX')])), [
            do(send(l_stringBuffer, jm_append, [cat(str(cat(str(cat(str(cat(str("History db username should be < "), str(sf('JcInitializer', 'MAX')))), str(" and > "))), str(sf('JcInitializer', 'MIN')))), str(" characters in length.<br />"))]))], []),
        if(not(send(l_stringValidationUtil, jm_isValidNotRequired, [fld(this, f_historyPassword), sf('JcInitializer', 'MINPASSWORD'), sf('JcInitializer', 'MAX')])), [
            do(send(l_stringBuffer, jm_append, [cat(str(cat(str(cat(str(cat(str("History db password should be < "), str(sf('JcInitializer', 'MAX')))), str(" and > "))), str(sf('JcInitializer', 'MINPASSWORD')))), str(" characters in length.<br />"))]))], []),
        if(not(send(this, jm_isJdbcDriverValid, [fld(this, f_logJdbcDriver)])), [
            set(l_isJdbcDriversValid, false),
            do(send(l_stringBuffer, jm_append, [send(this, jm_getJdbcDriverValidationInfo, [fld(this, f_logJdbcDriver)])]))], []),
        if(not(send(l_stringValidationUtil, jm_isValidRequired, [fld(this, f_logName), sf('JcInitializer', 'MIN'), sf('JcInitializer', 'MAXDB')])), [
            do(send(l_stringBuffer, jm_append, [cat(str(cat(str(cat(str(cat(str("Log db should be < "), str(sf('JcInitializer', 'MAXDB')))), str(" and > "))), str(sf('JcInitializer', 'MIN')))), str(" characters in length.<br />"))]))], []),
        if(not(send(l_stringValidationUtil, jm_isValidRequired, [fld(this, f_logUserName), sf('JcInitializer', 'MIN'), sf('JcInitializer', 'MAX')])), [
            do(send(l_stringBuffer, jm_append, [cat(str(cat(str(cat(str(cat(str("Log db username should be < "), str(sf('JcInitializer', 'MAX')))), str(" and > "))), str(sf('JcInitializer', 'MIN')))), str(" characters in length.<br />"))]))], []),
        if(not(send(l_stringValidationUtil, jm_isValidNotRequired, [fld(this, f_logPassword), sf('JcInitializer', 'MINPASSWORD'), sf('JcInitializer', 'MAX')])), [
            do(send(l_stringBuffer, jm_append, [cat(str(cat(str(cat(str(cat(str("Log db password should be < "), str(sf('JcInitializer', 'MAX')))), str(" and > "))), str(sf('JcInitializer', 'MINPASSWORD')))), str(" characters in length.<br />"))]))], []),
        if(not(send(this, jm_isJdbcDriverValid, [fld(this, f_inventoryJdbcDriver)])), [
            set(l_isJdbcDriversValid, false),
            do(send(l_stringBuffer, jm_append, [send(this, jm_getJdbcDriverValidationInfo, [fld(this, f_inventoryJdbcDriver)])]))], []),
        if(not(send(l_stringValidationUtil, jm_isValidRequired, [fld(this, f_inventoryName), sf('JcInitializer', 'MIN'), sf('JcInitializer', 'MAXDB')])), [
            do(send(l_stringBuffer, jm_append, [cat(str(cat(str(cat(str(cat(str("Inventory db should be < "), str(sf('JcInitializer', 'MAXDB')))), str(" and > "))), str(sf('JcInitializer', 'MIN')))), str(" characters in length.<br />"))]))], []),
        if(not(send(l_stringValidationUtil, jm_isValidRequired, [fld(this, f_inventoryUserName), sf('JcInitializer', 'MIN'), sf('JcInitializer', 'MAX')])), [
            do(send(l_stringBuffer, jm_append, [cat(str(cat(str(cat(str(cat(str("Inventory db username should be < "), str(sf('JcInitializer', 'MAX')))), str(" and > "))), str(sf('JcInitializer', 'MIN')))), str(" characters in length.<br />"))]))], []),
        if(not(send(l_stringValidationUtil, jm_isValidNotRequired, [fld(this, f_inventoryPassword), sf('JcInitializer', 'MINPASSWORD'), sf('JcInitializer', 'MAX')])), [
            do(send(l_stringBuffer, jm_append, [cat(str(cat(str(cat(str(cat(str("Inventory DB password should be < "), str(sf('JcInitializer', 'MAX')))), str(" and > "))), str(sf('JcInitializer', 'MINPASSWORD')))), str(" characters in length.<br />"))]))], []),
        if(not(send(this, jm_isJdbcDriverValid, [fld(this, f_staticPagesJdbcDriver)])), [
            set(l_isJdbcDriversValid, false),
            do(send(l_stringBuffer, jm_append, [send(this, jm_getJdbcDriverValidationInfo, [fld(this, f_staticPagesJdbcDriver)])]))], []),
        if(not(send(l_stringValidationUtil, jm_isValidRequired, [fld(this, f_staticPagesName), sf('JcInitializer', 'MIN'), sf('JcInitializer', 'MAXDB')])), [
            do(send(l_stringBuffer, jm_append, [cat(str(cat(str(cat(str(cat(str("Static Pages db should be < "), str(sf('JcInitializer', 'MAXDB')))), str(" and > "))), str(sf('JcInitializer', 'MIN')))), str(" characters in length.<br />"))]))], []),
        if(not(send(l_stringValidationUtil, jm_isValidRequired, [fld(this, f_staticPagesUserName), sf('JcInitializer', 'MIN'), sf('JcInitializer', 'MAX')])), [
            do(send(l_stringBuffer, jm_append, [cat(str(cat(str(cat(str(cat(str("Static Pages db username should be < "), str(sf('JcInitializer', 'MAX')))), str(" and > "))), str(sf('JcInitializer', 'MIN')))), str(" characters in length.<br />"))]))], []),
        if(not(send(l_stringValidationUtil, jm_isValidNotRequired, [fld(this, f_staticPagesPassword), sf('JcInitializer', 'MINPASSWORD'), sf('JcInitializer', 'MAX')])), [
            do(send(l_stringBuffer, jm_append, [cat(str(cat(str(cat(str(cat(str("Static Pages DB password should be < "), str(sf('JcInitializer', 'MAX')))), str(" and > "))), str(sf('JcInitializer', 'MINPASSWORD')))), str(" characters in length.<br />"))]))], []),
        if(not(l_isJdbcDriversValid), [
            do(send(l_stringBuffer, jm_append, [send(this, jm_getJdbcDriverSolutionInfo, [])]))], []),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcInitializer', i, jm_set, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, ["Creating DB connection files", this, "set()"])),
        local(l_userDbInitInfo, new('JcUserDbInitInfo', [false])),
        do(send(l_userDbInitInfo, jm_setJdbcDriver, [fld(this, f_userJdbcDriver)])),
        do(send(l_userDbInitInfo, jm_setName, [fld(this, f_userName)])),
        do(send(l_userDbInitInfo, jm_setUserName, [fld(this, f_userUserName)])),
        do(send(l_userDbInitInfo, jm_setPassword, [fld(this, f_userPassword)])),
        do(send(l_userDbInitInfo, jm_setSchema, [fld(this, f_userSchema)])),
        do(send(l_userDbInitInfo, jm_setServer, [fld(this, f_userServer)])),
        do(send(l_userDbInitInfo, jm_setPort, [fld(this, f_userPort)])),
        do(send(l_userDbInitInfo, jm_setHasRead, [true])),
        do(send(l_userDbInitInfo, jm_write, [])),
        local(l_historyDbInitInfo, new('JcHistoryDbInitInfo', [false])),
        do(send(l_historyDbInitInfo, jm_setJdbcDriver, [fld(this, f_historyJdbcDriver)])),
        do(send(l_historyDbInitInfo, jm_setName, [fld(this, f_historyName)])),
        do(send(l_historyDbInitInfo, jm_setUserName, [fld(this, f_historyUserName)])),
        do(send(l_historyDbInitInfo, jm_setPassword, [fld(this, f_historyPassword)])),
        do(send(l_historyDbInitInfo, jm_setSchema, [fld(this, f_historySchema)])),
        do(send(l_historyDbInitInfo, jm_setServer, [fld(this, f_historyServer)])),
        do(send(l_historyDbInitInfo, jm_setPort, [fld(this, f_historyPort)])),
        do(send(l_historyDbInitInfo, jm_setHasRead, [true])),
        do(send(l_historyDbInitInfo, jm_write, [])),
        local(l_logDbInitInfo, new('JcLogDbInitInfo', [false])),
        do(send(l_logDbInitInfo, jm_setJdbcDriver, [fld(this, f_logJdbcDriver)])),
        do(send(l_logDbInitInfo, jm_setName, [fld(this, f_logName)])),
        do(send(l_logDbInitInfo, jm_setUserName, [fld(this, f_logUserName)])),
        do(send(l_logDbInitInfo, jm_setPassword, [fld(this, f_logPassword)])),
        do(send(l_logDbInitInfo, jm_setSchema, [fld(this, f_logSchema)])),
        do(send(l_logDbInitInfo, jm_setServer, [fld(this, f_logServer)])),
        do(send(l_logDbInitInfo, jm_setPort, [fld(this, f_logPort)])),
        do(send(l_logDbInitInfo, jm_setHasRead, [true])),
        do(send(l_logDbInitInfo, jm_write, [])),
        local(l_staticPagesDbInitInfo, new('JcStaticPagesDbInitInfo', [false])),
        do(send(l_staticPagesDbInitInfo, jm_setJdbcDriver, [fld(this, f_staticPagesJdbcDriver)])),
        do(send(l_staticPagesDbInitInfo, jm_setName, [fld(this, f_staticPagesName)])),
        do(send(l_staticPagesDbInitInfo, jm_setUserName, [fld(this, f_staticPagesUserName)])),
        do(send(l_staticPagesDbInitInfo, jm_setPassword, [fld(this, f_staticPagesPassword)])),
        do(send(l_staticPagesDbInitInfo, jm_setSchema, [fld(this, f_staticPagesSchema)])),
        do(send(l_staticPagesDbInitInfo, jm_setServer, [fld(this, f_staticPagesServer)])),
        do(send(l_staticPagesDbInitInfo, jm_setPort, [fld(this, f_staticPagesPort)])),
        do(send(l_staticPagesDbInitInfo, jm_setHasRead, [true])),
        do(send(l_staticPagesDbInitInfo, jm_write, [])),
        local(l_inventoryDbInitInfo, new('JcInventoryDbInitInfo', [false])),
        do(send(l_inventoryDbInitInfo, jm_setJdbcDriver, [fld(this, f_inventoryJdbcDriver)])),
        do(send(l_inventoryDbInitInfo, jm_setName, [fld(this, f_inventoryName)])),
        do(send(l_inventoryDbInitInfo, jm_setUserName, [fld(this, f_inventoryUserName)])),
        do(send(l_inventoryDbInitInfo, jm_setPassword, [fld(this, f_inventoryPassword)])),
        do(send(l_inventoryDbInitInfo, jm_setSchema, [fld(this, f_inventorySchema)])),
        do(send(l_inventoryDbInitInfo, jm_setServer, [fld(this, f_inventoryServer)])),
        do(send(l_inventoryDbInitInfo, jm_setPort, [fld(this, f_inventoryPort)])),
        do(send(l_inventoryDbInitInfo, jm_setHasRead, [true])),
        do(send(l_inventoryDbInitInfo, jm_write, [])),
        do(send(fld(this, f_logUtil), jm_putF, ["Created DB connection files", this, "set()"]))]).

