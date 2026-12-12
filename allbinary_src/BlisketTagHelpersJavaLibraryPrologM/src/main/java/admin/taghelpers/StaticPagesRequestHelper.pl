% Generated Code Do Not Modify

jclass('JcStaticPagesRequestHelper', 'JcAbContext', ['JcTagHelperInterface'], [f_logUtil_StaticPagesRequestHelper = null, f_abeClientInformation = null, f_request = null, f_storeName = null, f_searchParams = null, f_xslFile = null], [], 'admin.taghelpers', class).

jmethod('JcStaticPagesRequestHelper', s, jclinit, [],
    [nop,
        do(scall('JcAbContext', jclinit, []))]).

    
jmethod('JcStaticPagesRequestHelper', s, jnew, [l_propertiesHashMap, l_pageContext],
    [ret(alloc('JcStaticPagesRequestHelper', jinit_JcStaticPagesRequestHelper, [l_propertiesHashMap, l_pageContext], false))]).

jmethod('JcStaticPagesRequestHelper', i, jinit_JcStaticPagesRequestHelper, [l_propertiesHashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcAbContext', jinit_JcAbContext, [l_propertiesHashMap, l_pageContext])),
        set(fld(this, f_logUtil_StaticPagesRequestHelper), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_abeClientInformation), scall('JcServiceClientInformationInterfaceFactory', jm_getInstance, [])),
        set(fld(this, f_request), send(l_pageContext, jm_getRequest, [])),
        set(fld(this, f_xslFile), send(l_propertiesHashMap, jm_get, [fld(scall('JcTransformInfoData', jm_getInstance, []), f_TEMPLATEFILENAME)])),
        do(send(this, jm_getFormData, []))]).

    
jmethod('JcStaticPagesRequestHelper', i, jm_getFormData, [],
    [nop,
        set(fld(this, f_storeName), send(fld(this, f_request), jm_getParameter, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME)])),
        set(fld(this, f_searchParams), new('JcSearchParams', [fld(this, f_request)]))]).

    
jmethod('JcStaticPagesRequestHelper', i, jm_email, [],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGING)]), [
                do(send(fld(this, f_logUtil_StaticPagesRequestHelper), jm_putF, ["Generated Static Pages Notification Email", this, "email"]))], []),
            local(l_storeFrontInterface, scall('JcStoreFrontFactory', jm_getInstance, [fld(this, f_storeName)])),
            local(l_adminEmailSubject, "Generated Static Pages Email Notification"),
            local(l_adminEmailTextBody, cat(str("Generated static pages for store: "), str(fld(this, f_storeName)))),
            local(l_adminBasicEmailInfo, new('JcAdminEmailInfo', [l_adminEmailSubject, l_adminEmailTextBody])),
            local(l_storeAdminBasicEmailInfo, new('JcStoreEmailInfo', [l_storeFrontInterface, l_adminEmailSubject, l_adminEmailTextBody])),
            local(l_storeAdminEmailInfo, new('JcEmailInfo', [l_storeAdminBasicEmailInfo])),
            local(l_adminEmailInfo, new('JcEmailInfo', [l_adminBasicEmailInfo])),
            local(l_adminUserEmailEventHandler, send(scall('JcAdminUserEmailEventHandlerSingletons', jm_getInstance, []), jm_getInstance, [fld(this, f_abeClientInformation), sf('JcUserEmailEventNameData', 'STOREGENERATINGSTATICPAGES')])),
            local(l_storeAdminUserEmailEventHandler, send(scall('JcStoreAdminUserEmailEventHandlerSingletons', jm_getInstance, []), jm_getInstance, [sf('JcUserEmailEventNameData', 'STOREGENERATINGSTATICPAGES'), fld(this, f_abeClientInformation), l_storeFrontInterface])),
            do(send(l_storeAdminUserEmailEventHandler, jm_receiveEmailInfo, [sf('JcUserEmailEventNameData', 'STOREGENERATINGSTATICPAGES'), l_storeAdminEmailInfo])),
            do(send(l_adminUserEmailEventHandler, jm_receiveEmailInfo, [sf('JcUserEmailEventNameData', 'STOREGENERATINGSTATICPAGES'), l_adminEmailInfo]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil_StaticPagesRequestHelper), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "email", l_e]))], [])])], none)]).

    
jmethod('JcStaticPagesRequestHelper', i, jm_generateStaticPages, [],
    [nop,
        try([
            local(l_contentType, send(scall('JcAcceptableResponseGenerator', jm_getInstance, []), jm_get, [fld(this, f_request)])),
            local(l_searchRequest, new('JcSearchRequest', [null, fld(this, f_searchParams), fld(this, f_xslFile), l_contentType, send(this, jm_getPropertiesHashMap, []), send(this, jm_getPageContext, [])])),
            local(l_success, send(scall('JcProductListingFactory', jm_getInstance, [l_searchRequest]), jm_generateAll, [fld(this, f_storeName)])),
            do(send(this, jm_email, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil_StaticPagesRequestHelper), jm_putF, [l_success, this, "generateStaticPages()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to generate staticpages table"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil_StaticPagesRequestHelper), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "generateStaticPages()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcStaticPagesRequestHelper', i, jm_makePublic, [],
    [nop,
        try([
            local(l_storeFrontInterface, scall('JcStoreFrontFactory', jm_getInstance, [fld(this, f_storeName)])),
            local(l_fromAbPath, new('JcAbPath', [cat(str(send(l_storeFrontInterface, jm_getTestHtmlPath, [])), str(send(l_storeFrontInterface, jm_getStaticPath, []))), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
            local(l_toAbPath, new('JcAbPath', [cat(str(cat(str(cat(str(scall('JcURLGLOBALS', jm_getWebappPath, [])), str(send(l_storeFrontInterface, jm_getName, [])))), str(fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR)))), str(send(l_storeFrontInterface, jm_getStaticPath, []))), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
            do(send(scall('JcFileUtil', jm_getInstance, []), jm_copy, [l_fromAbPath, l_toAbPath])),
            local(l_success, "Made Public"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil_StaticPagesRequestHelper), jm_putF, [l_success, this, "makePublic()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to makePublic"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil_StaticPagesRequestHelper), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "makePublic()", l_e]))], []),
            ret(l_error)])], none)]).

