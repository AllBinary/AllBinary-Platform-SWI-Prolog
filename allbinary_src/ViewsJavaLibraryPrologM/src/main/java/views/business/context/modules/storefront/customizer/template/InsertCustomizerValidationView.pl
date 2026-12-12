% Generated Code Do Not Modify

jclass('JcInsertCustomizerValidationView', 'JcHttpStoreComponentView', ['JcValidationComponentInterface'], [f_logUtil_InsertCustomizerValidationView = null, f_viewName = null], [], 'views.business.context.modules.storefront.customizer.template', class).

jmethod('JcInsertCustomizerValidationView', s, jclinit, [],
    [nop,
        do(scall('JcHttpStoreComponentView', jclinit, []))]).

    
jmethod('JcInsertCustomizerValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcInsertCustomizerValidationView', jinit_JcInsertCustomizerValidationView, [l_transformInfoInterface], false))]).

jmethod('JcInsertCustomizerValidationView', i, jinit_JcInsertCustomizerValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcHttpStoreComponentView', jinit_JcHttpStoreComponentView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_InsertCustomizerValidationView), scall('JcLogUtil', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil_InsertCustomizerValidationView), jm_putF, [cat(str("View Name: "), str(send(l_transformInfoInterface, jm_getName, []))), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], []),
        local(l_requestHashMap, send(new('JcRequestParams', [send(this, jm_getPageContext, [])]), jm_toHashMap, [])),
        set(fld(this, f_viewName), send(l_requestHashMap, jm_get, [fld(scall('JcTransformInfoData', jm_getInstance, []), f_NAME)]))]).

    
