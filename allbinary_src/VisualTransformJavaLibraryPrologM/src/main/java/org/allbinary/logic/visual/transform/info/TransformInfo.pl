% Generated Code Do Not Modify

jclass('JcTransformInfo', 'JObject', ['JcTransformInfoInterface'], [f_logUtil = null, f_commonStrings = null, f_abeClientInformation = null, f_isChild = false, f_name = null, f_storeName = null, f_objectFileName = null, f_anyType = null, f_objectConfigFileName = null, f_objectConfigInterface = null, f_template = null, f_templateFileName = null, f_dataFileName = null, f_data = null], [], 'org.allbinary.logic.visual.transform.info', class).

jmethod('JcTransformInfo', s, jclinit, [],
    [nop]).

    
jmethod('JcTransformInfo', s, jnew, [],
    [ret(alloc('JcTransformInfo', jinit_JcTransformInfo, [], false))]).

jmethod('JcTransformInfo', i, jinit_JcTransformInfo, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_abeClientInformation), scall('JcServiceClientInformationInterfaceFactory', jm_getInstance, [])),
        set(fld(this, f_isChild), false),
        set(fld(this, f_data), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))]).

    
jmethod('JcTransformInfo', s, jnew, [l_name],
    [ret(alloc('JcTransformInfo', jinit_JcTransformInfo, [l_name], false))]).

jmethod('JcTransformInfo', i, jinit_JcTransformInfo, [l_name],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_abeClientInformation), scall('JcServiceClientInformationInterfaceFactory', jm_getInstance, [])),
        set(fld(this, f_isChild), false),
        set(fld(this, f_data), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        do(send(this, jm_setName, [l_name]))]).

    
jmethod('JcTransformInfo', s, jnew, [l_name, l_objectFileName, l_objectConfigFileName, l_templateFileName, l_dataFileName],
    [ret(alloc('JcTransformInfo', jinit_JcTransformInfo, [l_name, l_objectFileName, l_objectConfigFileName, l_templateFileName, l_dataFileName], false))]).

jmethod('JcTransformInfo', i, jinit_JcTransformInfo, [l_name, l_objectFileName, l_objectConfigFileName, l_templateFileName, l_dataFileName],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_abeClientInformation), scall('JcServiceClientInformationInterfaceFactory', jm_getInstance, [])),
        set(fld(this, f_isChild), false),
        set(fld(this, f_data), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        do(send(this, jm_setName, [l_name])),
        do(send(this, jm_setObjectFile, [l_objectFileName])),
        do(send(this, jm_setObjectConfigFile, [l_objectConfigFileName])),
        do(send(this, jm_setTemplateFile, [l_templateFileName])),
        do(send(this, jm_setDataFile, [l_dataFileName]))]).

    
