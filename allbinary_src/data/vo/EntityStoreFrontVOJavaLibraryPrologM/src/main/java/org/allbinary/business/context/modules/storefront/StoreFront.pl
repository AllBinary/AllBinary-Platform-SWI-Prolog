% Generated Code Do Not Modify

jclass('JcStoreFront', 'JObject', ['JcStoreFrontInterface'], [f_logUtil = null, f_commonStrings = null, f_directory = null, f_stringUtil = null, f_abPathUtil = null, f_name = null, f_basketName = null, f_homeHostName = null, f_homeHostNamePath = null, f_hostName = null, f_hostNamePath = null, f_testHomeHostName = null, f_testHomeHostNamePath = null, f_testHostName = null, f_testHostNamePath = null, f_imagePath = null, f_staticPath = null, f_categoryPath = null, f_inventoryControl = null, f_contextConfigurationInterface = null, f_subStores = null, f_tagLocation = null, f_packageLocation = null, f_ftp = null, f_ftpPath = null, f_ftpUserName = null, f_ftpPassword = null, f_testFtp = null, f_testFtpPath = null, f_testFtpUserName = null, f_testFtpPassword = null, f_timeCreated = null, f_lastModified = null, f_MINCHAR = 0, f_MINSTORENAMELENGTH = 0, f_MAXCHAR = 0, f_EMPTY_STRING = null, f_ONE_EMPTY_STRING_ARRAY = null], ['RESOURCES' = null], 'org.allbinary.business.context.modules.storefront', class).

jmethod('JcStoreFront', s, jclinit, [],
    [nop,
        set(sf('JcStoreFront', 'RESOURCES'), cat(str(" Resources"), str(fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR))))]).

    
jmethod('JcStoreFront', s, jnew, [],
    [ret(alloc('JcStoreFront', jinit_JcStoreFront, [], false))]).

jmethod('JcStoreFront', i, jinit_JcStoreFront, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_directory), scall('JcDirectory', jm_getInstance, [])),
        set(fld(this, f_stringUtil), scall('JcStringUtil', jm_getInstance, [])),
        set(fld(this, f_abPathUtil), scall('JcAbPathUtil', jm_getInstance, [])),
        set(fld(this, f_name), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_basketName), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_homeHostName), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_homeHostNamePath), fld(fld(this, f_abPathUtil), f_NO_ABPATH)),
        set(fld(this, f_hostName), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_hostNamePath), fld(fld(this, f_abPathUtil), f_NO_ABPATH)),
        set(fld(this, f_testHomeHostName), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_testHomeHostNamePath), fld(fld(this, f_abPathUtil), f_NO_ABPATH)),
        set(fld(this, f_testHostName), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_testHostNamePath), fld(fld(this, f_abPathUtil), f_NO_ABPATH)),
        set(fld(this, f_imagePath), fld(fld(this, f_abPathUtil), f_NO_ABPATH)),
        set(fld(this, f_staticPath), fld(fld(this, f_abPathUtil), f_NO_ABPATH)),
        set(fld(this, f_categoryPath), fld(fld(this, f_abPathUtil), f_NO_ABPATH)),
        set(fld(this, f_inventoryControl), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_subStores), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_tagLocation), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_packageLocation), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_ftp), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_ftpPath), fld(fld(this, f_abPathUtil), f_NO_ABPATH)),
        set(fld(this, f_ftpUserName), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_ftpPassword), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_testFtp), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_testFtpPath), fld(fld(this, f_abPathUtil), f_NO_ABPATH)),
        set(fld(this, f_testFtpUserName), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_testFtpPassword), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_timeCreated), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_lastModified), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_MINCHAR), 0),
        set(fld(this, f_MINSTORENAMELENGTH), 1),
        set(fld(this, f_MAXCHAR), 255),
        set(fld(this, f_EMPTY_STRING), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_ONE_EMPTY_STRING_ARRAY), fld(scall('JcStringUtil', jm_getInstance, []), f_ONE_EMPTY_STRING_ARRAY)),
        set(fld(this, f_contextConfigurationInterface), new('JcContextConfiguration', []))]).

    
jmethod('JcStoreFront', s, jnew, [l_request],
    [ret(alloc('JcStoreFront', jinit_JcStoreFront, [l_request], false))]).

jmethod('JcStoreFront', i, jinit_JcStoreFront, [l_request],
    [ret(overload(this, [jinit_JcStoreFront__1, jinit_JcStoreFront__2], [['L:JcHttpServletRequest'], ['L:JcHashMap']], [l_request]))]).

jmethod('JcStoreFront', i, jinit_JcStoreFront__1, [l_request],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_directory), scall('JcDirectory', jm_getInstance, [])),
        set(fld(this, f_stringUtil), scall('JcStringUtil', jm_getInstance, [])),
        set(fld(this, f_abPathUtil), scall('JcAbPathUtil', jm_getInstance, [])),
        set(fld(this, f_name), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_basketName), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_homeHostName), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_homeHostNamePath), fld(fld(this, f_abPathUtil), f_NO_ABPATH)),
        set(fld(this, f_hostName), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_hostNamePath), fld(fld(this, f_abPathUtil), f_NO_ABPATH)),
        set(fld(this, f_testHomeHostName), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_testHomeHostNamePath), fld(fld(this, f_abPathUtil), f_NO_ABPATH)),
        set(fld(this, f_testHostName), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_testHostNamePath), fld(fld(this, f_abPathUtil), f_NO_ABPATH)),
        set(fld(this, f_imagePath), fld(fld(this, f_abPathUtil), f_NO_ABPATH)),
        set(fld(this, f_staticPath), fld(fld(this, f_abPathUtil), f_NO_ABPATH)),
        set(fld(this, f_categoryPath), fld(fld(this, f_abPathUtil), f_NO_ABPATH)),
        set(fld(this, f_inventoryControl), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_subStores), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_tagLocation), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_packageLocation), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_ftp), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_ftpPath), fld(fld(this, f_abPathUtil), f_NO_ABPATH)),
        set(fld(this, f_ftpUserName), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_ftpPassword), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_testFtp), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_testFtpPath), fld(fld(this, f_abPathUtil), f_NO_ABPATH)),
        set(fld(this, f_testFtpUserName), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_testFtpPassword), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_timeCreated), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_lastModified), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_MINCHAR), 0),
        set(fld(this, f_MINSTORENAMELENGTH), 1),
        set(fld(this, f_MAXCHAR), 255),
        set(fld(this, f_EMPTY_STRING), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_ONE_EMPTY_STRING_ARRAY), fld(scall('JcStringUtil', jm_getInstance, []), f_ONE_EMPTY_STRING_ARRAY)),
        do(send(this, jm_getFormData, [send(new('JcRequestParams', [l_request]), jm_toHashMap, [])])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGING)]), [
            do(send(fld(this, f_logUtil), jm_putF, ["TWB- needs update for adding and updating context configuration - currently defaults to admin context config", this, "StoreFront"]))], []),
        do(send(this, jm_setContextConfigurationInterface, [send(scall('JcContextConfigurationInterfaceFactory', jm_getInstance, []), jm_getInstance, ["Admin"])]))]).

    
