% Generated Code Do Not Modify

jclass('JcAbResponseHandler', 'JObject', [], [f_logUtil = null], [], 'org.allbinary.logic.communication.http.request', class).

jmethod('JcAbResponseHandler', s, jclinit, [],
    [nop]).

    
jmethod('JcAbResponseHandler', s, jnew, [],
    [ret(alloc('JcAbResponseHandler', jinit_JcAbResponseHandler, [], false))]).

jmethod('JcAbResponseHandler', i, jinit_JcAbResponseHandler, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcAbResponseHandler', s, jm_sendJspTagRedirect, [l_pageContext, l_e],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAGERROR)]), [
                do(send(l_logUtil, jm_put, ["Jsp Tag Exception", "AbResponseHandler", "sendJspRedirect()", l_e]))], []),
            do(scall('JcAbResponseHandler', jm_sendRedirect, [l_pageContext, fld(scall('JcFREEBLISKET_PATH_GLOBALS', jm_getInstance, []), f_ERRORPAGE)]))], [c(['JcException'], l_e2, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_LICENSINGERROR)]), [
                do(send(l_logUtil, jm_put, ["Exception in Redirect Handling", "AbResponseHandler", "sendJspRedirect", l_e]))], []),
            throw(new('JcJspTagException', []))])], none)]).

    
jmethod('JcAbResponseHandler', s, jm_sendServletRedirect, [l_pageContext, l_e],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAGERROR)]), [
                do(send(l_logUtil, jm_put, ["Jsp Tag Exception", "AbResponseHandler", "sendJspRedirect()", l_e]))], []),
            do(scall('JcAbResponseHandler', jm_sendRedirect, [l_pageContext, fld(scall('JcFREEBLISKET_PATH_GLOBALS', jm_getInstance, []), f_ERRORPAGE)]))], [c(['JcException'], l_e2, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_LICENSINGERROR)]), [
                do(send(l_logUtil, jm_put, ["Exception in Redirect Handling", "AbResponseHandler", "sendJspRedirect", l_e]))], []),
            throw(new('JcServletException', []))])], none)]).

    
jmethod('JcAbResponseHandler', s, jm_sendJspTagLicensingRedirect, [l_pageContext, l_e],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAGERROR)]), [
                do(send(l_logUtil, jm_put, ["Licensing Exception", "AbResponseHandler", "sendJspTagLicensingRedirect()", l_e]))], []),
            do(scall('JcAbResponseHandler', jm_sendRedirect, [l_pageContext, fld(scall('JcFREEBLISKET_PATH_GLOBALS', jm_getInstance, []), f_LICENSEERRORPAGE)]))], [c(['JcException'], l_e2, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_LICENSINGERROR)]), [
                do(send(l_logUtil, jm_put, ["Exception in Redirect Handling", "AbResponseHandler", "sendJspTagLicensingRedirect", l_e]))], []),
            throw(new('JcJspTagException', []))])], none)]).

    
jmethod('JcAbResponseHandler', s, jm_sendServletLicensingRedirect, [l_pageContext, l_e],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAGERROR)]), [
                do(send(l_logUtil, jm_put, ["Licensing Exception", "AbResponseHandler", "sendServletLicensingRedirect()", l_e]))], []),
            do(scall('JcAbResponseHandler', jm_sendRedirect, [l_pageContext, fld(scall('JcFREEBLISKET_PATH_GLOBALS', jm_getInstance, []), f_LICENSEERRORPAGE)]))], [c(['JcException'], l_e2, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_LICENSINGERROR)]), [
                do(send(l_logUtil, jm_put, ["Exception in Redirect Handling", "AbResponseHandler", "sendServletLicensingRedirect", l_e]))], []),
            throw(new('JcServletException', []))])], none)]).

    
jmethod('JcAbResponseHandler', s, jm_sendRedirect, [l_pageContext, l_page],
    [nop,
        local(l_request, send(l_pageContext, jm_getRequest, [])),
        local(l_response, send(l_pageContext, jm_getResponse, [])),
        local(l_requestDispatcher, send(l_request, jm_getRequestDispatcher, [l_page])),
        if(send(l_response, jm_isCommitted, []), [
            do(send(l_response, jm_sendRedirect, [l_page]))], [
            try([
                do(send(l_requestDispatcher, jm_forward, [l_request, l_response]))], [c(['JcException'], l_e, [
                do(send(send(l_pageContext, jm_getOut, []), jm_print, [cat(str("Error: "), str(l_page))]))])], none)])]).