jmethod('JcTransformInfo', i, jm_override, [l_hashMap],
    [nop,
        local(l_transformInfoData, scall('JcTransformInfoData', jm_getInstance, [])),
        local(l_stringValidationUtil, scall('JcStringValidationUtil', jm_getInstance, [])),
        local(l_aName, send(l_hashMap, jm_get, [fld(l_transformInfoData, f_NAME)])),
        if(not(send(l_stringValidationUtil, jm_isEmpty, [l_aName])), [
            set(fld(this, f_name), l_aName)], []),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, ["TransformInfo properties overridden for: "])),
            do(send(l_stringBuffer, jm_append, [send(this, jm_getName, [])])),
            do(send(l_stringBuffer, jm_append, [jesc("\\n properties: ")])),
            do(send(l_stringBuffer, jm_append, [send(l_hashMap, jm_toString, [])])),
            do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "override(HashMap hashMap)"]))], []),
        local(l_aStoreName, send(l_hashMap, jm_get, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME)])),
        if(not(send(l_stringValidationUtil, jm_isEmpty, [l_aStoreName])), [
            set(fld(this, f_storeName), l_aStoreName)], []),
        local(l_aObjectFileName, send(l_hashMap, jm_get, [fld(l_transformInfoData, f_OBJECTFILENAME)])),
        if(not(send(l_stringValidationUtil, jm_isEmpty, [l_aObjectFileName])), [
            set(fld(this, f_objectFileName), l_aObjectFileName)], []),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [scall('JcURLGLOBALS', jm_getMainPath, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcFREEBLISKET_PATH_GLOBALS', jm_getInstance, []), f_XSLPATH)])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_storeName)])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR)])),
        local(l_fileAbPath, new('JcAbPath', [send(l_stringBuffer, jm_toString, []), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
        local(l_aObject, send(l_hashMap, jm_get, [fld(l_transformInfoData, f_OBJECT)])),
        if(not(send(l_stringValidationUtil, jm_isEmpty, [l_aObject])), [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("TransformInfo override view Object for: "), str(send(this, jm_getName, []))), this, "override(HashMap hashMap)"]))], []),
            local(l_fileDataString, send(new('JcCryptFileReader', [fld(scall('JcTransformInfoObjectData', jm_getInstance, []), f_UNCRYPTED_EXTENSION), fld(scall('JcTransformInfoObjectData', jm_getInstance, []), f_ENCRYPTED_EXTENSION)]), jm_get, [new('JcAbPath', [send(l_fileAbPath, jm_toString, []), l_aObject])])),
            if(ne(l_fileDataString, null), [
                set(fld(this, f_anyType), l_fileDataString)], [])], []),
        if(not(send(l_stringValidationUtil, jm_isEmpty, [send(l_hashMap, jm_get, [fld(l_transformInfoData, f_OBJECTCONFIG)])])), [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("TransformInfo override ObjectConfig for: "), str(send(this, jm_getName, []))), this, "override(HashMap hashMap)"]))], []),
            do(send(this, jm_setObjectConfig, [send(l_hashMap, jm_get, [fld(l_transformInfoData, f_OBJECTCONFIG)])]))], []),
        local(l_objectConfigFileName, send(l_hashMap, jm_get, [fld(l_transformInfoData, f_OBJECTCONFIGFILENAME)])),
        if(not(send(l_stringValidationUtil, jm_isEmpty, [l_objectConfigFileName])), [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("TransformInfo override ObjectConfig File for: "), str(send(this, jm_getName, []))), this, "override(HashMap hashMap)"]))], []),
            do(send(this, jm_setObjectConfigFile, [l_objectConfigFileName]))], []),
        local(l_type, send(l_hashMap, jm_get, [fld(scall('JcOutputTypeData', jm_getInstance, []), f_NAME)])),
        if(not(send(l_stringValidationUtil, jm_isEmpty, [l_type])), [
            if(eq(send(this, jm_getObjectConfigInterface, []), null), [
                do(send(this, jm_setObjectConfigInterface, [new('JcTransformInfoObjectConfig', [this])]))], []),
            do(send(send(this, jm_getObjectConfigInterface, []), jm_setOutputTypeName, [l_type]))], []),
        local(l_aTemplateFileName, send(l_hashMap, jm_get, [fld(l_transformInfoData, f_TEMPLATEFILENAME)])),
        if(not(send(l_stringValidationUtil, jm_isEmpty, [l_aTemplateFileName])), [
            set(fld(this, f_templateFileName), l_aTemplateFileName)], []),
        local(l_aTemplate, send(l_hashMap, jm_get, [fld(l_transformInfoData, f_TEMPLATE)])),
        if(not(send(l_stringValidationUtil, jm_isEmpty, [l_aTemplate])), [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("TransformInfo override Template for: "), str(send(this, jm_getName, []))), this, "override(HashMap hashMap)"]))], []),
            local(l_fileDataString, send(new('JcCryptFileReader', [fld(scall('JcTransformInfoTemplateData', jm_getInstance, []), f_UNCRYPTED_EXTENSION), fld(scall('JcTransformInfoTemplateData', jm_getInstance, []), f_ENCRYPTED_EXTENSION)]), jm_get, [new('JcAbPath', [send(l_fileAbPath, jm_toString, []), l_aTemplate])])),
            if(not(send(l_stringValidationUtil, jm_isEmpty, [l_fileDataString])), [
                set(fld(this, f_template), l_fileDataString)], [])], []),
        local(l_aDataFileName, send(l_hashMap, jm_get, [fld(l_transformInfoData, f_DATAFILENAME)])),
        if(not(send(l_stringValidationUtil, jm_isEmpty, [l_aDataFileName])), [
            set(fld(this, f_dataFileName), l_aDataFileName)], []),
        local(l_aData, send(l_hashMap, jm_get, [fld(l_transformInfoData, f_DATA)])),
        if(not(send(l_stringValidationUtil, jm_isEmpty, [l_aData])), [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("TransformInfo override Data for: "), str(send(this, jm_getName, []))), this, "override(HashMap hashMap)"]))], []),
            local(l_fileDataString, send(new('JcCryptFileReader', [fld(scall('JcTransformInfoDataData', jm_getInstance, []), f_UNCRYPTED_EXTENSION), fld(scall('JcTransformInfoDataData', jm_getInstance, []), f_ENCRYPTED_EXTENSION)]), jm_get, [new('JcAbPath', [send(l_fileAbPath, jm_toString, []), l_aData])])),
            if(not(send(l_stringValidationUtil, jm_isEmpty, [l_fileDataString])), [
                set(fld(this, f_data), l_fileDataString)], [])], []),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            set(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, ["Name: "])),
            do(send(l_stringBuffer, jm_append, [l_aName])),
            do(send(l_stringBuffer, jm_append, [jesc("\\nTemp Object File: ")])),
            do(send(l_stringBuffer, jm_append, [l_aObject])),
            do(send(l_stringBuffer, jm_append, [jesc("\\nTemp Object Config File: ")])),
            do(send(l_stringBuffer, jm_append, [send(send(this, jm_getObjectConfigFilePath, []), jm_toString, [])])),
            do(send(l_stringBuffer, jm_append, [jesc("\\nTemp Template File: ")])),
            do(send(l_stringBuffer, jm_append, [l_aTemplate])),
            do(send(l_stringBuffer, jm_append, [jesc("\\nTemp Data File: ")])),
            do(send(l_stringBuffer, jm_append, [l_aData])),
            do(send(l_stringBuffer, jm_append, [jesc("\\nStore Name: ")])),
            do(send(l_stringBuffer, jm_append, [l_aStoreName])),
            do(send(l_stringBuffer, jm_append, [jesc("\\nObjectFile: ")])),
            do(send(l_stringBuffer, jm_append, [send(this, jm_getObjectFile, [])])),
            do(send(l_stringBuffer, jm_append, ["->TransformInfo"])),
            do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "TransformInfoInterface(HashMap)"]))], []),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORY)]), [
            do(send(fld(this, f_logUtil), jm_putF, [send(this, jm_log, []), this, "override"]))], [])]).

    