jmethod('JcStoreFront', i, jinit_JcStoreFront__2, [l_hashMap],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_directory), scall('JcDirectory', jm_getInstance, [])),
        set(fld(this, f_stringUtil), scall('JcStringUtil', jm_getInstance, [])),
        set(fld(this, f_abPathUtil), scall('JcAbPathUtil', jm_getInstance, [])),
        set(fld(this, f_name), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_basketName), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_homeHostName), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_homeHostNamePath), fld(fld(this, f_abPathUtil), f_NO_ABPATH)),
        set(fld(this, f_hostName), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_hostNamePath), fld(fld(this, f_abPathUtil), f_NO_ABPATH)),
        set(fld(this, f_testHomeHostName), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_testHomeHostNamePath), fld(fld(this, f_abPathUtil), f_NO_ABPATH)),
        set(fld(this, f_testHostName), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_testHostNamePath), fld(fld(this, f_abPathUtil), f_NO_ABPATH)),
        set(fld(this, f_imagePath), fld(fld(this, f_abPathUtil), f_NO_ABPATH)),
        set(fld(this, f_staticPath), fld(fld(this, f_abPathUtil), f_NO_ABPATH)),
        set(fld(this, f_categoryPath), fld(fld(this, f_abPathUtil), f_NO_ABPATH)),
        set(fld(this, f_inventoryControl), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_subStores), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_tagLocation), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_packageLocation), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_ftp), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_ftpPath), fld(fld(this, f_abPathUtil), f_NO_ABPATH)),
        set(fld(this, f_ftpUserName), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_ftpPassword), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_testFtp), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_testFtpPath), fld(fld(this, f_abPathUtil), f_NO_ABPATH)),
        set(fld(this, f_testFtpUserName), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_testFtpPassword), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_timeCreated), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_lastModified), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_MINCHAR), 0),
        set(fld(this, f_MINSTORENAMELENGTH), 1),
        set(fld(this, f_MAXCHAR), 255),
        set(fld(this, f_EMPTY_STRING), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_ONE_EMPTY_STRING_ARRAY), fld(scall('JcStringUtil', jm_getInstance, []), f_ONE_EMPTY_STRING_ARRAY)),
        do(send(this, jm_getFormData, [l_hashMap])),
        local(l_domDocumentString, send(l_hashMap, jm_get, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_CONFIGURATION)])),
        if(eq(l_domDocumentString, null), [
            local(l_document, scall('JcDomDocumentHelper', jm_create, [l_domDocumentString])),
            do(send(this, jm_setContextConfigurationInterface, [send(scall('JcContextConfigurationInterfaceFactory', jm_getInstance, []), jm_getInstance, [l_document])]))], [])]).

    
jmethod('JcStoreFront', i, jm_isColumn, [l_columnName],
    [nop,
        if(or(eq(send(l_columnName, jm_compareTo, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME)]), 0), eq(send(l_columnName, jm_compareTo, [sf('JcUserData', 'MAINEMAIL')]), 0)), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcStoreFront', i, jm_createPath, [l_key, l_hashMap],
    [nop,
        ret(new('JcAbPath', [send(this, jm_create, [fld(this, f_EMPTY_STRING), l_key, l_hashMap]), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]))]).

    
jmethod('JcStoreFront', i, jm_createPath, [l_append, l_key, l_hashMap],
    [nop,
        ret(new('JcAbPath', [send(this, jm_create, [l_append, l_key, l_hashMap]), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]))]).

    
jmethod('JcStoreFront', i, jm_get, [l_key, l_hashMap],
    [nop,
        ret(send(this, jm_create, [fld(this, f_EMPTY_STRING), l_key, l_hashMap]))]).

    
jmethod('JcStoreFront', i, jm_create, [l_append, l_key, l_hashMap],
    [nop,
        local(l_path, send(l_hashMap, jm_get, [l_key])),
        if(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [l_path]), [
            ret(fld(this, f_EMPTY_STRING))], [
            if(send(this, jm_isColumn, [l_path]), [
                ret(cat(str(send(l_hashMap, jm_get, [l_path])), str(l_append)))], [
                ret(l_path)])])]).

    
jmethod('JcStoreFront', i, jm_getFormData, [l_storeHashMap],
    [nop,
        local(l_storeFrontData, scall('JcStoreFrontData', jm_getInstance, [])),
        set(fld(this, f_name), send(l_storeHashMap, jm_get, [fld(l_storeFrontData, f_NAME)])),
        set(fld(this, f_basketName), send(l_storeHashMap, jm_get, [fld(l_storeFrontData, f_NAME)])),
        set(fld(this, f_homeHostName), send(l_storeHashMap, jm_get, [fld(l_storeFrontData, f_HOMEHOSTNAME)])),
        set(fld(this, f_homeHostNamePath), send(this, jm_createPath, [fld(l_storeFrontData, f_HOMEHOSTNAMEPATH), l_storeHashMap])),
        set(fld(this, f_hostName), send(l_storeHashMap, jm_get, [fld(l_storeFrontData, f_HOSTNAME)])),
        set(fld(this, f_hostNamePath), send(this, jm_createPath, [fld(l_storeFrontData, f_HOSTNAMEPATH), l_storeHashMap])),
        set(fld(this, f_testHomeHostName), send(l_storeHashMap, jm_get, [fld(l_storeFrontData, f_TESTHOMEHOSTNAME)])),
        set(fld(this, f_testHomeHostNamePath), send(this, jm_createPath, [fld(l_storeFrontData, f_TESTHOMEHOSTNAMEPATH), l_storeHashMap])),
        set(fld(this, f_testHostName), send(l_storeHashMap, jm_get, [fld(l_storeFrontData, f_TESTHOSTNAME)])),
        set(fld(this, f_testHostNamePath), send(this, jm_createPath, [fld(l_storeFrontData, f_TESTHOSTNAMEPATH), l_storeHashMap])),
        set(fld(this, f_imagePath), send(this, jm_createPath, [sf('JcStoreFront', 'RESOURCES'), fld(l_storeFrontData, f_IMAGEPATH), l_storeHashMap])),
        set(fld(this, f_staticPath), send(this, jm_createPath, [cat(str(" Products"), str(fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR))), fld(l_storeFrontData, f_STATICPATH), l_storeHashMap])),
        set(fld(this, f_categoryPath), send(this, jm_createPath, [sf('JcStoreFront', 'RESOURCES'), fld(l_storeFrontData, f_CATEGORYPATH), l_storeHashMap])),
        set(fld(this, f_inventoryControl), send(l_storeHashMap, jm_get, [fld(l_storeFrontData, f_INVENTORYCONTROL)])),
        set(fld(this, f_subStores), send(l_storeHashMap, jm_get, [fld(l_storeFrontData, f_SUBSTORES)])),
        set(fld(this, f_tagLocation), send(l_storeHashMap, jm_get, [fld(l_storeFrontData, f_TAGLOCATION)])),
        set(fld(this, f_packageLocation), send(l_storeHashMap, jm_get, [fld(l_storeFrontData, f_PACKAGELOCATION)])),
        set(fld(this, f_ftp), send(l_storeHashMap, jm_get, [fld(l_storeFrontData, f_FTP)])),
        set(fld(this, f_ftpPath), send(this, jm_createPath, [fld(l_storeFrontData, f_FTPPATH), l_storeHashMap])),
        set(fld(this, f_ftpUserName), send(l_storeHashMap, jm_get, [fld(l_storeFrontData, f_FTPUSERNAME)])),
        set(fld(this, f_ftpPassword), send(l_storeHashMap, jm_get, [fld(l_storeFrontData, f_FTPPASSWORD)])),
        set(fld(this, f_testFtp), send(l_storeHashMap, jm_get, [fld(l_storeFrontData, f_TESTFTP)])),
        set(fld(this, f_testFtpPath), send(this, jm_createPath, [fld(l_storeFrontData, f_TESTFTPPATH), l_storeHashMap])),
        set(fld(this, f_testFtpUserName), send(l_storeHashMap, jm_get, [fld(l_storeFrontData, f_TESTFTPUSERNAME)])),
        set(fld(this, f_testFtpPassword), send(l_storeHashMap, jm_get, [fld(l_storeFrontData, f_TESTFTPPASSWORD)])),
        set(fld(this, f_timeCreated), send(l_storeHashMap, jm_get, [fld(scall('JcEntryData', jm_getInstance, []), f_TIMECREATED)])),
        set(fld(this, f_lastModified), send(l_storeHashMap, jm_get, [fld(scall('JcEntryData', jm_getInstance, []), f_LASTMODIFIED)]))]).

    
