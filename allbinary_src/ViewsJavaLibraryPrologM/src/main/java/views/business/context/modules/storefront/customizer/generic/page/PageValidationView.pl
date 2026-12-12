% Generated Code Do Not Modify

jclass('JcPageValidationView', 'JcPageView', ['JcValidationComponentInterface'], [f_logUtil_PageValidationView = null], [], 'views.business.context.modules.storefront.customizer.generic.page', class).

jmethod('JcPageValidationView', s, jclinit, [],
    [nop,
        do(scall('JcPageView', jclinit, []))]).

    
jmethod('JcPageValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcPageValidationView', jinit_JcPageValidationView, [l_transformInfoInterface], false))]).

jmethod('JcPageValidationView', i, jinit_JcPageValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcPageView', jinit_JcPageView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_PageValidationView), scall('JcLogUtil', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil_PageValidationView), jm_putF, [cat(str("View Name: "), str(send(l_transformInfoInterface, jm_getName, []))), this, "PageViewValidation()"]))], [])]).

    
jmethod('JcPageValidationView', i, jm_isValid, [],
    [nop,
        try([
            local(l_isValid, true),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil_PageValidationView), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
            local(l_transformInfoEntityInterface, scall('JcTransformInfoEntityBuilder', jm_getInstance, [])),
            local(l_pageObjectConfigInterface, send(send(this, jm_getTransformInfoInterface, []), jm_getObjectConfigInterface, [])),
            local(l_allViewsToBeModifiedVector, send(l_pageObjectConfigInterface, jm_getGroupTransforms, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil_PageValidationView), jm_putF, [cat(str("Views To Be Modified: "), str(send(l_allViewsToBeModifiedVector, jm_size, []))), this, "get(transformInfoInterface)"]))], []),
            local(l_size, send(l_allViewsToBeModifiedVector, jm_size, [])),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_transformInfoInterface, send(l_allViewsToBeModifiedVector, jm_get, [l_index])),
                local(l_viewNameOfViewToBeModified, send(l_transformInfoInterface, jm_getName, [])),
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    local(l_stringBuffer, new('JcStringMaker', [])),
                    do(send(l_stringBuffer, jm_append, [send(send(this, jm_getTransformInfoInterface, []), jm_getName, [])])),
                    do(send(l_stringBuffer, jm_append, [" is modifying view: "])),
                    do(send(l_stringBuffer, jm_append, [l_viewNameOfViewToBeModified])),
                    do(send(fld(this, f_logUtil_PageValidationView), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "insert()"]))], []),
                local(l_httpTransformInfoInterface, send(this, jm_getTransformInfoInterface, [])),
                local(l_specifiedTransformInfoInterface, send(l_transformInfoEntityInterface, jm_get, [l_viewNameOfViewToBeModified, send(l_httpTransformInfoInterface, jm_getPropertiesHashMap, []), send(l_httpTransformInfoInterface, jm_getPageContext, [])])),
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    local(l_stringBuffer, new('JcStringMaker', [])),
                    do(send(l_stringBuffer, jm_append, [send(send(this, jm_getTransformInfoInterface, []), jm_getName, [])])),
                    do(send(l_stringBuffer, jm_append, [" is adding data to view: "])),
                    do(send(l_stringBuffer, jm_append, [l_viewNameOfViewToBeModified])),
                    do(send(fld(this, f_logUtil_PageValidationView), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "insert()"]))], []),
                local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
                local(l_title, send(send(l_specifiedTransformInfoInterface, jm_getName, []), jm_substring, [send(send(send(this, jm_getTransformInfoInterface, []), jm_getStoreName, []), jm_length, [])])),
                if(eq(send(l_title, jm_compareTo, ["index"]), 0), [
                    do(send(l_hashMap, jm_put, [fld(scall('JcTitleData', jm_getInstance, []), f_TEXT), cat(str(send(send(this, jm_getTransformInfoInterface, []), jm_getStoreName, [])), str(" - Home Page"))]))], [
                    do(send(l_hashMap, jm_put, [fld(scall('JcTitleData', jm_getInstance, []), f_TEXT), cat(str(cat(str(send(send(this, jm_getTransformInfoInterface, []), jm_getStoreName, [])), str(" -"))), str(l_title))]))]),
                local(l_pageValidation, new('JcPageValidation', [l_hashMap])),
                if(eq(send(l_pageValidation, jm_isValid, []), false), [
                    set(l_isValid, false)], []),
                if(eq(l_isValid, true), [
                    local(l_document, scall('JcDomDocumentHelper', jm_create, [])),
                    do(send(l_document, jm_appendChild, [send(l_pageValidation, jm_toXmlNode, [l_document])])),
                    local(l_documentString, scall('JcXmlDocumentHelper', jm_toString, [l_document])),
                    if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                        local(l_stringBuffer, new('JcStringMaker', [])),
                        do(send(l_stringBuffer, jm_append, [l_viewNameOfViewToBeModified])),
                        do(send(l_stringBuffer, jm_append, [" is changing data in "])),
                        do(send(l_stringBuffer, jm_append, [send(send(l_specifiedTransformInfoInterface, jm_getDataFilePath, []), jm_toString, [])])),
                        do(send(l_stringBuffer, jm_append, [jesc(" to the following data:\\n")])),
                        do(send(l_stringBuffer, jm_append, [l_documentString])),
                        do(send(fld(this, f_logUtil_PageValidationView), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
                    do(send(scall('JcCustomizerUtil', jm_getInstance, []), jm_write, [l_specifiedTransformInfoInterface, l_documentString]))], [])]),
            ret(l_isValid)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_PageValidationView), jm_put, ["Failed to validate", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcPageValidationView', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            local(l_transformInfoEntityInterface, scall('JcTransformInfoEntityBuilder', jm_getInstance, [])),
            local(l_objectConfig, send(send(this, jm_getTransformInfoInterface, []), jm_getObjectConfigInterface, [])),
            local(l_httpTransformInfoInterface, send(this, jm_getTransformInfoInterface, [])),
            local(l_allViewsToBeModifiedVector, send(l_objectConfig, jm_getGroupTransforms, [])),
            local(l_size, send(l_allViewsToBeModifiedVector, jm_size, [])),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_transformInfoInterface, send(l_allViewsToBeModifiedVector, jm_get, [l_index])),
                local(l_viewNameOfViewToBeModified, send(l_transformInfoInterface, jm_getName, [])),
                local(l_specifiedTransformInfoInterface, send(l_transformInfoEntityInterface, jm_get, [l_viewNameOfViewToBeModified, send(l_httpTransformInfoInterface, jm_getPropertiesHashMap, []), send(l_httpTransformInfoInterface, jm_getPageContext, [])])),
                local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
                local(l_title, send(send(l_specifiedTransformInfoInterface, jm_getName, []), jm_substring, [send(send(send(this, jm_getTransformInfoInterface, []), jm_getStoreName, []), jm_length, [])])),
                if(eq(send(l_title, jm_compareTo, ["index"]), 0), [
                    do(send(l_hashMap, jm_put, [fld(scall('JcTitleData', jm_getInstance, []), f_TEXT), cat(str(send(send(this, jm_getTransformInfoInterface, []), jm_getStoreName, [])), str(" - Home Page"))]))], [
                    do(send(l_hashMap, jm_put, [fld(scall('JcTitleData', jm_getInstance, []), f_TEXT), cat(str(cat(str(send(send(this, jm_getTransformInfoInterface, []), jm_getStoreName, [])), str(" -"))), str(l_title))]))]),
                local(l_pageValidation, new('JcPageValidation', [l_hashMap])),
                if(eq(send(l_pageValidation, jm_isValid, []), false), [
                    do(send(l_stringBuffer, jm_append, [cat(str("TransformInfo Name for PageValidation:"), str(send(l_specifiedTransformInfoInterface, jm_getName, [])))])),
                    do(send(l_stringBuffer, jm_append, [cat(str("PageValidation:"), str(l_hashMap))])),
                    do(send(l_stringBuffer, jm_append, [cat(str("PageValidation Info:"), str(send(l_pageValidation, jm_validationInfo, [])))]))], [])]),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_PageValidationView), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("An auto generated page name was invalid.")])], none)]).

    
jmethod('JcPageValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcPageValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcPageValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcPageView', jm_getTransformInfoInterface, []))]).