jmethod('JcTransformInfo', i, jm_log, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["Name: "])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_name)])),
        do(send(l_stringBuffer, jm_append, [jesc("\\nObject File: ")])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_objectFileName)])),
        do(send(l_stringBuffer, jm_append, [jesc("\\nObject Config File Path: ")])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getObjectConfigFile, [])])),
        do(send(l_stringBuffer, jm_append, [jesc("\\nTemplate File: ")])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_templateFileName)])),
        do(send(l_stringBuffer, jm_append, [jesc("\\nData File: ")])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_dataFileName)])),
        do(send(l_stringBuffer, jm_append, [jesc("\\nStore Name: ")])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_storeName)])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_NEW_LINE)])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getObjectFile, [])])),
        do(send(l_stringBuffer, jm_append, ["->TransformInfo"])),
        do(send(l_stringBuffer, jm_append, ["TransformInfoInterface(HashMap)"])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcTransformInfo', i, jm_setName, [l_value],
    [nop,
        set(fld(this, f_name), l_value)]).

    
jmethod('JcTransformInfo', i, jm_setStoreName, [l_value],
    [nop,
        set(fld(this, f_storeName), l_value)]).

    
jmethod('JcTransformInfo', i, jm_getStoreName, [],
    [nop,
        ret(fld(this, f_storeName))]).

    
