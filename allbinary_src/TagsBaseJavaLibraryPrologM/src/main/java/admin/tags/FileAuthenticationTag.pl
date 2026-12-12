% Generated Code Do Not Modify

jclass('JcFileAuthenticationTag', 'JcCustomTagSupport', [], [f_logUtil = null, f_attemptsInteger = null, f_weblisketSession = null, f_request = null, f_command = null, f_userName = null, f_password = null, f_newPassword = null, f_authenticated = null, f_sessionUserName = null, f_role = null, f_timeout = null, f_roles = null], [], 'admin.tags', class).

jmethod('JcFileAuthenticationTag', s, jclinit, [],
    [nop,
        do(scall('JcCustomTagSupport', jclinit, []))]).

    
jmethod('JcFileAuthenticationTag', s, jnew, [],
    [ret(alloc('JcFileAuthenticationTag', jinit_JcFileAuthenticationTag, [], false))]).

jmethod('JcFileAuthenticationTag', i, jinit_JcFileAuthenticationTag, [],
    [nop,
        do(nv(this, 'JcCustomTagSupport', jinit_JcCustomTagSupport, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcFileAuthenticationTag', i, jm_setCommand, [l_command],
    [nop,
        set(fld(this, f_command), l_command)]).

    
jmethod('JcFileAuthenticationTag', i, jm_setUserName, [l_userName],
    [nop,
        set(fld(this, f_userName), l_userName)]).

    
jmethod('JcFileAuthenticationTag', i, jm_setPassword, [l_value],
    [nop,
        set(fld(this, f_password), l_value)]).

    
jmethod('JcFileAuthenticationTag', i, jm_setNewPassword, [l_value],
    [nop,
        set(fld(this, f_newPassword), l_value)]).

    
jmethod('JcFileAuthenticationTag', i, jm_setRoles, [l_values],
    [nop,
        set(fld(this, f_roles), l_values)]).

    
jmethod('JcFileAuthenticationTag', i, jm_makeSessionValid, [l_storedRole, l_userName],
    [nop,
        do(send(fld(this, f_weblisketSession), jm_setAuthenticated, [])),
        do(send(fld(this, f_weblisketSession), jm_setRole, [l_storedRole])),
        do(send(fld(this, f_weblisketSession), jm_setUserName, [l_userName])),
        do(send(fld(this, f_request), jm_removeAttribute, [sf('JcWeblisketSessionData', 'REMOVABLEUSERNAME')])),
        do(send(fld(this, f_request), jm_removeAttribute, [sf('JcWeblisketSessionData', 'REMOVABLEPASSWORD')]))]).

    
jmethod('JcFileAuthenticationTag', i, jm_getFormData, [],
    [nop,
        set(fld(this, f_authenticated), send(fld(this, f_weblisketSession), jm_getAuthentication, [])),
        set(fld(this, f_sessionUserName), send(fld(this, f_weblisketSession), jm_getUserName, [])),
        set(fld(this, f_role), send(fld(this, f_weblisketSession), jm_getRole, [])),
        set(fld(this, f_attemptsInteger), send(fld(this, f_weblisketSession), jm_getAttempts, [])),
        set(fld(this, f_timeout), send(fld(this, f_weblisketSession), jm_getTimeout, []))]).

    
jmethod('JcFileAuthenticationTag', i, jm_nextAttempt, [],
    [nop,
        if(and(ne(fld(this, f_attemptsInteger), null), cmp(gt, send(fld(this, f_attemptsInteger), jm_intValue, []), 0)), [
            do(send(fld(this, f_weblisketSession), jm_setAttempts, [bin(i, add, send(fld(this, f_attemptsInteger), jm_intValue, []), 1)]))], [
            do(send(fld(this, f_weblisketSession), jm_setAttempts, [1]))])]).

    
jmethod('JcFileAuthenticationTag', i, jm_changePassword, [],
    [nop,
        try([
            local(l_userName, send(fld(this, f_request), jm_getParameter, [sf('JcWeblisketSessionData', 'REMOVABLEUSERNAME')])),
            local(l_password, send(fld(this, f_request), jm_getParameter, [sf('JcWeblisketSessionData', 'REMOVABLEPASSWORD')])),
            local(l_newPassword, send(fld(this, f_request), jm_getParameter, [sf('JcWeblisketSessionData', 'REMOVABLENEWPASSWORD')])),
            local(l_newReenteredPassword, send(fld(this, f_request), jm_getParameter, [sf('JcWeblisketSessionData', 'REMOVABLEREENTERNEWPASSWORD')])),
            if(ne(send(l_newPassword, jm_compareTo, [l_newReenteredPassword]), 0), [
                ret(false)], []),
            local(l_installerInfo, new('JcInstallerInfo', [])),
            if(send(l_installerInfo, jm_isValid, [l_userName, l_password]), [
                do(send(l_installerInfo, jm_setPassword, [l_newPassword])),
                do(send(l_installerInfo, jm_write, [])),
                do(send(fld(this, f_weblisketSession), jm_setUserName, [l_userName])),
                do(send(fld(this, f_weblisketSession), jm_setPassword, [l_newPassword])),
                ret(true)], []),
            ret(false)], [c(['JcLicensingException'], l_e, [
            throw(l_e)]), c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAGERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "invalidateSession()", l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcFileAuthenticationTag', i, jm_invalidateSession, [],
    [nop,
        try([
            do(send(fld(this, f_weblisketSession), jm_clear, [])),
            ret(send(sf('JcTagSupport', 'EVAL_BODY_INCLUDE'), jm_intValue, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAGERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "invalidateSession()", l_e]))], []),
            ret(sf('JcTagSupport', 'SKIP_BODY'))])], none)]).

    
jmethod('JcFileAuthenticationTag', i, jm_isSessionOld, [],
    [nop,
        try([
            if(ne(fld(this, f_role), null), [
                local(l_timeCreated, send(fld(this, f_weblisketSession), jm_getCreationTime, [])),
                local(l_sessionTimout, send(fld(this, f_role), jm_getSessionTimeout, [])),
                local(l_calendar, scall('JcCalendar', jm_getInstance, [])),
                local(l_timeFirst, bin(l, sub, send(l_calendar, jm_getTimeInMillis, []), l_sessionTimout)),
                if(cmp(gt, l_timeFirst, l_timeCreated), [
                    if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_AUTHENTICATION)]), [
                        local(l_stringBuffer, new('JcStringMaker', [])),
                        do(send(l_stringBuffer, jm_append, ["Session Is Old - Timeout: "])),
                        do(send(l_stringBuffer, jm_appendlong, [l_sessionTimout])),
                        do(send(l_stringBuffer, jm_append, [" Eval: "])),
                        do(send(l_stringBuffer, jm_appendlong, [l_timeFirst])),
                        do(send(l_stringBuffer, jm_append, [" > "])),
                        do(send(l_stringBuffer, jm_appendlong, [l_timeCreated])),
                        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "isSessionOld()"]))], []),
                    ret(send(true, jm_booleanValue, []))], [])], [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_AUTHENTICATION)]), [
                    do(send(fld(this, f_logUtil), jm_putF, ["Role Is Not In Session", this, "isSessionOld()"]))], [])]),
            ret(send(send(this, jm_isRarelyUsedSession, []), jm_booleanValue, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAGERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "isSessionOld()", l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcFileAuthenticationTag', i, jm_isRarelyUsedSession, [],
    [nop,
        if(ne(fld(this, f_role), null), [
            local(l_timeCreated, send(fld(this, f_weblisketSession), jm_getCreationTime, [])),
            local(l_lastAccess, send(fld(this, f_weblisketSession), jm_getLastAccessedTime, [])),
            local(l_timePassed, send(fld(this, f_role), jm_getSessionInactivityTimeout, [])),
            local(l_calendar, scall('JcCalendar', jm_getInstance, [])),
            local(l_timeFirst, bin(l, sub, send(l_calendar, jm_getTimeInMillis, []), l_lastAccess)),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_AUTHENTICATION)]), [
                local(l_stringBuffer, new('JcStringMaker', [])),
                do(send(l_stringBuffer, jm_append, ["Session Is Rarely Used - Timeout: "])),
                do(send(l_stringBuffer, jm_appendlong, [l_lastAccess])),
                do(send(l_stringBuffer, jm_append, [" Eval: "])),
                do(send(l_stringBuffer, jm_appendlong, [l_timeFirst])),
                do(send(l_stringBuffer, jm_append, [" > "])),
                do(send(l_stringBuffer, jm_appendlong, [l_timePassed])),
                do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "isRarelyUsedSession()"]))], [])], [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_AUTHENTICATION)]), [
                do(send(fld(this, f_logUtil), jm_putF, ["Role Is Not In Session", this, "isRarelyUsedSession()"]))], [])]),
        ret(false)]).

    
