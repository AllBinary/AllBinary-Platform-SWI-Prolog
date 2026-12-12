% Generated Code Do Not Modify

jclass('JcAuthenticationTag', 'JcCustomTagSupport', [], [f_logUtil = null, f_command = null, f_userName = null, f_password = null, f_newPassword = null, f_roles = null, f_propertiesHashMap = null], [], 'admin.tags', class).

jmethod('JcAuthenticationTag', s, jclinit, [],
    [nop,
        do(scall('JcCustomTagSupport', jclinit, []))]).

    
jmethod('JcAuthenticationTag', s, jnew, [],
    [ret(alloc('JcAuthenticationTag', jinit_JcAuthenticationTag, [], false))]).

jmethod('JcAuthenticationTag', i, jinit_JcAuthenticationTag, [],
    [nop,
        do(nv(this, 'JcCustomTagSupport', jinit_JcCustomTagSupport, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
        set(fld(this, f_userName), fld(l_stringUtil, f_EMPTY_STRING)),
        set(fld(this, f_password), fld(l_stringUtil, f_EMPTY_STRING))]).

    
jmethod('JcAuthenticationTag', i, jm_setCommand, [l_command],
    [nop,
        set(fld(this, f_command), l_command)]).

    
jmethod('JcAuthenticationTag', i, jm_setUserName, [l_userName],
    [nop,
        set(fld(this, f_userName), l_userName)]).

    
jmethod('JcAuthenticationTag', i, jm_setPassword, [l_value],
    [nop,
        set(fld(this, f_password), l_value)]).

    
jmethod('JcAuthenticationTag', i, jm_setNewPassword, [l_value],
    [nop,
        set(fld(this, f_newPassword), l_value)]).

    
jmethod('JcAuthenticationTag', i, jm_setRoles, [l_values],
    [nop,
        set(fld(this, f_roles), l_values)]).

    
jmethod('JcAuthenticationTag', i, jm_changePassword, [],
    [nop,
        try([
            local(l_anyType, send(new('JcAuthenticationRequestHelperFactory', []), jm_getInstance, [fld(this, f_propertiesHashMap), fld(this, f_pageContext)])),
            local(l_addressHelperClass, send(l_anyType, jm_getClass, [])),
            local(l_method, send(l_addressHelperClass, jm_getMethod, ["changePassword", null])),
            local(l_result, send(l_method, jm_invoke, [l_anyType, null])),
            ret(send(l_result, jm_booleanValue, []))], [c(['JcLicensingException'], l_e, [
            throw(l_e)]), c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAGERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "changePassword()", l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcAuthenticationTag', i, jm_newPassword, [],
    [nop,
        try([
            local(l_anyType, send(new('JcAuthenticationRequestHelperFactory', []), jm_getInstance, [fld(this, f_propertiesHashMap), fld(this, f_pageContext)])),
            local(l_addressHelperClass, send(l_anyType, jm_getClass, [])),
            local(l_method, send(l_addressHelperClass, jm_getMethod, ["newPassword", null])),
            local(l_result, send(l_method, jm_invoke, [l_anyType, null])),
            ret(send(l_result, jm_booleanValue, []))], [c(['JcLicensingException'], l_e, [
            throw(l_e)]), c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAGERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "newPassword()", l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcAuthenticationTag', i, jm_invalidateSession, [],
    [nop,
        try([
            local(l_anyType, send(new('JcAuthenticationHelperFactory', []), jm_getInstance, [fld(this, f_propertiesHashMap), fld(this, f_pageContext)])),
            local(l_addressHelperClass, send(l_anyType, jm_getClass, [])),
            local(l_method, send(l_addressHelperClass, jm_getMethod, ["invalidateSession", null])),
            local(l_resultInteger, send(l_method, jm_invoke, [l_anyType, null])),
            ret(send(l_resultInteger, jm_intValue, []))], [c(['JcLicensingException'], l_e, [
            throw(l_e)]), c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAGERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "invalidateSession()", l_e]))], []),
            ret(sf('JcTagSupport', 'SKIP_BODY'))])], none)]).

    
jmethod('JcAuthenticationTag', i, jm_isSessionOld, [],
    [nop,
        try([
            local(l_anyType, send(new('JcAuthenticationHelperFactory', []), jm_getInstance, [fld(this, f_propertiesHashMap), fld(this, f_pageContext)])),
            local(l_helperClass, send(l_anyType, jm_getClass, [])),
            local(l_method, send(l_helperClass, jm_getMethod, ["isSessionOld", null])),
            local(l_resultBoolean, send(l_method, jm_invoke, [l_anyType, null])),
            ret(send(l_resultBoolean, jm_booleanValue, []))], [c(['JcLicensingException'], l_e, [
            throw(l_e)]), c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAGERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "isSessionOld()", l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcAuthenticationTag', i, jm_isRoleValid, [],
    [nop,
        try([
            local(l_anyType, send(new('JcAuthenticationRequestHelperFactory', []), jm_getInstance, [fld(this, f_propertiesHashMap), fld(this, f_pageContext)])),
            local(l_addressHelperClass, send(l_anyType, jm_getClass, [])),
            local(l_methodParams, arr([send(fld(this, f_userName), jm_getClass, []), send(fld(this, f_password), jm_getClass, []), send(fld(this, f_roles), jm_getClass, [])])),
            local(l_method, send(l_addressHelperClass, jm_getMethod, ["isRoleValid", l_methodParams])),
            local(l_methodArgs, arr([fld(this, f_userName), fld(this, f_password), fld(this, f_roles)])),
            local(l_resultBoolean, send(l_method, jm_invoke, [l_anyType, l_methodArgs])),
            ret(send(l_resultBoolean, jm_booleanValue, []))], [c(['JcLicensingException'], l_e, [
            throw(l_e)]), c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAGERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "isRoleValid()", l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcAuthenticationTag', i, jm_validRole, [],
    [nop,
        try([
            local(l_anyType, send(new('JcAuthenticationHelperFactory', []), jm_getInstance, [fld(this, f_propertiesHashMap), fld(this, f_pageContext)])),
            local(l_addressHelperClass, send(l_anyType, jm_getClass, [])),
            local(l_method, send(l_addressHelperClass, jm_getMethod, ["validRole", null])),
            local(l_result, send(l_method, jm_invoke, [l_anyType, null])),
            ret(l_result)], [c(['JcLicensingException'], l_e, [
            throw(l_e)]), c(['JcException'], l_e, [
            local(l_error, "Failed to set valid role"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAGERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "validRole()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcAuthenticationTag', i, jm_invalidRole, [],
    [nop,
        try([
            local(l_anyType, send(new('JcAuthenticationHelperFactory', []), jm_getInstance, [fld(this, f_propertiesHashMap), fld(this, f_pageContext)])),
            local(l_addressHelperClass, send(l_anyType, jm_getClass, [])),
            local(l_method, send(l_addressHelperClass, jm_getMethod, ["invalidRole", null])),
            local(l_result, send(l_method, jm_invoke, [l_anyType, null])),
            ret(l_result)], [c(['JcLicensingException'], l_e, [
            throw(l_e)]), c(['JcException'], l_e, [
            local(l_error, "Failed to set role invalid"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAGERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "invalidRole()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcAuthenticationTag', i, jm_isAuthenticationSessionValid, [],
    [nop,
        try([
            local(l_anyType, send(new('JcAuthenticationHelperFactory', []), jm_getInstance, [fld(this, f_propertiesHashMap), fld(this, f_pageContext)])),
            local(l_addressHelperClass, send(l_anyType, jm_getClass, [])),
            local(l_methodParams, arr([send(fld(this, f_roles), jm_getClass, [])])),
            local(l_method, send(l_addressHelperClass, jm_getMethod, ["isAuthenticationSessionValid", l_methodParams])),
            local(l_methodArgs, arr([fld(this, f_roles)])),
            local(l_resultBoolean, send(l_method, jm_invoke, [l_anyType, l_methodArgs])),
            ret(send(l_resultBoolean, jm_booleanValue, []))], [c(['JcLicensingException'], l_e, [
            throw(l_e)]), c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAGERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "isAuthenticationSessionValid()", l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcAuthenticationTag', i, jm_processIfNewLogin, [],
    [nop,
        try([
            local(l_anyType, send(new('JcAuthenticationHelperFactory', []), jm_getInstance, [fld(this, f_propertiesHashMap), fld(this, f_pageContext)])),
            local(l_helperClass, send(l_anyType, jm_getClass, [])),
            local(l_methodParams, arr([send(fld(this, f_userName), jm_getClass, []), send(fld(this, f_password), jm_getClass, [])])),
            local(l_method, send(l_helperClass, jm_getMethod, ["processIfNewLogin", l_methodParams])),
            local(l_methodArgs, arr([fld(this, f_userName), fld(this, f_password)])),
            local(l_resultBoolean, send(l_method, jm_invoke, [l_anyType, l_methodArgs])),
            ret(send(l_resultBoolean, jm_booleanValue, []))], [c(['JcLicensingException'], l_e, [
            throw(l_e)]), c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAGERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "processIfNewLogin()", l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcAuthenticationTag', i, jm_processInvalidation, [],
    [nop,
        try([
            local(l_anyType, send(new('JcAuthenticationHelperFactory', []), jm_getInstance, [fld(this, f_propertiesHashMap), fld(this, f_pageContext)])),
            local(l_addressHelperClass, send(l_anyType, jm_getClass, [])),
            local(l_method, send(l_addressHelperClass, jm_getMethod, ["processInvalidation", null])),
            local(l_resultBoolean, send(l_method, jm_invoke, [l_anyType, null])),
            ret(send(l_resultBoolean, jm_booleanValue, []))], [c(['JcLicensingException'], l_e, [
            throw(l_e)]), c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAGERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "isSetToInvalidate()", l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcAuthenticationTag', i, jm_doStartTag, [],
    [nop,
        try([
            local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
                local(l_request, send(fld(this, f_pageContext), jm_getRequest, [])),
                local(l_stringBuffer, new('JcStringMaker', [])),
                do(send(l_stringBuffer, jm_append, [" Request URI: "])),
                do(send(l_stringBuffer, jm_append, [send(l_request, jm_getRequestURI, [])])),
                do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(fld(this, f_tagStrings), f_DO_START_TAG)]))], []),
            if(ne(fld(this, f_command), null), [
                set(fld(this, f_propertiesHashMap), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
                if(eq(send(fld(this, f_command), jm_compareTo, [sf('JcGLOBALS2', 'NEWPASSWORD')]), 0), [
                    if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
                        do(send(fld(this, f_logUtil), jm_putF, ["New Password", this, fld(fld(this, f_tagStrings), f_DO_START_TAG)]))], []),
                    if(not(send(this, jm_newPassword, [])), [
                        do(send(send(fld(this, f_pageContext), jm_getOut, []), jm_print, ["New Password Request Failed.<p/>"])),
                        ret(sf('JcCustomTagSupport', 'EVAL_BODY_INCLUDE'))], [
                        do(send(send(fld(this, f_pageContext), jm_getOut, []), jm_print, ["New Password Was Sent.<p/>"])),
                        ret(sf('JcCustomTagSupport', 'SKIP_BODY'))])], [
                    if(eq(send(fld(this, f_command), jm_compareTo, [sf('JcGLOBALS2', 'CHANGEPASSWORD')]), 0), [
                    if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
                        do(send(fld(this, f_logUtil), jm_putF, ["Change Password", this, fld(fld(this, f_tagStrings), f_DO_START_TAG)]))], []),
                    if(not(send(this, jm_changePassword, [])), [
                        do(send(send(fld(this, f_pageContext), jm_getOut, []), jm_print, ["Password Change Attempt Failed.<p/>"])),
                        ret(sf('JcCustomTagSupport', 'EVAL_BODY_INCLUDE'))], [
                        do(send(send(fld(this, f_pageContext), jm_getOut, []), jm_print, ["Password Changed Successfully.<p/>"])),
                        ret(sf('JcCustomTagSupport', 'SKIP_BODY'))])], [
                    if(eq(send(fld(this, f_command), jm_compareTo, [sf('JcWeblisketSessionData', 'INVALIDATESESSION')]), 0), [
                    if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
                        do(send(fld(this, f_logUtil), jm_putF, ["INVALIDATESESSION", this, fld(fld(this, f_tagStrings), f_DO_START_TAG)]))], []),
                    ret(send(this, jm_invalidateSession, []))], [
                    if(send(this, jm_isSessionOld, []), [
                        if(send(this, jm_processInvalidation, []), [
                            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
                                do(send(fld(this, f_logUtil), jm_putF, ["Processing Invalidation", this, fld(fld(this, f_tagStrings), f_DO_START_TAG)]))], []),
                            do(send(send(fld(this, f_pageContext), jm_getOut, []), jm_print, ["Please login again.<p>"])),
                            if(eq(send(fld(this, f_command), jm_compareTo, [sf('JcGLOBALS2', 'PROCESSBODYIFAUTHENTICATED')]), 0), [
                                ret(sf('JcTagSupport', 'SKIP_BODY'))], [
                                ret(sf('JcTagSupport', 'EVAL_BODY_INCLUDE'))])], [
                            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
                                do(send(fld(this, f_logUtil), jm_putF, ["Preparing session for invalidation", this, fld(fld(this, f_tagStrings), f_DO_START_TAG)]))], []),
                            if(eq(send(fld(this, f_command), jm_compareTo, [sf('JcGLOBALS2', 'PROCESSBODYIFAUTHENTICATED')]), 0), [
                                ret(sf('JcTagSupport', 'SKIP_BODY'))], [
                                ret(sf('JcTagSupport', 'EVAL_BODY_INCLUDE'))])])], []),
                    if(and(and(and(or(eq(fld(this, f_userName), null), eq(send(fld(this, f_userName), jm_compareTo, [fld(l_stringUtil, f_EMPTY_STRING)]), 0)), or(eq(fld(this, f_password), null), eq(send(fld(this, f_password), jm_compareTo, [fld(l_stringUtil, f_EMPTY_STRING)]), 0))), ne(fld(this, f_roles), null)), send(this, jm_isAuthenticationSessionValid, [])), [
                        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
                            do(send(fld(this, f_logUtil), jm_putF, ["Authenticated session is valid", this, fld(fld(this, f_tagStrings), f_DO_START_TAG)]))], []),
                        if(eq(send(fld(this, f_command), jm_compareTo, [sf('JcGLOBALS2', 'PROCESSBODYIFAUTHENTICATED')]), 0), [
                            ret(sf('JcTagSupport', 'EVAL_BODY_INCLUDE'))], [
                            ret(sf('JcTagSupport', 'SKIP_BODY'))])], []),
                    if(and(and(ne(fld(this, f_userName), null), ne(fld(this, f_password), null)), send(this, jm_processIfNewLogin, [])), [
                        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
                            do(send(fld(this, f_logUtil), jm_putF, ["Processing new login.", this, fld(fld(this, f_tagStrings), f_DO_START_TAG)]))], []),
                        if(send(this, jm_isRoleValid, []), [
                            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
                                do(send(fld(this, f_logUtil), jm_putF, ["Role is valid - Processing new login", this, fld(fld(this, f_tagStrings), f_DO_START_TAG)]))], []),
                            do(send(send(fld(this, f_pageContext), jm_getOut, []), jm_print, [send(this, jm_validRole, [])])),
                            if(eq(send(fld(this, f_command), jm_compareTo, [sf('JcGLOBALS2', 'PROCESSBODYIFAUTHENTICATED')]), 0), [
                                ret(sf('JcCustomTagSupport', 'EVAL_BODY_INCLUDE'))], [
                                ret(sf('JcCustomTagSupport', 'SKIP_BODY'))])], [
                            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
                                do(send(fld(this, f_logUtil), jm_putF, ["Role is not valid - Processing new login", this, fld(fld(this, f_tagStrings), f_DO_START_TAG)]))], []),
                            do(send(send(fld(this, f_pageContext), jm_getOut, []), jm_print, [send(this, jm_invalidRole, [])])),
                            if(eq(send(fld(this, f_command), jm_compareTo, [sf('JcGLOBALS2', 'PROCESSBODYIFAUTHENTICATED')]), 0), [
                                ret(sf('JcCustomTagSupport', 'SKIP_BODY'))], [
                                ret(sf('JcCustomTagSupport', 'EVAL_BODY_INCLUDE'))])])], [
                        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
                            do(send(fld(this, f_logUtil), jm_putF, ["Invalid Login", this, fld(fld(this, f_tagStrings), f_DO_START_TAG)]))], []),
                        if(and(and(and(ne(fld(this, f_userName), null), ne(send(fld(this, f_userName), jm_compareTo, [fld(l_stringUtil, f_EMPTY_STRING)]), 0)), ne(fld(this, f_password), null)), ne(send(fld(this, f_password), jm_compareTo, [fld(l_stringUtil, f_EMPTY_STRING)]), 0)), [
                            do(send(send(fld(this, f_pageContext), jm_getOut, []), jm_print, ["Sorry your username and/or password is invalid.<p/>"]))], [])]),
                    if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
                        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(send(send(send(new('JcStringMaker', []), jm_append, ["Major authentication error - userName: "]), jm_append, [fld(this, f_userName)]), jm_append, [" Password: "]), jm_append, [fld(this, f_password)]), jm_append, [" Command: "]), jm_append, [fld(this, f_command)]), jm_toString, []), this, fld(fld(this, f_tagStrings), f_DO_START_TAG)]))], []),
                    if(eq(send(fld(this, f_command), jm_compareTo, [sf('JcGLOBALS2', 'PROCESSBODYIFAUTHENTICATED')]), 0), [
                        ret(sf('JcTagSupport', 'SKIP_BODY'))], [
                        ret(sf('JcTagSupport', 'EVAL_BODY_INCLUDE'))])])])])], []),
            ret(sf('JcCustomTagSupport', 'SKIP_BODY'))], [c(['JcLicensingException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagLicensingRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcCustomTagSupport', 'SKIP_BODY'))]), c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcCustomTagSupport', 'SKIP_BODY'))])], none)]).