jmethod('JcTransformInfo', i, jm_setObject, [l_anyType],
    [nop,
        set(fld(this, f_anyType), l_anyType)]).

    
jmethod('JcTransformInfo', i, jm_setObjectFile, [l_value],
    [nop,
        set(fld(this, f_objectFileName), l_value)]).

    
jmethod('JcTransformInfo', i, jm_setTemplate, [l_value],
    [nop,
        set(fld(this, f_template), l_value)]).

    
jmethod('JcTransformInfo', i, jm_setTemplateFile, [l_value],
    [nop,
        set(fld(this, f_templateFileName), l_value)]).

    
jmethod('JcTransformInfo', i, jm_setObjectConfigFileName, [l_value],
    [nop,
        set(fld(this, f_objectConfigFileName), l_value)]).

    
jmethod('JcTransformInfo', i, jm_setObjectConfigFile, [l_value],
    [nop,
        set(fld(this, f_objectConfigFileName), l_value),
        do(send(this, jm_setObjectConfigInterface, [send(scall('JcTransformInfoObjectConfigAndManipulatorFactory', jm_getInstance, []), jm_getInstance, [fld(this, f_abeClientInformation), this, send(this, jm_getObjectConfigFilePath, [])])]))]).

    
jmethod('JcTransformInfo', i, jm_setObjectConfig, [l_value],
    [nop,
        local(l_document, scall('JcDomDocumentHelper', jm_create, [l_value])),
        do(send(this, jm_setObjectConfigInterface, [send(scall('JcTransformInfoObjectConfigAndManipulatorFactory', jm_getInstance, []), jm_getInstance, [fld(this, f_abeClientInformation), this, l_document])]))]).

    
jmethod('JcTransformInfo', i, jm_setDataFile, [l_value],
    [nop,
        set(fld(this, f_dataFileName), l_value)]).

    
jmethod('JcTransformInfo', i, jm_setData, [l_value],
    [nop,
        set(fld(this, f_data), l_value)]).

    
jmethod('JcTransformInfo', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcTransformInfo', i, jm_getObject, [],
    [nop,
        ret(fld(this, f_anyType))]).

    
jmethod('JcTransformInfo', i, jm_getObjectFile, [],
    [nop,
        ret(fld(this, f_objectFileName))]).

    
jmethod('JcTransformInfo', i, jm_getTemplate, [],
    [nop,
        ret(fld(this, f_template))]).

    
jmethod('JcTransformInfo', i, jm_getTemplateFile, [],
    [nop,
        ret(fld(this, f_templateFileName))]).

    
jmethod('JcTransformInfo', i, jm_getTemplateFilePath, [],
    [nop,
        ret(new('JcAbFilePath', [send(this, jm_getTemplateFile, [])]))]).

    
jmethod('JcTransformInfo', i, jm_getObjectConfigFilePath, [],
    [nop,
        ret(new('JcAbFilePath', [send(this, jm_getObjectConfigFile, [])]))]).

    
jmethod('JcTransformInfo', i, jm_getDataFilePath, [],
    [nop,
        ret(new('JcAbFilePath', [send(this, jm_getDataFile, [])]))]).

    
jmethod('JcTransformInfo', i, jm_getObjectConfigFile, [],
    [nop,
        ret(fld(this, f_objectConfigFileName))]).

    