jmethod('JcInsertCustomizerValidationView', i, jm_isValid, [],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil_InsertCustomizerValidationView), jm_putF, ["Started Validation", this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
            local(l_isValid, true),
            if(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [fld(this, f_viewName)]), [
                set(l_isValid, false)], [
                local(l_objectConfig, new('JcNoTemplateTransformInfoObjectConfig', [send(this, jm_getTransformInfoInterface, []), send(send(send(this, jm_getTransformInfoInterface, []), jm_getObjectConfigInterface, []), jm_toXmlDoc, [])])),
                local(l_componentVector, send(l_objectConfig, jm_getGroupTransforms, [])),
                local(l_size, send(l_componentVector, jm_size, [])),
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    local(l_stringBuffer, new('JcStringMaker', [])),
                    do(send(l_stringBuffer, jm_append, ["Pointing "])),
                    do(send(l_stringBuffer, jm_appendint, [send(l_componentVector, jm_size, [])])),
                    do(send(l_stringBuffer, jm_append, [" Components"])),
                    do(send(fld(this, f_logUtil_InsertCustomizerValidationView), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
                for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                    local(l_transformInfo, send(l_componentVector, jm_get, [l_index])),
                    local(l_transformInfoName, send(l_transformInfo, jm_getName, [])),
                    if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                        do(send(fld(this, f_logUtil_InsertCustomizerValidationView), jm_putF, [cat(str("Setting Template Component with ViewName: "), str(l_transformInfoName)), this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
                    local(l_componentInterface, send(scall('JcTransformFactory', jm_getInstance, []), jm_getInstance, [fld(this, f_abeClientInformation), l_transformInfoName, send(this, jm_getTransformInfoInterface, [])])),
                    local(l_templateViewObjectConfig, new('JcInsertTemplateCustomizerTransformInfoObjectConfig', [send(l_componentInterface, jm_getTransformInfoInterface, []), send(send(send(l_componentInterface, jm_getTransformInfoInterface, []), jm_getObjectConfigInterface, []), jm_toXmlDoc, [])])),
                    local(l_storeName, send(send(this, jm_getTransformInfoInterface, []), jm_getStoreName, [])),
                    local(l_endIndex, bin(i, add, send(fld(this, f_viewName), jm_indexOf, [l_storeName]), send(l_storeName, jm_length, []))),
                    local(l_storePrepend, send(fld(this, f_viewName), jm_substring, [0, l_endIndex])),
                    local(l_viewNamePostfix, send(fld(this, f_viewName), jm_substring, [l_endIndex, send(fld(this, f_viewName), jm_length, [])])),
                    local(l_newViewNameStringBuffer, new('JcStringMaker', [])),
                    do(send(l_newViewNameStringBuffer, jm_append, [l_storePrepend])),
                    local(l_commonSeps, scall('JcCommonSeps', jm_getInstance, [])),
                    local(l_transformInfosData, scall('JcTransformInfosData', jm_getInstance, [])),
                    if(cmp(ge, send(l_transformInfoName, jm_indexOf, [fld(l_transformInfosData, f_SMALL_PREVIEW)]), 0), [
                        do(send(l_newViewNameStringBuffer, jm_append, [fld(l_commonSeps, f_SPACE)])),
                        do(send(l_newViewNameStringBuffer, jm_append, [fld(l_transformInfosData, f_SMALL_PREVIEW)]))], [
                        if(cmp(ge, send(l_transformInfoName, jm_indexOf, [fld(l_transformInfosData, f_PREVIEW)]), 0), [
                        do(send(l_newViewNameStringBuffer, jm_append, [fld(l_commonSeps, f_SPACE)])),
                        do(send(l_newViewNameStringBuffer, jm_append, [fld(l_transformInfosData, f_PREVIEW)]))], [])]),
                    do(send(l_newViewNameStringBuffer, jm_append, [fld(l_commonSeps, f_SPACE)])),
                    do(send(l_newViewNameStringBuffer, jm_append, [l_viewNamePostfix])),
                    if(cmp(ge, send(l_transformInfoName, jm_indexOf, [sf('JcGeneratorTransformInfoData', 'NAME')]), 0), [
                        do(send(l_newViewNameStringBuffer, jm_append, [fld(l_commonSeps, f_SPACE)])),
                        do(send(l_newViewNameStringBuffer, jm_append, [sf('JcGeneratorTransformInfoData', 'NAME')]))], []),
                    local(l_newViewName, send(l_newViewNameStringBuffer, jm_toString, [])),
                    if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                        local(l_stringBuffer, new('JcStringMaker', [])),
                        do(send(l_stringBuffer, jm_append, ["Template Component: "])),
                        do(send(l_stringBuffer, jm_append, [l_transformInfoName])),
                        do(send(l_stringBuffer, jm_append, [jesc("\\n Now Pointing To View Name: ")])),
                        do(send(l_stringBuffer, jm_append, [l_newViewName])),
                        do(send(fld(this, f_logUtil_InsertCustomizerValidationView), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
                    do(send(l_templateViewObjectConfig, jm_set, [l_newViewName])),
                    if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                        local(l_stringBuffer, new('JcStringMaker', [])),
                        do(send(l_stringBuffer, jm_append, ["Template Component: "])),
                        do(send(l_stringBuffer, jm_append, [l_transformInfoName])),
                        do(send(l_stringBuffer, jm_append, [jesc("\\n with ObjectConfig: ")])),
                        do(send(l_stringBuffer, jm_append, [send(l_templateViewObjectConfig, jm_toString, [])])),
                        do(send(fld(this, f_logUtil_InsertCustomizerValidationView), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
                    do(send(send(l_componentInterface, jm_getTransformInfoInterface, []), jm_setObjectConfigInterface, [l_templateViewObjectConfig])),
                    local(l_updatedTransformInfoHashMap, send(send(l_componentInterface, jm_getTransformInfoInterface, []), jm_toHashMap, [])),
                    do(send(scall('JcTransformInfoEntityBuilder', jm_getInstance, []), jm_update, [l_updatedTransformInfoHashMap]))])]),
            ret(l_isValid)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_InsertCustomizerValidationView), jm_put, ["Failed to validate", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcInsertCustomizerValidationView', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, ["Error: Template Name Is Empty."])),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_InsertCustomizerValidationView), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Getting Validation Info")])], none)]).

    
jmethod('JcInsertCustomizerValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcInsertCustomizerValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcInsertCustomizerValidationView', i, jm_view, [],
    [nop,
        ret(send(scall('JcValidationOnlyTempUtil', jm_getInstance, []), jm_view, [this]))]).

    
jmethod('JcInsertCustomizerValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcHttpStoreComponentView', jm_getTransformInfoInterface, []))]).

