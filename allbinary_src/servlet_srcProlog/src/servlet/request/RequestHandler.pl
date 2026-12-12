% Generated Code Do Not Modify

jclass('JcRequestHandler', 'JcHttpServlet', [], [f_logUtil = null], [], 'servlet.request', class).

jmethod('JcRequestHandler', s, jclinit, [],
    [nop,
        do(scall('JcHttpServlet', jclinit, []))]).

jmethod('JcRequestHandler', s, jnew, [],
    [ret(alloc('JcRequestHandler', jinit_JcRequestHandler, [], false))]).

jmethod('JcRequestHandler', i, jinit_JcRequestHandler, [],
    [do(nv(this, 'JcHttpServlet', jinit_JcHttpServlet, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcRequestHandler', i, jm_init, [l_config],
    [nop,
        do(sup(this, 'JcHttpServlet', jm_init, [l_config]))]).

    
jmethod('JcRequestHandler', i, jm_destroy, [],
    [nop]).

    
jmethod('JcRequestHandler', i, jm_processRequest, [l_request, l_response],
    [nop,
        try([
            do(send(l_response, jm_setContentType, ["text/html"])),
            local(l_out, send(l_response, jm_getWriter, [])),
            local(l_workflowInterface, scall('JcRequestWorkFlowFactory', jm_getInstance, [l_request, l_response, send(this, jm_getServletConfig, []), send(this, jm_getServletContext, [])])),
            if(ne(l_workflowInterface, null), [
                do(send(l_out, jm_print, [send(l_workflowInterface, jm_process, [])]))], []),
            do(send(l_out, jm_flush, [])),
            do(send(l_out, jm_close, []))], [c(['JcLicensingException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SERVLETERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Servlet LicensingException", this, "processRequest()", l_e]))], []),
            do(send(l_response, jm_sendRedirect, [fld(fld(fld(fld(this, f_abcs), f_globals), f_URLGLOBALS), f_LICENSEERRORPAGE)]))]), c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SERVLETERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Servlet Exception", this, "processRequest()", l_e]))], []),
            do(send(l_response, jm_sendRedirect, [fld(fld(fld(fld(this, f_abcs), f_globals), f_URLGLOBALS), f_ERRORPAGE)]))])], none)]).

    
jmethod('JcRequestHandler', i, jm_doGet, [l_request, l_response],
    [nop,
        do(send(this, jm_processRequest, [l_request, l_response]))]).

    
jmethod('JcRequestHandler', i, jm_doPost, [l_request, l_response],
    [nop,
        do(send(this, jm_processRequest, [l_request, l_response]))]).

    
jmethod('JcRequestHandler', i, jm_getServletInfo, [],
    [nop,
        ret("WorkFlow Request Handler")]).

