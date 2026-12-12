% Generated Code Do Not Modify

jclass('JcDownloadFileServlet', 'JcHttpServlet', [], [f_logUtil = null, f_commonStrings = null, f_DOWNLOAD = null, f_DEFAULT_BUFFER_SIZE = 0], [], 'org.allbinary.servlet.file', class).

jmethod('JcDownloadFileServlet', s, jclinit, [],
    [nop,
        do(scall('JcHttpServlet', jclinit, []))]).

jmethod('JcDownloadFileServlet', s, jnew, [],
    [ret(alloc('JcDownloadFileServlet', jinit_JcDownloadFileServlet, [], false))]).

jmethod('JcDownloadFileServlet', i, jinit_JcDownloadFileServlet, [],
    [do(nv(this, 'JcHttpServlet', jinit_JcHttpServlet, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_DOWNLOAD), "download"),
        set(fld(this, f_DEFAULT_BUFFER_SIZE), 16384)]).

    
jmethod('JcDownloadFileServlet', i, jm_processRequest, [l_request, l_response],
    [nop,
        local(l_inputStream, null),
        try([
            do(send(scall('JcBlisketServletUtil', jm_getInstance, []), jm_init, [l_request])),
            local(l_requestPath, send(l_request, jm_getRequestURI, [])),
            if(eq(l_requestPath, null), [
                do(send(l_response, jm_sendError, [sf('JcHttpServletResponse', 'SC_NOT_FOUND')])),
                ret], []),
            local(l_beginIndex, send(l_requestPath, jm_indexOf, [fld(this, f_DOWNLOAD)])),
            local(l_filePath, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
            if(cmp(ge, l_beginIndex, 0), [
                set(l_filePath, send(l_requestPath, jm_substring, [bin(i, add, l_beginIndex, send(fld(this, f_DOWNLOAD), jm_length, []))]))], [
                do(send(l_response, jm_sendError, [sf('JcHttpServletResponse', 'SC_NOT_FOUND')]))]),
            local(l_file, scall('JcAbFile', jm_createAbFile, [cat(str(scall('JcURLGLOBALS', jm_getWebappPath, [])), str(l_filePath))])),
            if(not(send(l_file, jm_exists, [])), [
                do(send(l_response, jm_sendError, [sf('JcHttpServletResponse', 'SC_NOT_FOUND')])),
                ret], []),
            local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
            local(l_authenticationHelper, send(new('JcAuthenticationHelperFactory', []), jm_getInstance, [l_hashMap, l_request])),
            if(send(l_authenticationHelper, jm_isAuthenticated, []), [
                if(send(scall('JcAuthenticationHelperUtil', jm_getInstance, []), jm_isAuthorized, [l_authenticationHelper, l_filePath]), [
                    set(l_inputStream, send(scall('JcCloudStreamUtil', jm_getInstance, []), jm_getFile, [l_file])),
                    local(l_contentType, send(send(this, jm_getServletContext, []), jm_getMimeType, [send(l_file, jm_getName, [])])),
                    if(eq(l_contentType, null), [
                        set(l_contentType, "application/octet-stream")], []),
                    do(send(l_response, jm_reset, [])),
                    do(send(l_response, jm_setBufferSize, [fld(this, f_DEFAULT_BUFFER_SIZE)])),
                    do(send(l_response, jm_setContentType, [l_contentType])),
                    do(send(l_response, jm_setHeader, ["Content-Length", str(send(l_file, jm_length, []))])),
                    local(l_stringBuffer, new('JcStringMaker', [])),
                    do(send(l_stringBuffer, jm_append, [jesc("attachment; filename=\\\"")])),
                    do(send(l_stringBuffer, jm_append, [send(l_file, jm_getName, [])])),
                    do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_QUOTE)])),
                    do(send(l_response, jm_setHeader, ["Content-Disposition", send(l_stringBuffer, jm_toString, [])])),
                    do(send(scall('JcStreamUtil', jm_getInstance, []), jm_get, [l_inputStream, send(l_response, jm_getOutputStream, []), newarr([16348], 0)]))], [
                    do(send(l_response, jm_sendError, [sf('JcHttpServletResponse', 'SC_UNAUTHORIZED'), "You are not Authorized"]))])], [
                do(send(l_response, jm_sendError, [sf('JcHttpServletResponse', 'SC_UNAUTHORIZED'), "Please Login"]))])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "processRequest()", l_e]))], []),
            do(send(l_response, jm_sendError, [sf('JcHttpServletResponse', 'SC_NOT_FOUND')]))])], [
            do(send(scall('JcStreamUtil', jm_getInstance, []), jm_close, [send(l_response, jm_getOutputStream, [])])),
            if(not(send(scall('JcStreamUtil', jm_getInstance, []), jm_close, [l_inputStream])), [], [])])]).

    
jmethod('JcDownloadFileServlet', i, jm_doGet, [l_request, l_response],
    [nop,
        do(send(this, jm_processRequest, [l_request, l_response]))]).

    
jmethod('JcDownloadFileServlet', i, jm_doPost, [l_request, l_response],
    [nop,
        do(send(this, jm_processRequest, [l_request, l_response]))]).

    
jmethod('JcDownloadFileServlet', i, jm_getServletInfo, [],
    [nop,
        ret("Serves Up Cloud Files")]).