jmethod('JcTransformInfo', i, jm_getData, [],
    [nop,
        local(l_stringValidationUtil, scall('JcStringValidationUtil', jm_getInstance, [])),
        local(l_dataFileString, send(this, jm_getDataFile, [])),
        if(not(send(l_stringValidationUtil, jm_isEmpty, [l_dataFileString])), [
            try([
                local(l_fileData, send(new('JcCryptFileReader', [fld(scall('JcTransformInfoDataData', jm_getInstance, []), f_UNCRYPTED_EXTENSION), fld(scall('JcTransformInfoDataData', jm_getInstance, []), f_ENCRYPTED_EXTENSION)]), jm_get, [send(this, jm_getDataFilePath, [])])),
                if(not(send(l_stringValidationUtil, jm_isEmpty, [fld(this, f_data)])), [
                    if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                        do(send(fld(this, f_logUtil), jm_putF, [cat(str("Data File overriding existing data: "), str(send(this, jm_getDataFilePath, []))), this, "getData()"]))], [])], []),
                set(fld(this, f_data), l_fileData)], [c(['JcException'], l_e, [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                    do(send(fld(this, f_logUtil), jm_put, [cat(str("Could Not Load Data from: "), str(send(this, jm_getDataFile, []))), this, "getData()", l_e]))], [])])], none)], []),
        try([
            if(not(send(l_stringValidationUtil, jm_isEmpty, [fld(this, f_data)])), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                    do(send(fld(this, f_logUtil), jm_putF, [cat(str("Data: "), str(scall('JcXmlDocumentHelper', jm_toString, [scall('JcDomDocumentHelper', jm_create, [fld(this, f_data)])]))), this, "getData()"]))], [])], [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                    local(l_stringBuffer, new('JcStringMaker', [])),
                    do(send(l_stringBuffer, jm_append, ["Name: "])),
                    do(send(l_stringBuffer, jm_append, [fld(this, f_name)])),
                    do(send(l_stringBuffer, jm_append, [jesc("\\nEmpty Data For: ")])),
                    do(send(l_stringBuffer, jm_append, [l_dataFileString])),
                    do(send(l_stringBuffer, jm_append, [jesc("\\nPath: ")])),
                    do(send(l_stringBuffer, jm_append, [send(send(this, jm_getDataFilePath, []), jm_toFileSystemString, [])])),
                    if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "getData()"]))], [])], [])])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [cat(str("Could Not Preview Data: "), str(fld(this, f_data))), this, "getData()", l_e]))], [])])], none),
        ret(fld(this, f_data))]).

    
jmethod('JcTransformInfo', i, jm_getDataDocument, [],
    [nop,
        local(l_localData, send(this, jm_getData, [])),
        local(l_stringValidationUtil, scall('JcStringValidationUtil', jm_getInstance, [])),
        if(send(l_stringValidationUtil, jm_isEmpty, [l_localData]), [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil), jm_putF, ["No Data So Creating New Document", this, "getDataDocument()"]))], []),
            ret(scall('JcDomDocumentHelper', jm_create, []))], [
            local(l_document, scall('JcDomDocumentHelper', jm_create, [l_localData])),
            ret(l_document)])]).

    
jmethod('JcTransformInfo', i, jm_getDataFile, [],
    [nop,
        ret(fld(this, f_dataFileName))]).

    
