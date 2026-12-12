% Generated Code Do Not Modify

jclass('JcUploadFileServlet', 'JcHttpServlet', [], [f_logUtil = null, f_commonStrings = null, f_requestHashMap = null, f_fileName = null], [], 'org.allbinary.servlet.file', class).

jmethod('JcUploadFileServlet', s, jclinit, [],
    [nop,
        do(scall('JcHttpServlet', jclinit, []))]).

jmethod('JcUploadFileServlet', s, jnew, [],
    [ret(alloc('JcUploadFileServlet', jinit_JcUploadFileServlet, [], false))]).

jmethod('JcUploadFileServlet', i, jinit_JcUploadFileServlet, [],
    [do(nv(this, 'JcHttpServlet', jinit_JcHttpServlet, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, []))]).

    
jmethod('JcUploadFileServlet', i, jm_processRequest, [l_request, l_response],
    [nop,
        local(l_isError, false),
        local(l_inputStream, null),
        try([
            do(send(scall('JcBlisketServletUtil', jm_getInstance, []), jm_init, [l_request])),
            set(fld(this, f_requestHashMap), send(new('JcMultipartRequestParams', [l_request]), jm_toHashMap, [])),
            local(l_filePath, send(fld(this, f_requestHashMap), jm_get, [fld(scall('JcFileUploadData', jm_getInstance, []), f_UPLOAD_TO_FILE_PATH)])),
            if(eq(l_filePath, null), [
                set(l_isError, true),
                do(send(l_response, jm_sendError, [sf('JcHttpServletResponse', 'SC_NOT_FOUND')])),
                ret], []),
            local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
            local(l_authenticationHelper, send(new('JcAuthenticationHelperFactory', []), jm_getInstance, [l_hashMap, l_request])),
            if(send(l_authenticationHelper, jm_isAuthenticated, []), [
                if(send(scall('JcAuthenticationHelperUtil', jm_getInstance, []), jm_isAuthorized, [l_authenticationHelper, l_filePath]), [
                    do(send(this, jm_saveFile, [l_filePath])),
                    do(send(l_response, jm_setContentType, ["text/plain"])),
                    do(send(send(l_response, jm_getOutputStream, []), jm_write, [send("OK!", jm_getBytes, [])]))], [
                    set(l_isError, true),
                    do(send(l_response, jm_sendError, [sf('JcHttpServletResponse', 'SC_UNAUTHORIZED'), "You are not Authorized"]))])], [
                set(l_isError, true),
                do(send(l_response, jm_sendError, [sf('JcHttpServletResponse', 'SC_UNAUTHORIZED'), "Please Login"]))])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "processRequest()", l_e]))], []),
            set(l_isError, true),
            do(send(l_response, jm_sendError, [sf('JcHttpServletResponse', 'SC_NOT_FOUND')]))])], [
            if(not(l_isError), [
                do(send(scall('JcStreamUtil', jm_getInstance, []), jm_close, [send(l_response, jm_getOutputStream, [])]))], []),
            if(not(send(scall('JcStreamUtil', jm_getInstance, []), jm_close, [l_inputStream])), [], [])])]).

    
jmethod('JcUploadFileServlet', i, jm_saveFile, [l_filePath],
    [nop,
        local(l_fileOutputStream, null),
        try([
            local(l_fileItem, send(fld(this, f_requestHashMap), jm_get, [fld(scall('JcFileUploadData', jm_getInstance, []), f_FILE_DATA)])),
            if(and(ne(l_fileItem, null), cmp(gt, send(l_fileItem, jm_getSize, []), 1)), [
                set(fld(this, f_fileName), send(scall('JcHttpRequestUtil', jm_getInstance, []), jm_generateFileName, [send(l_fileItem, jm_getName, [])])),
                if(or(send(l_filePath, jm_endsWith, ["/"]), send(l_filePath, jm_endsWith, [jesc("\\\\")])), [
                    set(l_filePath, cat(str(l_filePath), str(fld(this, f_fileName))))], []),
                local(l_file, scall('JcAbFile', jm_createAbFile, [cat(str(scall('JcURLGLOBALS', jm_getWebappPath, [])), str(l_filePath))])),
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTPREQUEST)]), [
                    local(l_stringBuffer, new('JcStringMaker', [])),
                    do(send(l_stringBuffer, jm_append, ["Uploaded File: "])),
                    do(send(l_stringBuffer, jm_append, [fld(this, f_fileName)])),
                    do(send(l_stringBuffer, jm_append, [" New File: "])),
                    do(send(l_stringBuffer, jm_append, [send(l_file, jm_getPath, [])])),
                    do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "saveFile()"]))], []),
                do(scall('JcHttpFileUploadUtil', jm_log, [l_fileItem])),
                local(l_byteArray, send(l_fileItem, jm_get, [])),
                if(send(l_file, jm_isFile, []), [
                    do(send(l_file, jm_delete, [])),
                    do(send(l_file, jm_createNewFile, []))], []),
                set(l_fileOutputStream, scall('JcAbFileOutputStream', jm_createFromAbFile, [l_file])),
                do(send(l_fileOutputStream, jm_write, [l_byteArray]))], [])], [], [
            if(ne(l_fileOutputStream, null), [
                do(send(l_fileOutputStream, jm_close, []))], [])])]).

    
jmethod('JcUploadFileServlet', i, jm_doGet, [l_request, l_response],
    [nop,
        do(send(this, jm_processRequest, [l_request, l_response]))]).

    
jmethod('JcUploadFileServlet', i, jm_doPost, [l_request, l_response],
    [nop,
        do(send(this, jm_processRequest, [l_request, l_response]))]).

    
jmethod('JcUploadFileServlet', i, jm_getServletInfo, [],
    [nop,
        ret("Upload Cloud Files")]).

