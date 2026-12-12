% Generated Code Do Not Modify

jclass('JcMultipartRequestParams', 'JcRequestParams', [], [f_logUtil_MultipartRequestParams = null, f_special = false], [], 'org.allbinary.logic.communication.http.request', class).

jmethod('JcMultipartRequestParams', s, jclinit, [],
    [nop,
        do(scall('JcRequestParams', jclinit, []))]).

    
jmethod('JcMultipartRequestParams', s, jnew, [l_request],
    [ret(alloc('JcMultipartRequestParams', jinit_JcMultipartRequestParams, [l_request], false))]).

jmethod('JcMultipartRequestParams', i, jinit_JcMultipartRequestParams, [l_request],
    [ret(overload(this, [jinit_JcMultipartRequestParams__1, jinit_JcMultipartRequestParams__2], [['L:JcHttpServletRequest'], ['L:JcPageContext']], [l_request]))]).

jmethod('JcMultipartRequestParams', i, jinit_JcMultipartRequestParams__1, [l_request],
    [nop,
        do(nv(this, 'JcRequestParams', jinit_JcRequestParams, [])),
        set(fld(this, f_logUtil_MultipartRequestParams), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_special), false),
        do(send(this, jm_processMultipartRequest, [l_request]))]).

    
jmethod('JcMultipartRequestParams', i, jinit_JcMultipartRequestParams__2, [l_pageContext],
    [nop,
        do(nv(this, 'JcRequestParams', jinit_JcRequestParams, [])),
        set(fld(this, f_logUtil_MultipartRequestParams), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_special), false),
        do(send(this, jm_processMultipartRequest, [send(l_pageContext, jm_getRequest, [])]))]).

    
jmethod('JcMultipartRequestParams', i, jm_setSpecial, [],
    [nop,
        set(fld(this, f_special), true)]).

    
jmethod('JcMultipartRequestParams', i, jm_processMultipartRequest, [l_request],
    [nop,
        try([
            local(l_specialRequest, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
            local(l_multipartRequestList, send(scall('JcAbFileUploadFactory', jm_getInstance, []), jm_getFileItemStreamList, [l_request])),
            if(ne(l_multipartRequestList, null), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTPREQUEST)]), [
                    do(send(fld(this, f_logUtil_MultipartRequestParams), jm_putF, [cat(str("FileItem List Size: "), str(send(l_multipartRequestList, jm_size, []))), this, "processMultipartRequest()"]))], []),
                local(l_fileItemArray, send(l_multipartRequestList, jm_toArray, [])),
                local(l_size, alen(l_fileItemArray)),
                for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                    local(l_fileItem, idx(l_fileItemArray, l_index)),
                    local(l_name, send(l_fileItem, jm_getName, [])),
                    if(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [l_name]), [
                        do(send(l_specialRequest, jm_put, [send(l_fileItem, jm_getFieldName, []), send(l_fileItem, jm_getString, [])]))], [
                        do(send(l_specialRequest, jm_put, [send(l_fileItem, jm_getFieldName, []), l_fileItem]))])]),
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTPREQUEST)]), [
                    do(send(fld(this, f_logUtil_MultipartRequestParams), jm_putF, [cat(str("Special Request Data: "), str(send(l_specialRequest, jm_toString, []))), this, "processMultipartRequest()"]))], []),
                do(send(this, jm_setSpecial, [])),
                do(send(this, jm_setMap, [l_specialRequest]))], [])], [c(['JcInvalidContentTypeException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTPREQUEST)]), [
                do(send(fld(this, f_logUtil_MultipartRequestParams), jm_putF, ["Using Normal RequestParams", this, "processMultipartRequest()"]))], []),
            do(sup(this, 'JcRequestParams', jm_setMap, [send(l_request, jm_getParameterMap, [])]))]), c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTPREQUESTERROR)]), [
                do(send(fld(this, f_logUtil_MultipartRequestParams), jm_putF, ["Should Not Occur", this, "processMultipartRequest()"]))], []),
            do(sup(this, 'JcRequestParams', jm_setMap, [send(l_request, jm_getParameterMap, [])]))])], none)]).

    
jmethod('JcMultipartRequestParams', i, jm_toHashMap, [],
    [nop,
        if(fld(this, f_special), [
            ret(send(this, jm_getMap, []))], [
            ret(sup(this, 'JcRequestParams', jm_toHashMap, []))])]).