jmethod('JcStoreFront', i, jm_isNameValid, [],
    [nop,
        if(not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isValidRequired, [fld(this, f_name), fld(this, f_MINSTORENAMELENGTH), fld(this, f_MAXCHAR)])), [
            ret(false)], [
            local(l_isEscapedCharactersContained, false),
            local(l_storeNameEscaped, scall('JcStringEscapeUtils', jm_escapeHtml3, [fld(this, f_name)])),
            if(ne(send(fld(this, f_name), jm_compareTo, [l_storeNameEscaped]), 0), [
                set(l_isEscapedCharactersContained, true)], []),
            local(l_stringValidationUtil, scall('JcStringValidationUtil', jm_getInstance, [])),
            local(l_isSpacesContained, false),
            if(send(l_stringValidationUtil, jm_containsSpaces, [fld(this, f_name)]), [
                set(l_isSpacesContained, true)], []),
            if(or(l_isSpacesContained, l_isEscapedCharactersContained), [
                local(l_hashMap, scall('JcSpecialCharacterUtil', jm_getHashMap, [])),
                do(send(l_hashMap, jm_put, [arr([fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)]), fld(this, f_ONE_EMPTY_STRING_ARRAY)])),
                set(fld(this, f_name), send(new('JcReplace', [l_hashMap]), jm_all, [fld(this, f_name)]))], [])]),
        ret(true)]).

    