jmethod('JcFileAuthenticationTag', i, jm_isRoleValid, [],
    [nop,
        try([
            do(send(this, jm_makeSessionValid, [fld(scall('JcBasicUserRoleFactory', jm_getInstance, []), f_INSTALLER), fld(this, f_userName)])),
            ret(send(true, jm_booleanValue, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAGERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "isRoleValid()", l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcFileAuthenticationTag', i, jm_validRole, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, ["Trying New login<p>"])),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            local(l_error, "Failed to set valid role"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAGERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "validRole()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcFileAuthenticationTag', i, jm_invalidRole, [],
    [nop,
        try([
            do(send(fld(this, f_weblisketSession), jm_setAuthenticated, [false])),
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, ["Sorry your username and password is invalid on this page."])),
            do(send(l_stringBuffer, jm_append, ["Trying New login<p>"])),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            local(l_error, "Failed to set role invalid"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAGERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "invalidRole()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcFileAuthenticationTag', i, jm_isAuthenticationSessionValid, [],
    [nop,
        try([
            if(send(scall('JcBooleanUtil', jm_getInstance, []), jm_getFromString, [fld(this, f_authenticated)]), [
                local(l_size, send(fld(this, f_roles), jm_size, [])),
                for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                    local(l_mustBeOfRole, send(fld(this, f_roles), jm_get, [l_index])),
                    if(and(ne(fld(this, f_sessionUserName), null), send(fld(this, f_role), jm_equals, [l_mustBeOfRole])), [
                        ret(send(true, jm_booleanValue, []))], [])]),
                ret(send(false, jm_booleanValue, []))], []),
            ret(send(false, jm_booleanValue, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAGERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "isAuthenticationSessionValid()", l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcFileAuthenticationTag', i, jm_processIfNewLogin, [],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str(cat(str(cat(str("Starting for User: "), str(fld(this, f_userName)))), str(" Attempt: "))), str(send(fld(this, f_weblisketSession), jm_getAttempts, []))), this, "processIfNewLogin()"]))], []),
            if(and(and(and(ne(fld(this, f_userName), null), ne(send(fld(this, f_userName), jm_compareTo, [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]), 0)), ne(fld(this, f_password), null)), ne(send(fld(this, f_password), jm_compareTo, [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]), 0)), [
                local(l_login, null),
                local(l_installerInfo, new('JcInstallerInfo', [])),
                if(send(l_installerInfo, jm_isValid, [fld(this, f_userName), fld(this, f_password)]), [
                    set(l_login, sf('JcGLOBALS2', 'LOGINSUCCESS'))], [
                    set(l_login, sf('JcGLOBALS2', 'LOGINFAILED'))]),
                if(eq(send(l_login, jm_compareTo, [sf('JcGLOBALS2', 'LOGINSUCCESS')]), 0), [
                    do(send(fld(this, f_weblisketSession), jm_setAttempts, [0])),
                    ret(send(true, jm_booleanValue, []))], []),
                do(send(this, jm_nextAttempt, [])),
                ret(send(false, jm_booleanValue, []))], []),
            do(send(this, jm_nextAttempt, [])),
            ret(send(false, jm_booleanValue, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAGERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "processIfNewLogin()", l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcFileAuthenticationTag', i, jm_processInvalidation, [],
    [nop,
        try([
            if(send(scall('JcBooleanUtil', jm_getInstance, []), jm_getFromString, [fld(this, f_timeout)]), [
                do(send(this, jm_invalidateSession, [])),
                ret(send(true, jm_booleanValue, []))], []),
            block([
                do(send(fld(this, f_weblisketSession), jm_setTimeout, [fld(scall('JcBooleanFactory', jm_getInstance, []), f_TRUE_STRING)])),
                ret(send(false, jm_booleanValue, []))])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAGERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "isSetToInvalidate()", l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcFileAuthenticationTag', i, jm_doStartTag, [],
    [nop,
        try([
            local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
            set(fld(this, f_request), send(fld(this, f_pageContext), jm_getRequest, [])),
            set(fld(this, f_weblisketSession), new('JcBasicWeblisketSession', [fld(this, f_pageContext)])),
            do(send(this, jm_getFormData, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
                do(send(fld(this, f_logUtil), jm_putF, ["Started", this, fld(fld(this, f_tagStrings), f_DO_START_TAG)]))], []),
            if(ne(fld(this, f_command), null), [
                if(eq(send(fld(this, f_command), jm_compareTo, [sf('JcGLOBALS2', 'CHANGEPASSWORD')]), 0), [
                    if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
                        do(send(fld(this, f_logUtil), jm_putF, ["Change Password", this, fld(fld(this, f_tagStrings), f_DO_START_TAG)]))], []),
                    if(not(send(this, jm_changePassword, [])), [
                        do(send(send(fld(this, f_pageContext), jm_getOut, []), jm_print, ["Password Change Attempt Failed.<p>"])),
                        ret(sf('JcCustomTagSupport', 'EVAL_BODY_INCLUDE'))], [
                        do(send(send(fld(this, f_pageContext), jm_getOut, []), jm_print, ["Password Changed Successfully.<p>"])),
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
                        if(and(and(and(ne(fld(this, f_userName), null), ne(send(fld(this, f_userName), jm_compareTo, [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]), 0)), ne(fld(this, f_password), null)), ne(send(fld(this, f_password), jm_compareTo, [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]), 0)), [
                            do(send(send(fld(this, f_pageContext), jm_getOut, []), jm_print, ["Sorry your username and/or password is invalid.<p>"]))], [])]),
                    if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
                        local(l_stringBuffer, new('JcStringMaker', [])),
                        do(send(l_stringBuffer, jm_append, ["Major authentication error - userName: "])),
                        do(send(l_stringBuffer, jm_append, [fld(this, f_userName)])),
                        do(send(l_stringBuffer, jm_append, [" Password: "])),
                        do(send(l_stringBuffer, jm_append, [fld(this, f_password)])),
                        do(send(l_stringBuffer, jm_append, [" Command: "])),
                        do(send(l_stringBuffer, jm_append, [fld(this, f_command)])),
                        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(fld(this, f_tagStrings), f_DO_START_TAG)]))], []),
                    if(eq(send(fld(this, f_command), jm_compareTo, [sf('JcGLOBALS2', 'PROCESSBODYIFAUTHENTICATED')]), 0), [
                        ret(sf('JcTagSupport', 'SKIP_BODY'))], [
                        ret(sf('JcTagSupport', 'EVAL_BODY_INCLUDE'))])])])], []),
            ret(sf('JcCustomTagSupport', 'SKIP_BODY'))], [c(['JcLicensingException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagLicensingRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcCustomTagSupport', 'SKIP_BODY'))]), c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcCustomTagSupport', 'SKIP_BODY'))])], none)]).

