% Generated Code Do Not Modify

jclass('JcMagicalImageServlet', 'JcHttpServlet', [], [f_logUtil = null, f_commonStrings = null], [], 'org.allbinary.servlet', class).

jmethod('JcMagicalImageServlet', s, jclinit, [],
    [nop,
        do(scall('JcHttpServlet', jclinit, []))]).

jmethod('JcMagicalImageServlet', s, jnew, [],
    [ret(alloc('JcMagicalImageServlet', jinit_JcMagicalImageServlet, [], false))]).

jmethod('JcMagicalImageServlet', i, jinit_JcMagicalImageServlet, [],
    [do(nv(this, 'JcHttpServlet', jinit_JcHttpServlet, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, []))]).

    
jmethod('JcMagicalImageServlet', i, jm_processRequest, [l_request, l_response],
    [nop,
        local(l_inputStream, null),
        try([
            do(send(scall('JcBlisketServletUtil', jm_getInstance, []), jm_init, [l_request])),
            local(l_requestURI, send(l_request, jm_getRequestURI, [])),
            local(l_file, scall('JcAbFile', jm_createAbFile, [cat(str(scall('JcURLGLOBALS', jm_getWebappPath, [])), str(l_requestURI))])),
            set(l_inputStream, send(scall('JcCloudStreamUtil', jm_getInstance, []), jm_getFileAnyWhere, [l_file])),
            local(l_outputStream, new('JcByteArrayOutputStream', [8000])),
            local(l_byteArray, send(scall('JcStreamUtil', jm_getInstance, []), jm_getByteArray, [l_inputStream, l_outputStream, newarr([16384], 0)])),
            do(send(l_response, jm_setContentType, ["image/jpeg;charset=utf-8"])),
            do(send(send(l_response, jm_getOutputStream, []), jm_write, [l_byteArray]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "processRequest()", l_e]))], [])])], [
            do(send(scall('JcStreamUtil', jm_getInstance, []), jm_close, [send(l_response, jm_getOutputStream, [])])),
            if(not(send(scall('JcStreamUtil', jm_getInstance, []), jm_close, [l_inputStream])), [
                do(send(l_response, jm_sendError, [sf('JcHttpServletResponse', 'SC_NOT_FOUND')]))], [])])]).

    
jmethod('JcMagicalImageServlet', i, jm_doGet, [l_request, l_response],
    [nop,
        do(send(this, jm_processRequest, [l_request, l_response]))]).

    
jmethod('JcMagicalImageServlet', i, jm_doPost, [l_request, l_response],
    [nop,
        do(send(this, jm_processRequest, [l_request, l_response]))]).

    
jmethod('JcMagicalImageServlet', i, jm_getServletInfo, [],
    [nop,
        ret("Serves Up Image From Local or Cloud")]).