jmethod('JcTransformInfo', i, jm_toHashMap, [],
    [nop,
        local(l_transformInfoData, scall('JcTransformInfoData', jm_getInstance, [])),
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_hashMap, jm_put, [fld(l_transformInfoData, f_NAME), fld(this, f_name)])),
        do(send(l_hashMap, jm_put, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME), fld(this, f_storeName)])),
        do(send(l_hashMap, jm_put, [fld(l_transformInfoData, f_OBJECTFILENAME), fld(this, f_objectFileName)])),
        do(send(l_hashMap, jm_put, [fld(l_transformInfoData, f_OBJECT), fld(this, f_anyType)])),
        do(send(l_hashMap, jm_put, [fld(l_transformInfoData, f_OBJECTCONFIGFILENAME), send(this, jm_getObjectConfigFile, [])])),
        do(send(l_hashMap, jm_put, [fld(l_transformInfoData, f_OBJECTCONFIG), scall('JcEncoder', jm_encode, [send(send(send(this, jm_getObjectConfigInterface, []), jm_toString, []), jm_getBytes, [])])])),
        do(send(l_hashMap, jm_put, [fld(l_transformInfoData, f_TEMPLATEFILENAME), fld(this, f_templateFileName)])),
        do(send(l_hashMap, jm_put, [fld(l_transformInfoData, f_TEMPLATE), fld(this, f_template)])),
        do(send(l_hashMap, jm_put, [fld(l_transformInfoData, f_DATAFILENAME), fld(this, f_dataFileName)])),
        do(send(l_hashMap, jm_put, [fld(l_transformInfoData, f_DATA), scall('JcEncoder', jm_encode, [send(fld(this, f_data), jm_getBytes, [])])])),
        local(l_calendar, scall('JcCalendar', jm_getInstance, [])),
        local(l_time, rt(newString, [send(send(l_calendar, jm_getTimeInMillis, []), jm_toString, [])])),
        do(send(l_hashMap, jm_put, [fld(scall('JcEntryData', jm_getInstance, []), f_LASTMODIFIED), l_time])),
        ret(l_hashMap)]).

    
jmethod('JcTransformInfo', i, jm_toVector, [],
    [nop,
        local(l_vector, new('JcBasicArrayListD', [])),
        do(send(l_vector, jm_add, [fld(this, f_name)])),
        do(send(l_vector, jm_add, [fld(this, f_storeName)])),
        do(send(l_vector, jm_add, [fld(this, f_objectFileName)])),
        do(send(l_vector, jm_add, [fld(this, f_anyType)])),
        do(send(l_vector, jm_add, [send(this, jm_getObjectConfigFile, [])])),
        do(send(l_vector, jm_add, [scall('JcEncoder', jm_encode, [send(send(send(this, jm_getObjectConfigInterface, []), jm_toString, []), jm_getBytes, [])])])),
        do(send(l_vector, jm_add, [fld(this, f_templateFileName)])),
        do(send(l_vector, jm_add, [fld(this, f_template)])),
        do(send(l_vector, jm_add, [fld(this, f_dataFileName)])),
        do(send(l_vector, jm_add, [scall('JcEncoder', jm_encode, [send(fld(this, f_data), jm_getBytes, [])])])),
        local(l_calendar, scall('JcCalendar', jm_getInstance, [])),
        local(l_time, rt(newString, [send(send(l_calendar, jm_getTimeInMillis, []), jm_toString, [])])),
        do(send(l_vector, jm_add, [l_time])),
        do(send(l_vector, jm_add, [l_time])),
        ret(l_vector)]).

    
jmethod('JcTransformInfo', i, jm_getKey, [],
    [nop,
        ret(send(this, jm_getName, []))]).

    
jmethod('JcTransformInfo', i, jm_setChild, [],
    [nop,
        set(fld(this, f_isChild), true)]).

    
jmethod('JcTransformInfo', i, jm_isChild, [],
    [nop,
        ret(fld(this, f_isChild))]).

    
jmethod('JcTransformInfo', i, jm_getObjectConfigInterface, [],
    [nop,
        ret(fld(this, f_objectConfigInterface))]).

    
jmethod('JcTransformInfo', i, jm_setObjectConfigInterface, [l_objectConfigInterface],
    [nop,
        set(fld(this, f_objectConfigInterface), l_objectConfigInterface)]).