jmethod('JcStoreFront', i, jm_isValid, [],
    [nop,
        local(l_valid, true),
        set(l_valid, send(this, jm_isNameValid, [])),
        local(l_stringValidationUtil, scall('JcStringValidationUtil', jm_getInstance, [])),
        if(not(send(l_stringValidationUtil, jm_isValidRequired, [fld(this, f_basketName), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
            set(l_valid, false)], []),
        if(not(send(l_stringValidationUtil, jm_isValidRequired, [fld(this, f_homeHostName), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
            set(l_valid, false)], []),
        if(not(send(l_stringValidationUtil, jm_isValidNotRequired, [send(fld(this, f_homeHostNamePath), jm_toString, []), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
            set(l_valid, false)], []),
        if(not(send(l_stringValidationUtil, jm_isValidRequired, [fld(this, f_hostName), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
            set(l_valid, false)], []),
        if(not(send(l_stringValidationUtil, jm_isValidRequired, [send(fld(this, f_hostNamePath), jm_toString, []), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
            set(l_valid, false)], []),
        if(not(send(l_stringValidationUtil, jm_isValidNotRequired, [fld(this, f_testHomeHostName), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
            set(l_valid, false)], []),
        if(not(send(l_stringValidationUtil, jm_isValidNotRequired, [send(fld(this, f_testHomeHostNamePath), jm_toString, []), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
            set(l_valid, false)], []),
        if(not(send(l_stringValidationUtil, jm_isValidNotRequired, [fld(this, f_testHostName), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
            set(l_valid, false)], []),
        if(not(send(l_stringValidationUtil, jm_isValidNotRequired, [send(fld(this, f_testHostNamePath), jm_toString, []), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
            set(l_valid, false)], []),
        if(not(send(l_stringValidationUtil, jm_isValidRequired, [send(fld(this, f_imagePath), jm_toString, []), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
            set(l_valid, false)], []),
        if(not(send(l_stringValidationUtil, jm_isValidRequired, [send(fld(this, f_staticPath), jm_toString, []), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
            set(l_valid, false)], []),
        if(not(send(l_stringValidationUtil, jm_isValidRequired, [send(fld(this, f_categoryPath), jm_toString, []), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
            set(l_valid, false)], []),
        if(not(send(l_stringValidationUtil, jm_isValidRequired, [fld(this, f_inventoryControl), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
            set(l_valid, false)], []),
        if(not(send(l_stringValidationUtil, jm_isValidNotRequired, [fld(this, f_subStores), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
            set(l_valid, false)], []),
        if(not(send(l_stringValidationUtil, jm_isValidNotRequired, [fld(this, f_tagLocation), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
            set(l_valid, false)], []),
        if(not(send(l_stringValidationUtil, jm_isValidRequired, [fld(this, f_packageLocation), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
            set(l_valid, false)], []),
        if(not(send(l_stringValidationUtil, jm_isValidNotRequired, [fld(this, f_ftp), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
            set(l_valid, false)], []),
        if(not(send(l_stringValidationUtil, jm_isValidNotRequired, [send(fld(this, f_ftpPath), jm_toString, []), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
            set(l_valid, false)], []),
        if(not(send(l_stringValidationUtil, jm_isValidNotRequired, [fld(this, f_ftpUserName), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
            set(l_valid, false)], []),
        if(not(send(l_stringValidationUtil, jm_isValidNotRequired, [fld(this, f_ftpPassword), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
            set(l_valid, false)], []),
        if(not(send(l_stringValidationUtil, jm_isValidNotRequired, [fld(this, f_testFtp), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
            set(l_valid, false)], []),
        if(not(send(l_stringValidationUtil, jm_isValidNotRequired, [send(fld(this, f_testFtpPath), jm_toString, []), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
            set(l_valid, false)], []),
        if(not(send(l_stringValidationUtil, jm_isValidNotRequired, [fld(this, f_testFtpUserName), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
            set(l_valid, false)], []),
        if(not(send(l_stringValidationUtil, jm_isValidNotRequired, [fld(this, f_testFtpPassword), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
            set(l_valid, false)], []),
        if(eq(send(l_valid, jm_booleanValue, []), true), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcStoreFront', i, jm_nameValidationInfo, [],
    [nop,
        local(l_stringValidationUtil, scall('JcStringValidationUtil', jm_getInstance, [])),
        if(not(send(l_stringValidationUtil, jm_isValidRequired, [fld(this, f_name), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, ["Name is invalid. Must be < "])),
            do(send(l_stringBuffer, jm_appendint, [fld(this, f_MAXCHAR)])),
            do(send(l_stringBuffer, jm_append, [" and > 0 characters.<br>"])),
            ret(send(l_stringBuffer, jm_toString, []))], []),
        ret(fld(this, f_EMPTY_STRING))]).

    
jmethod('JcStoreFront', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringValidationUtil, scall('JcStringValidationUtil', jm_getInstance, [])),
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [send(this, jm_nameValidationInfo, [])])),
            if(not(send(l_stringValidationUtil, jm_isValidRequired, [fld(this, f_basketName), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
                do(send(l_stringBuffer, jm_append, ["Basket name is invalid. Must be < "])),
                do(send(l_stringBuffer, jm_appendint, [fld(this, f_MAXCHAR)])),
                do(send(l_stringBuffer, jm_append, [" and > 0 characters.<br>"]))], []),
            if(not(send(l_stringValidationUtil, jm_isValidRequired, [fld(this, f_homeHostName), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
                do(send(l_stringBuffer, jm_append, ["Home host name is invalid. Must be < "])),
                do(send(l_stringBuffer, jm_appendint, [fld(this, f_MAXCHAR)])),
                do(send(l_stringBuffer, jm_append, [" and > 0 characters.<br>"]))], []),
            if(not(send(l_stringValidationUtil, jm_isValidNotRequired, [send(fld(this, f_homeHostNamePath), jm_toString, []), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
                do(send(l_stringBuffer, jm_append, ["Home host name path is invalid. Must be < "])),
                do(send(l_stringBuffer, jm_appendint, [fld(this, f_MAXCHAR)])),
                do(send(l_stringBuffer, jm_append, [" and > 0 characters.<br>"]))], []),
            if(not(send(l_stringValidationUtil, jm_isValidRequired, [fld(this, f_hostName), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
                do(send(l_stringBuffer, jm_append, ["Host name is invalid. Must be < "])),
                do(send(l_stringBuffer, jm_appendint, [fld(this, f_MAXCHAR)])),
                do(send(l_stringBuffer, jm_append, [" and > 0 characters.<br>"]))], []),
            if(not(send(l_stringValidationUtil, jm_isValidRequired, [send(fld(this, f_hostNamePath), jm_toString, []), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
                do(send(l_stringBuffer, jm_append, ["Host name path is invalid. Must be < "])),
                do(send(l_stringBuffer, jm_appendint, [fld(this, f_MAXCHAR)])),
                do(send(l_stringBuffer, jm_append, [" and > 0 characters.<br>"]))], []),
            if(not(send(l_stringValidationUtil, jm_isValidNotRequired, [fld(this, f_testHomeHostName), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
                do(send(l_stringBuffer, jm_append, [cat(str(cat(str("Test home host name is invalid. Must be < "), str(fld(this, f_MAXCHAR)))), str(" and > 0 characters.<br>"))]))], []),
            if(not(send(l_stringValidationUtil, jm_isValidNotRequired, [send(fld(this, f_testHomeHostNamePath), jm_toString, []), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
                do(send(l_stringBuffer, jm_append, [cat(str(cat(str("Test home host name path is invalid. Must be < "), str(fld(this, f_MAXCHAR)))), str(" and > 0 characters.<br>"))]))], []),
            if(not(send(l_stringValidationUtil, jm_isValidNotRequired, [fld(this, f_testHostName), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
                do(send(l_stringBuffer, jm_append, [cat(str(cat(str("Test host name is invalid. Must be < "), str(fld(this, f_MAXCHAR)))), str(" and > 0 characters.<br>"))]))], []),
            if(not(send(l_stringValidationUtil, jm_isValidNotRequired, [send(fld(this, f_testHostNamePath), jm_toString, []), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
                do(send(l_stringBuffer, jm_append, [cat(str(cat(str("Test host name path is invalid. Must be < "), str(fld(this, f_MAXCHAR)))), str(" and > 0 characters.<br>"))]))], []),
            if(not(send(l_stringValidationUtil, jm_isValidRequired, [send(fld(this, f_imagePath), jm_toString, []), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
                do(send(l_stringBuffer, jm_append, [cat(str(cat(str("Image path is invalid. Must be < "), str(fld(this, f_MAXCHAR)))), str(" and > 0 characters.<br>"))]))], []),
            if(not(send(l_stringValidationUtil, jm_isValidRequired, [send(fld(this, f_staticPath), jm_toString, []), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
                do(send(l_stringBuffer, jm_append, [cat(str(cat(str("Static path is invalid. Must be < "), str(fld(this, f_MAXCHAR)))), str(" and > 0 characters.<br>"))]))], []),
            if(not(send(l_stringValidationUtil, jm_isValidRequired, [send(fld(this, f_categoryPath), jm_toString, []), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
                do(send(l_stringBuffer, jm_append, [cat(str(cat(str("Category path is invalid. Must be < "), str(fld(this, f_MAXCHAR)))), str(" and > 0 characters.<br>"))]))], []),
            if(not(send(l_stringValidationUtil, jm_isValidRequired, [fld(this, f_inventoryControl), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
                do(send(l_stringBuffer, jm_append, [cat(str(cat(str("Inventory control is invalid. Must be < "), str(fld(this, f_MAXCHAR)))), str(" and > 0 characters.<br>"))]))], []),
            if(not(send(l_stringValidationUtil, jm_isValidNotRequired, [fld(this, f_subStores), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
                do(send(l_stringBuffer, jm_append, [cat(str(cat(str("Sub stores is invalid. Must be < "), str(fld(this, f_MAXCHAR)))), str(" and > 0 characters.<br>"))]))], []),
            if(not(send(l_stringValidationUtil, jm_isValidNotRequired, [fld(this, f_tagLocation), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
                do(send(l_stringBuffer, jm_append, [cat(str(cat(str("Tag location is invalid. Must be < "), str(fld(this, f_MAXCHAR)))), str(" and > 0 characters.<br>"))]))], []),
            if(not(send(l_stringValidationUtil, jm_isValidRequired, [fld(this, f_packageLocation), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
                do(send(l_stringBuffer, jm_append, [cat(str(cat(str("Package location is invalid. Must be < "), str(fld(this, f_MAXCHAR)))), str(" and > 0 characters.<br>"))]))], []),
            if(not(send(l_stringValidationUtil, jm_isValidNotRequired, [fld(this, f_ftp), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
                do(send(l_stringBuffer, jm_append, [cat(str(cat(str("Ftp is invalid. Must be < "), str(fld(this, f_MAXCHAR)))), str(" and > 0 characters.<br>"))]))], []),
            if(not(send(l_stringValidationUtil, jm_isValidNotRequired, [send(fld(this, f_ftpPath), jm_toString, []), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
                do(send(l_stringBuffer, jm_append, [cat(str(cat(str("Ftp path is invalid. Must be < "), str(fld(this, f_MAXCHAR)))), str(" and > 0 characters.<br>"))]))], []),
            if(not(send(l_stringValidationUtil, jm_isValidNotRequired, [fld(this, f_ftpUserName), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
                do(send(l_stringBuffer, jm_append, [cat(str(cat(str("Ftp username is invalid. Must be < "), str(fld(this, f_MAXCHAR)))), str(" and > 0 characters.<br>"))]))], []),
            if(not(send(l_stringValidationUtil, jm_isValidNotRequired, [fld(this, f_ftpPassword), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
                do(send(l_stringBuffer, jm_append, [cat(str(cat(str("Ftp password is invalid. Must be < "), str(fld(this, f_MAXCHAR)))), str(" and > 0 characters.<br>"))]))], []),
            if(not(send(l_stringValidationUtil, jm_isValidNotRequired, [fld(this, f_testFtp), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
                do(send(l_stringBuffer, jm_append, [cat(str(cat(str("Test ftp is invalid. Must be < "), str(fld(this, f_MAXCHAR)))), str(" and > 0 characters.<br>"))]))], []),
            if(not(send(l_stringValidationUtil, jm_isValidNotRequired, [send(fld(this, f_testFtpPath), jm_toString, []), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
                do(send(l_stringBuffer, jm_append, [cat(str(cat(str("Test ftp Path is invalid. Must be < "), str(fld(this, f_MAXCHAR)))), str(" and > 0 characters.<br>"))]))], []),
            if(not(send(l_stringValidationUtil, jm_isValidNotRequired, [fld(this, f_testFtpUserName), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
                do(send(l_stringBuffer, jm_append, [cat(str(cat(str("Test ftp username is invalid. Must be < "), str(fld(this, f_MAXCHAR)))), str(" and > 0 characters.<br>"))]))], []),
            if(not(send(l_stringValidationUtil, jm_isValidNotRequired, [fld(this, f_testFtpPassword), fld(this, f_MINCHAR), fld(this, f_MAXCHAR)])), [
                do(send(l_stringBuffer, jm_append, [cat(str(cat(str("Test ftp password is invalid. Must be < "), str(fld(this, f_MAXCHAR)))), str(" and > 0 characters.<br>"))]))], []),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Validating Form")])], none)]).

    
jmethod('JcStoreFront', i, jm_getTestHtmlPath, [],
    [nop,
        ret(bin(i, add, scall('JcURLGLOBALS', jm_getTestHtmlPath, []), send(this, jm_getCurrentHostNamePath, [])))]).

    
jmethod('JcStoreFront', i, jm_getCurrentHostName, [],
    [nop,
        local(l_location, fld(this, f_EMPTY_STRING)),
        if(scall('JcURLGLOBALS', jm_isTestingMode, []), [
            set(l_location, send(this, jm_getTestHostName, []))], [
            set(l_location, send(this, jm_getHostName, []))]),
        ret(l_location)]).

    
jmethod('JcStoreFront', i, jm_getCurrentHostNamePath, [],
    [nop,
        local(l_location, fld(this, f_EMPTY_STRING)),
        if(scall('JcURLGLOBALS', jm_isTestingMode, []), [
            set(l_location, send(this, jm_getTestHostNamePath, []))], [
            set(l_location, send(this, jm_getHostNamePath, []))]),
        ret(l_location)]).

    
jmethod('JcStoreFront', i, jm_getCurrentHomeHostName, [],
    [nop,
        local(l_location, fld(this, f_EMPTY_STRING)),
        if(scall('JcURLGLOBALS', jm_isTestingMode, []), [
            set(l_location, send(this, jm_getTestHomeHostName, []))], [
            set(l_location, send(this, jm_getHomeHostName, []))]),
        ret(l_location)]).

    
jmethod('JcStoreFront', i, jm_getCurrentHomeHostNamePath, [],
    [nop,
        local(l_location, fld(this, f_EMPTY_STRING)),
        if(scall('JcURLGLOBALS', jm_isTestingMode, []), [
            set(l_location, send(this, jm_getTestHomeHostNamePath, []))], [
            set(l_location, send(this, jm_getHomeHostNamePath, []))]),
        ret(l_location)]).

    
jmethod('JcStoreFront', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcStoreFront', i, jm_getBasketName, [],
    [nop,
        ret(fld(this, f_basketName))]).

    
jmethod('JcStoreFront', i, jm_getHomeHostName, [],
    [nop,
        ret(fld(this, f_homeHostName))]).

    
jmethod('JcStoreFront', i, jm_getHomeHostNamePath, [],
    [nop,
        ret(send(fld(this, f_homeHostNamePath), jm_toString, []))]).

    
jmethod('JcStoreFront', i, jm_getHostName, [],
    [nop,
        ret(fld(this, f_hostName))]).

    
jmethod('JcStoreFront', i, jm_getHostNamePath, [],
    [nop,
        ret(send(fld(this, f_hostNamePath), jm_toString, []))]).

    
jmethod('JcStoreFront', i, jm_getTestHomeHostName, [],
    [nop,
        ret(fld(this, f_testHomeHostName))]).

    
jmethod('JcStoreFront', i, jm_getTestHomeHostNamePath, [],
    [nop,
        ret(send(fld(this, f_testHomeHostNamePath), jm_toString, []))]).

    
jmethod('JcStoreFront', i, jm_getTestHostName, [],
    [nop,
        ret(fld(this, f_testHostName))]).

    
jmethod('JcStoreFront', i, jm_getTestHostNamePath, [],
    [nop,
        ret(send(fld(this, f_testHostNamePath), jm_toString, []))]).

    
jmethod('JcStoreFront', i, jm_getStaticPath, [],
    [nop,
        ret(send(fld(this, f_staticPath), jm_toString, []))]).

    
jmethod('JcStoreFront', i, jm_getCategoryPath, [],
    [nop,
        ret(send(fld(this, f_categoryPath), jm_toString, []))]).

    
jmethod('JcStoreFront', i, jm_getInventoryControl, [],
    [nop,
        ret(fld(this, f_inventoryControl))]).

    
jmethod('JcStoreFront', i, jm_getSubStores, [],
    [nop,
        try([
            local(l_tokenizer, new('JcTokenizer', [fld(scall('JcCommonSeps', jm_getInstance, []), f_SEMICOLON)])),
            local(l_subStoreVector, send(l_tokenizer, jm_getTokensFromString, [fld(this, f_subStores), new('JcBasicArrayListD', [])])),
            ret(l_subStoreVector)], [c(['JcException'], l_e, [
            throw(l_e)])], none)]).

    
jmethod('JcStoreFront', i, jm_getTagLocation, [],
    [nop,
        ret(fld(this, f_tagLocation))]).

    
jmethod('JcStoreFront', i, jm_getPackageLocation, [],
    [nop,
        ret(fld(this, f_packageLocation))]).

    
jmethod('JcStoreFront', i, jm_getFtp, [],
    [nop,
        ret(fld(this, f_ftp))]).

    
jmethod('JcStoreFront', i, jm_getFtpUserName, [],
    [nop,
        ret(fld(this, f_ftpUserName))]).

    
jmethod('JcStoreFront', i, jm_getFtpPassword, [],
    [nop,
        ret(fld(this, f_ftpPassword))]).

    
jmethod('JcStoreFront', i, jm_getTestFtp, [],
    [nop,
        ret(fld(this, f_testFtp))]).

    
jmethod('JcStoreFront', i, jm_getTestFtpUserName, [],
    [nop,
        ret(fld(this, f_testFtpUserName))]).

    
jmethod('JcStoreFront', i, jm_getTestFtpPassword, [],
    [nop,
        ret(fld(this, f_testFtpPassword))]).

    
jmethod('JcStoreFront', i, jm_getFtpPath, [],
    [nop,
        ret(send(fld(this, f_ftpPath), jm_toString, []))]).

    
jmethod('JcStoreFront', i, jm_getTestFtpPath, [],
    [nop,
        ret(send(fld(this, f_testFtpPath), jm_toString, []))]).

    
jmethod('JcStoreFront', i, jm_getTimeCreated, [],
    [nop,
        ret(fld(this, f_timeCreated))]).

    
jmethod('JcStoreFront', i, jm_getLastModified, [],
    [nop,
        ret(fld(this, f_lastModified))]).

    
jmethod('JcStoreFront', i, jm_setName, [l_value],
    [nop,
        set(fld(this, f_name), l_value)]).

    
jmethod('JcStoreFront', i, jm_setBasketName, [l_value],
    [nop,
        set(fld(this, f_basketName), l_value)]).

    
jmethod('JcStoreFront', i, jm_setHomeHostName, [l_value],
    [nop,
        set(fld(this, f_homeHostName), l_value)]).

    
jmethod('JcStoreFront', i, jm_setHomeHostNamePath, [l_value],
    [nop,
        set(fld(this, f_homeHostNamePath), new('JcAbPath', [l_value, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]))]).

    
jmethod('JcStoreFront', i, jm_setHostName, [l_value],
    [nop,
        set(fld(this, f_hostName), l_value)]).

    
jmethod('JcStoreFront', i, jm_setHostNamePath, [l_value],
    [nop,
        set(fld(this, f_hostNamePath), new('JcAbPath', [l_value, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]))]).

    
jmethod('JcStoreFront', i, jm_setTestHomeHostName, [l_value],
    [nop,
        set(fld(this, f_testHomeHostName), l_value)]).

    
jmethod('JcStoreFront', i, jm_setTestHomeHostNamePath, [l_value],
    [nop,
        set(fld(this, f_testHomeHostNamePath), new('JcAbPath', [l_value, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]))]).

    
jmethod('JcStoreFront', i, jm_setTestHostName, [l_value],
    [nop,
        set(fld(this, f_testHostName), l_value)]).

    
jmethod('JcStoreFront', i, jm_setTestHostNamePath, [l_value],
    [nop,
        set(fld(this, f_testHostNamePath), new('JcAbPath', [l_value, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]))]).

    
jmethod('JcStoreFront', i, jm_setImagePath, [l_value],
    [nop,
        set(fld(this, f_imagePath), new('JcAbPath', [l_value, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]))]).

    
jmethod('JcStoreFront', i, jm_setStaticPath, [l_value],
    [nop,
        set(fld(this, f_staticPath), new('JcAbPath', [l_value, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]))]).

    
jmethod('JcStoreFront', i, jm_setCategoryPath, [l_value],
    [nop,
        set(fld(this, f_categoryPath), new('JcAbPath', [l_value, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]))]).

    
jmethod('JcStoreFront', i, jm_setSubStores, [l_value],
    [nop,
        set(fld(this, f_subStores), l_value)]).

    
jmethod('JcStoreFront', i, jm_setTagLocation, [l_value],
    [nop,
        set(fld(this, f_tagLocation), l_value)]).

    
jmethod('JcStoreFront', i, jm_setPackageLocation, [l_value],
    [nop,
        set(fld(this, f_packageLocation), l_value)]).

    
jmethod('JcStoreFront', i, jm_setInventoryControl, [l_value],
    [nop,
        set(fld(this, f_inventoryControl), l_value)]).

    
jmethod('JcStoreFront', i, jm_getPackageLocation, [l_value],
    [nop,
        set(fld(this, f_packageLocation), l_value)]).

    
jmethod('JcStoreFront', i, jm_setFtp, [l_value],
    [nop,
        set(fld(this, f_ftp), l_value)]).

    
jmethod('JcStoreFront', i, jm_setFtpUserName, [l_value],
    [nop,
        set(fld(this, f_ftpUserName), l_value)]).

    
jmethod('JcStoreFront', i, jm_setFtpPassword, [l_value],
    [nop,
        set(fld(this, f_ftpPassword), l_value)]).

    
jmethod('JcStoreFront', i, jm_setTestFtp, [l_value],
    [nop,
        set(fld(this, f_testFtp), l_value)]).

    
jmethod('JcStoreFront', i, jm_setTestFtpUserName, [l_value],
    [nop,
        set(fld(this, f_testFtpUserName), l_value)]).

    
jmethod('JcStoreFront', i, jm_setTestFtpPassword, [l_value],
    [nop,
        set(fld(this, f_testFtpPassword), l_value)]).

    
jmethod('JcStoreFront', i, jm_setTimeCreated, [l_value],
    [nop,
        set(fld(this, f_timeCreated), l_value)]).

    
jmethod('JcStoreFront', i, jm_setLastModified, [l_value],
    [nop,
        set(fld(this, f_lastModified), l_value)]).

    
jmethod('JcStoreFront', i, jm_setFtpPath, [l_value],
    [nop,
        set(fld(this, f_ftpPath), new('JcAbPath', [l_value, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]))]).

    
jmethod('JcStoreFront', i, jm_setTestFtpPath, [l_value],
    [nop,
        set(fld(this, f_testFtpPath), new('JcAbPath', [l_value, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]))]).

    
jmethod('JcStoreFront', i, jm_createDirectories, [],
    [nop,
        local(l_storeAbPath, new('JcAbPath', [cat(str(scall('JcURLGLOBALS', jm_getWebappPath, [])), str(send(this, jm_getCurrentHomeHostNamePath, []))), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
        if(not(send(fld(this, f_directory), jm_create, [l_storeAbPath])), [
            ret(false)], []),
        if(not(send(fld(this, f_directory), jm_create, [new('JcAbPath', [bin(i, add, l_storeAbPath, send(this, jm_getCategoryPath, [])), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])])), [
            ret(false)], []),
        if(not(send(fld(this, f_directory), jm_create, [new('JcAbPath', [bin(i, add, l_storeAbPath, send(this, jm_getStaticPath, [])), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])])), [
            ret(false)], []),
        ret(true)]).

    
jmethod('JcStoreFront', i, jm_install, [l_current, l_total],
    [nop,
        try([
            if(not(send(this, jm_createDirectories, [])), [
                throw(new('JcException', ["Unable to create store directories"]))], []),
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
            do(send(l_stringBuffer, jm_append, [scall('JcURLGLOBALS', jm_getMainPath, [])])),
            do(send(l_stringBuffer, jm_append, [fld(scall('JcFREEBLISKET_PATH_GLOBALS', jm_getInstance, []), f_XSLPATH)])),
            local(l_viewPath, send(l_stringBuffer, jm_toString, [])),
            do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
            do(send(l_stringBuffer, jm_append, [l_viewPath])),
            do(send(l_stringBuffer, jm_append, [fld(scall('JcFREEBLISKET_PATH_GLOBALS', jm_getInstance, []), f_INSTALLPATH)])),
            local(l_fromDirectoryAbPath, new('JcAbPath', [send(l_stringBuffer, jm_toString, []), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
            do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
            do(send(l_stringBuffer, jm_append, [l_viewPath])),
            do(send(l_stringBuffer, jm_append, ["special"])),
            do(send(l_stringBuffer, jm_append, [fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR)])),
            local(l_fromSpecialDirectoryAbPath, new('JcAbPath', [send(l_stringBuffer, jm_toString, []), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
            do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
            do(send(l_stringBuffer, jm_append, [l_viewPath])),
            do(send(l_stringBuffer, jm_append, [send(this, jm_getName, [])])),
            do(send(l_stringBuffer, jm_append, [fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR)])),
            local(l_toDirectoryAbPath, new('JcAbPath', [send(l_stringBuffer, jm_toString, []), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
            if(eq(l_current, 0), [
                if(not(send(fld(this, f_directory), jm_create, [l_toDirectoryAbPath])), [
                    throw(new('JcException', [cat(str("Unable to create store view directory: "), str(send(l_toDirectoryAbPath, jm_toString, [])))]))], [])], []),
            local(l_viewTotal, bin(i, div, bin(i, mul, l_total, 85), 100)),
            local(l_installTotal, bin(i, div, bin(i, mul, l_total, 93), 100)),
            if(cmp(lt, l_current, l_viewTotal), [
                local(l_file, scall('JcAbFile', jm_createAbFileFromAbPath, [l_fromSpecialDirectoryAbPath])),
                if(send(l_file, jm_isDirectory, []), [
                    local(l_halfViewTotal, bin(i, div, l_viewTotal, 2)),
                    if(cmp(lt, l_current, l_halfViewTotal), [
                        do(send(this, jm_installViews, [l_fromSpecialDirectoryAbPath, l_toDirectoryAbPath, l_current, l_halfViewTotal]))], [
                        if(cmp(lt, l_current, l_viewTotal), [
                        do(send(this, jm_installViews, [l_fromDirectoryAbPath, l_toDirectoryAbPath, bin(i, sub, l_current, l_halfViewTotal), bin(i, sub, l_viewTotal, l_halfViewTotal)]))], [])])], [
                    do(send(this, jm_installViews, [l_fromDirectoryAbPath, l_toDirectoryAbPath, l_current, l_viewTotal]))])], [
                if(cmp(lt, l_current, l_installTotal), [
                do(send(this, jm_installResources, [l_fromDirectoryAbPath, bin(i, sub, l_current, l_viewTotal), bin(i, sub, l_installTotal, l_viewTotal)]))], [
                do(send(this, jm_installMedia, [l_fromDirectoryAbPath, bin(i, sub, l_current, l_installTotal), bin(i, sub, l_total, l_installTotal)]))])])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "install()", l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcStoreFront', i, jm_installViews, [l_fromDirectoryAbPath, l_toDirectoryAbPath, l_current, l_total],
    [nop,
        do(send(scall('JcFileUtil', jm_getInstance, []), jm_copyDirectoryPortion, [l_fromDirectoryAbPath, l_toDirectoryAbPath, true, false, l_current, l_total]))]).

    
jmethod('JcStoreFront', i, jm_installResources, [l_fromDirectoryAbPath, l_current, l_total],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [send(l_fromDirectoryAbPath, jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR)])),
        do(send(l_stringBuffer, jm_append, ["Resources"])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR)])),
        local(l_installCategoryAbPath, new('JcAbPath', [send(l_stringBuffer, jm_toString, []), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
        do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
        do(send(l_stringBuffer, jm_append, [scall('JcURLGLOBALS', jm_getMainPath, [])])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getCurrentHomeHostNamePath, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR)])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getCategoryPath, [])])),
        local(l_categoryAbPath, new('JcAbPath', [send(l_stringBuffer, jm_toString, []), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
        do(send(scall('JcFileUtil', jm_getInstance, []), jm_copyDirectoryPortion, [l_installCategoryAbPath, l_categoryAbPath, true, false, l_current, l_total]))]).

    
jmethod('JcStoreFront', i, jm_installMedia, [l_fromDirectoryAbPath, l_current, l_total],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [send(l_fromDirectoryAbPath, jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR)])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcFREEBLISKET_PATH_GLOBALS', jm_getInstance, []), f_TEMPLATEPATH)])),
        do(send(l_stringBuffer, jm_append, ["images"])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR)])),
        local(l_viewStoreImagesDirectoryAbPath, new('JcAbPath', [send(l_stringBuffer, jm_toString, []), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
        local(l_storeAbPath, new('JcAbPath', [cat(str(scall('JcURLGLOBALS', jm_getWebappPath, [])), str(send(this, jm_getCurrentHomeHostNamePath, []))), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
        do(send(scall('JcFileUtil', jm_getInstance, []), jm_copyDirectoryPortion, [l_viewStoreImagesDirectoryAbPath, l_storeAbPath, true, false, l_current, l_total]))]).

    
jmethod('JcStoreFront', i, jm_toVector, [],
    [nop,
        local(l_dataVector, new('JcBasicArrayListD', [])),
        do(send(l_dataVector, jm_add, [fld(this, f_name)])),
        do(send(l_dataVector, jm_add, [fld(this, f_homeHostName)])),
        do(send(l_dataVector, jm_add, [send(fld(this, f_homeHostNamePath), jm_toString, [])])),
        do(send(l_dataVector, jm_add, [fld(this, f_hostName)])),
        do(send(l_dataVector, jm_add, [send(fld(this, f_hostNamePath), jm_toString, [])])),
        do(send(l_dataVector, jm_add, [fld(this, f_testHomeHostName)])),
        do(send(l_dataVector, jm_add, [send(fld(this, f_testHomeHostNamePath), jm_toString, [])])),
        do(send(l_dataVector, jm_add, [fld(this, f_testHostName)])),
        do(send(l_dataVector, jm_add, [send(fld(this, f_testHostNamePath), jm_toString, [])])),
        do(send(l_dataVector, jm_add, [send(fld(this, f_imagePath), jm_toString, [])])),
        do(send(l_dataVector, jm_add, [send(fld(this, f_staticPath), jm_toString, [])])),
        do(send(l_dataVector, jm_add, [send(fld(this, f_categoryPath), jm_toString, [])])),
        do(send(l_dataVector, jm_add, [fld(this, f_inventoryControl)])),
        local(l_contextConfigurationDomDocumentMapping, new('JcContextConfigurationDomDocumentMapping', [send(this, jm_getContextConfigurationInterface, [])])),
        do(send(l_dataVector, jm_add, [send(l_contextConfigurationDomDocumentMapping, jm_toDomDocumentString, [])])),
        do(send(l_dataVector, jm_add, [fld(this, f_subStores)])),
        do(send(l_dataVector, jm_add, [fld(this, f_tagLocation)])),
        do(send(l_dataVector, jm_add, [fld(this, f_packageLocation)])),
        do(send(l_dataVector, jm_add, [fld(this, f_ftp)])),
        do(send(l_dataVector, jm_add, [send(fld(this, f_ftpPath), jm_toString, [])])),
        do(send(l_dataVector, jm_add, [fld(this, f_ftpUserName)])),
        do(send(l_dataVector, jm_add, [fld(this, f_ftpPassword)])),
        do(send(l_dataVector, jm_add, [fld(this, f_testFtp)])),
        do(send(l_dataVector, jm_add, [send(fld(this, f_testFtpPath), jm_toString, [])])),
        do(send(l_dataVector, jm_add, [fld(this, f_testFtpUserName)])),
        do(send(l_dataVector, jm_add, [fld(this, f_testFtpPassword)])),
        local(l_calendar, scall('JcCalendar', jm_getInstance, [])),
        local(l_time, rt(newString, [send(send(l_calendar, jm_getTimeInMillis, []), jm_toString, [])])),
        do(send(l_dataVector, jm_add, [l_time])),
        do(send(l_dataVector, jm_add, [l_time])),
        ret(l_dataVector)]).

    
jmethod('JcStoreFront', i, jm_toHashMap, [],
    [nop,
        local(l_storeFrontData, scall('JcStoreFrontData', jm_getInstance, [])),
        local(l_dataHashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_dataHashMap, jm_put, [fld(l_storeFrontData, f_NAME), fld(this, f_name)])),
        do(send(l_dataHashMap, jm_put, [fld(l_storeFrontData, f_HOMEHOSTNAME), fld(this, f_homeHostName)])),
        do(send(l_dataHashMap, jm_put, [fld(l_storeFrontData, f_HOMEHOSTNAMEPATH), send(fld(this, f_homeHostNamePath), jm_toString, [])])),
        do(send(l_dataHashMap, jm_put, [fld(l_storeFrontData, f_HOSTNAME), fld(this, f_hostName)])),
        do(send(l_dataHashMap, jm_put, [fld(l_storeFrontData, f_HOSTNAMEPATH), send(fld(this, f_hostNamePath), jm_toString, [])])),
        do(send(l_dataHashMap, jm_put, [fld(l_storeFrontData, f_TESTHOMEHOSTNAME), fld(this, f_testHomeHostName)])),
        do(send(l_dataHashMap, jm_put, [fld(l_storeFrontData, f_TESTHOMEHOSTNAMEPATH), send(fld(this, f_testHomeHostNamePath), jm_toString, [])])),
        do(send(l_dataHashMap, jm_put, [fld(l_storeFrontData, f_TESTHOSTNAME), fld(this, f_testHostName)])),
        do(send(l_dataHashMap, jm_put, [fld(l_storeFrontData, f_TESTHOSTNAMEPATH), send(fld(this, f_testHostNamePath), jm_toString, [])])),
        do(send(l_dataHashMap, jm_put, [fld(l_storeFrontData, f_IMAGEPATH), send(fld(this, f_imagePath), jm_toString, [])])),
        do(send(l_dataHashMap, jm_put, [fld(l_storeFrontData, f_STATICPATH), send(fld(this, f_staticPath), jm_toString, [])])),
        do(send(l_dataHashMap, jm_put, [fld(l_storeFrontData, f_CATEGORYPATH), send(fld(this, f_categoryPath), jm_toString, [])])),
        do(send(l_dataHashMap, jm_put, [fld(l_storeFrontData, f_INVENTORYCONTROL), fld(this, f_inventoryControl)])),
        local(l_contextConfigurationDomDocumentMapping, new('JcContextConfigurationDomDocumentMapping', [send(this, jm_getContextConfigurationInterface, [])])),
        do(send(l_dataHashMap, jm_put, [fld(l_storeFrontData, f_CONFIGURATION), send(l_contextConfigurationDomDocumentMapping, jm_toDomDocumentString, [])])),
        do(send(l_dataHashMap, jm_put, [fld(l_storeFrontData, f_SUBSTORES), fld(this, f_subStores)])),
        do(send(l_dataHashMap, jm_put, [fld(l_storeFrontData, f_TAGLOCATION), fld(this, f_tagLocation)])),
        do(send(l_dataHashMap, jm_put, [fld(l_storeFrontData, f_PACKAGELOCATION), fld(this, f_packageLocation)])),
        do(send(l_dataHashMap, jm_put, [fld(l_storeFrontData, f_FTP), fld(this, f_ftp)])),
        do(send(l_dataHashMap, jm_put, [fld(l_storeFrontData, f_FTPPATH), send(fld(this, f_ftpPath), jm_toString, [])])),
        do(send(l_dataHashMap, jm_put, [fld(l_storeFrontData, f_FTPUSERNAME), fld(this, f_ftpUserName)])),
        do(send(l_dataHashMap, jm_put, [fld(l_storeFrontData, f_FTPPASSWORD), fld(this, f_ftpPassword)])),
        do(send(l_dataHashMap, jm_put, [fld(l_storeFrontData, f_TESTFTP), fld(this, f_testFtp)])),
        do(send(l_dataHashMap, jm_put, [fld(l_storeFrontData, f_TESTFTPPATH), send(fld(this, f_testFtpPath), jm_toString, [])])),
        do(send(l_dataHashMap, jm_put, [fld(l_storeFrontData, f_TESTFTPUSERNAME), fld(this, f_testFtpUserName)])),
        do(send(l_dataHashMap, jm_put, [fld(l_storeFrontData, f_TESTFTPPASSWORD), fld(this, f_testFtpPassword)])),
        local(l_calendar, scall('JcCalendar', jm_getInstance, [])),
        local(l_time, rt(newString, [send(send(l_calendar, jm_getTimeInMillis, []), jm_toString, [])])),
        do(send(l_dataHashMap, jm_put, [fld(scall('JcEntryData', jm_getInstance, []), f_LASTMODIFIED), l_time])),
        ret(l_dataHashMap)]).

    
jmethod('JcStoreFront', i, jm_getKey, [],
    [nop,
        ret(send(this, jm_getName, []))]).

    
jmethod('JcStoreFront', i, jm_getContextConfigurationInterface, [],
    [nop,
        ret(fld(this, f_contextConfigurationInterface))]).

    
jmethod('JcStoreFront', i, jm_setContextConfigurationInterface, [l_contextConfigurationInterface],
    [nop,
        set(fld(this, f_contextConfigurationInterface), l_contextConfigurationInterface)]).

