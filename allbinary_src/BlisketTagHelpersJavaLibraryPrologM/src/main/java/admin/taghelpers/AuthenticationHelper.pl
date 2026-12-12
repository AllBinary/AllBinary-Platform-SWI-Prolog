% Generated Code Do Not Modify

jclass('JcAuthenticationHelper', 'JcTagHelper', [], [f_logUtil = null, f_weblisketSession = null, f_authenticated = null, f_sessionUserName = null, f_role = null, f_timeout = null, f_attemptsInteger = null], [], 'admin.taghelpers', class).

jmethod('JcAuthenticationHelper', s, jclinit, [],
    [nop,
        do(scall('JcTagHelper', jclinit, []))]).

    
jmethod('JcAuthenticationHelper', s, jnew, [l_hashMap, l_pageContext],
    [ret(alloc('JcAuthenticationHelper', jinit_JcAuthenticationHelper, [l_hashMap, l_pageContext], false))]).

jmethod('JcAuthenticationHelper', i, jinit_JcAuthenticationHelper, [l_hashMap, l_pageContext],
    [ret(overload(this, [jinit_JcAuthenticationHelper__1, jinit_JcAuthenticationHelper__2], [['L:JcHashMap', 'L:JcPageContext'], ['L:JcHashMap', 'L:JcHttpServletRequest']], [l_hashMap, l_pageContext]))]).

jmethod('JcAuthenticationHelper', i, jinit_JcAuthenticationHelper__1, [l_hashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcAuthenticationHelper', jinit_JcAuthenticationHelper, [l_hashMap, send(l_pageContext, jm_getRequest, [])]))]).

    
jmethod('JcAuthenticationHelper', i, jinit_JcAuthenticationHelper__2, [l_hashMap, l_httpServletRequest],
    [nop,
        do(nv(this, 'JcTagHelper', jinit_JcTagHelper, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_weblisketSession), new('JcWeblisketSession', [l_hashMap, l_httpServletRequest])),
        do(send(this, jm_getFormData, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_AUTHENTICATION)]), [
            do(send(fld(this, f_logUtil), jm_putF, [send(this, jm_outputSessionInfo, []), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], [])]).

    
jmethod('JcAuthenticationHelper', i, jm_getFormData, [],
    [nop,
        set(fld(this, f_authenticated), send(fld(this, f_weblisketSession), jm_getAuthentication, [])),
        set(fld(this, f_sessionUserName), send(fld(this, f_weblisketSession), jm_getUserName, [])),
        set(fld(this, f_role), send(fld(this, f_weblisketSession), jm_getRole, [])),
        set(fld(this, f_attemptsInteger), send(fld(this, f_weblisketSession), jm_getAttempts, [])),
        set(fld(this, f_timeout), send(fld(this, f_weblisketSession), jm_getTimeout, []))]).

    
jmethod('JcAuthenticationHelper', i, jm_invalidateSession, [],
    [nop,
        try([
            do(send(fld(this, f_weblisketSession), jm_clear, [])),
            ret(sf('JcTagSupport', 'EVAL_BODY_INCLUDE'))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_AUTHENTICATIONERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "invalidateSession()", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcAuthenticationHelper', i, jm_isSessionOld, [],
    [nop,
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
                ret(true)], [])], [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_AUTHENTICATION)]), [
                do(send(fld(this, f_logUtil), jm_putF, ["Role Is Not In Session", this, "isSessionOld()"]))], [])]),
        ret(send(this, jm_isRarelyUsedSession, []))]).

    
jmethod('JcAuthenticationHelper', i, jm_isRarelyUsedSession, [],
    [nop,
        if(ne(fld(this, f_role), null), [
            local(l_timeCreated, send(fld(this, f_weblisketSession), jm_getCreationTime, [])),
            local(l_lastAccess, send(fld(this, f_weblisketSession), jm_getLastAccessedTime, [])),
            local(l_inactivityAllowed, send(fld(this, f_role), jm_getSessionInactivityTimeout, [])),
            local(l_calendar, scall('JcCalendar', jm_getInstance, [])),
            local(l_timeFirst, bin(l, sub, send(l_calendar, jm_getTimeInMillis, []), l_lastAccess)),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_AUTHENTICATION)]), [
                local(l_stringBuffer, new('JcStringMaker', [])),
                do(send(l_stringBuffer, jm_append, ["Session Is Rarely Used - Timeout: "])),
                do(send(l_stringBuffer, jm_appendlong, [l_lastAccess])),
                do(send(l_stringBuffer, jm_append, [" Eval: "])),
                do(send(l_stringBuffer, jm_appendlong, [l_timeFirst])),
                do(send(l_stringBuffer, jm_append, [" > "])),
                do(send(l_stringBuffer, jm_appendlong, [l_inactivityAllowed])),
                do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "isRarelyUsedSession()"]))], [])], [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_AUTHENTICATION)]), [
                do(send(fld(this, f_logUtil), jm_putF, ["Role Is Not In Session", this, "isRarelyUsedSession()"]))], [])]),
        ret(false)]).

    
jmethod('JcAuthenticationHelper', i, jm_validRole, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, ["Trying New login<p/>"])),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            local(l_error, "Failed to set valid role"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_AUTHENTICATIONERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "validRole()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcAuthenticationHelper', i, jm_invalidRole, [],
    [nop,
        try([
            do(send(fld(this, f_weblisketSession), jm_setAuthenticated, [false])),
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, ["Sorry your username and password is invalid on this page. "])),
            do(send(l_stringBuffer, jm_append, ["Trying New login<p/>"])),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            local(l_error, "Failed to set role invalid"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_AUTHENTICATIONERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "invalidRole()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcAuthenticationHelper', i, jm_isAuthenticated, [],
    [nop,
        if(send(scall('JcBooleanUtil', jm_getInstance, []), jm_getFromString, [fld(this, f_authenticated)]), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcAuthenticationHelper', i, jm_isAuthenticationSessionValid, [l_roles],
    [nop,
        try([
            if(ne(fld(this, f_role), null), [
                if(send(this, jm_isAuthenticated, []), [
                    if(ne(fld(this, f_sessionUserName), null), [
                        local(l_basicUserRole, send(fld(this, f_role), jm_getBasicUserRole, [])),
                        local(l_basicUserRoleArray, send(l_roles, jm_toArray, [])),
                        local(l_size, alen(l_basicUserRoleArray)),
                        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                            local(l_mustBeOfRole, idx(l_basicUserRoleArray, l_index)),
                            if(send(l_basicUserRole, jm_equals, [l_mustBeOfRole]), [
                                if(send(l_basicUserRole, jm_equals, [fld(scall('JcUserRoleFactory', jm_getInstance, []), f_CUSTOMER)]), [
                                    local(l_userEntityInterface, scall('JcUserEntityFactory', jm_getInstance, [])),
                                    local(l_userInterface, send(l_userEntityInterface, jm_getUser, [fld(this, f_sessionUserName)])),
                                    if(not(send(send(l_userInterface, jm_isSessionValid, []), jm_booleanValue, [])), [
                                        ret(false)], [])], []),
                                ret(true)], [])])], []),
                    ret(false)], [])], [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_AUTHENTICATION)]), [
                    do(send(fld(this, f_logUtil), jm_putF, ["Role Is Not In Session", this, "isAuthenticationSessionValid()"]))], [])]),
            ret(false)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_AUTHENTICATIONERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "isAuthenticatedSessionValid()", l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcAuthenticationHelper', i, jm_nextAttempt, [],
    [nop,
        if(and(ne(fld(this, f_attemptsInteger), null), cmp(gt, send(fld(this, f_attemptsInteger), jm_intValue, []), 0)), [
            do(send(fld(this, f_weblisketSession), jm_setAttempts, [bin(i, add, send(fld(this, f_attemptsInteger), jm_intValue, []), 1)]))], [
            do(send(fld(this, f_weblisketSession), jm_setAttempts, [1]))])]).

    
jmethod('JcAuthenticationHelper', i, jm_processIfNewLogin, [l_userName, l_password],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_AUTHENTICATIONERROR)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Starting: "), str(l_userName)), this, "processIfNewLogin()"]))], []),
            if(and(and(and(ne(l_userName, null), ne(send(l_userName, jm_compareTo, [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]), 0)), ne(l_password, null)), ne(send(l_password, jm_compareTo, [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]), 0)), [
                local(l_login, null),
                local(l_userEntityInterface, scall('JcUserEntityFactory', jm_getInstance, [])),
                set(l_login, send(l_userEntityInterface, jm_login, [l_userName, l_password])),
                if(eq(send(l_login, jm_compareTo, [sf('JcGLOBALS2', 'LOGINSUCCESS')]), 0), [
                    local(l_userInterface, send(l_userEntityInterface, jm_getUser, [l_userName])),
                    if(send(send(l_userInterface, jm_isSessionValid, []), jm_booleanValue, []), [
                        do(send(fld(this, f_weblisketSession), jm_setAttempts, [0])),
                        ret(true)], [])], []),
                do(send(this, jm_nextAttempt, [])),
                ret(false)], []),
            do(send(this, jm_nextAttempt, [])),
            ret(false)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_AUTHENTICATIONERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "processIfNewLogin()", l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcAuthenticationHelper', i, jm_processInvalidation, [],
    [nop,
        try([
            if(send(scall('JcBooleanUtil', jm_getInstance, []), jm_getFromString, [fld(this, f_timeout)]), [
                do(send(this, jm_invalidateSession, [])),
                ret(true)], []),
            block([
                do(send(fld(this, f_weblisketSession), jm_setTimeout, [fld(scall('JcBooleanFactory', jm_getInstance, []), f_TRUE_STRING)])),
                ret(false)])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_AUTHENTICATIONERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "processInvalidation()", l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcAuthenticationHelper', i, jm_outputSessionInfo, [],
    [nop,
        try([
            local(l_calendar, scall('JcCalendar', jm_getInstance, [])),
            local(l_timeCreated, send(fld(this, f_weblisketSession), jm_getCreationTime, [])),
            local(l_stringBuffer, new('JcStringMaker', [])),
            local(l_lastAccess, send(fld(this, f_weblisketSession), jm_getLastAccessedTime, [])),
            do(send(l_stringBuffer, jm_append, [cat(str(cat(str("Time Since Last Access: "), str(bin(l, sub, send(l_calendar, jm_getTimeInMillis, []), l_lastAccess)))), str(jesc("<br/>\\n")))])),
            if(ne(fld(this, f_role), null), [
                do(send(l_stringBuffer, jm_append, ["Auth: "])),
                do(send(l_stringBuffer, jm_append, [fld(this, f_authenticated)])),
                do(send(l_stringBuffer, jm_append, [" UserName: "])),
                do(send(l_stringBuffer, jm_append, [fld(this, f_sessionUserName)])),
                do(send(l_stringBuffer, jm_append, [" Role: "])),
                do(send(l_stringBuffer, jm_append, [send(fld(this, f_role), jm_toString, [])])),
                do(send(l_stringBuffer, jm_append, [jesc("<br/>\\n")])),
                do(send(l_stringBuffer, jm_append, ["Time Left: "])),
                do(send(l_stringBuffer, jm_appendlong, [bin(l, sub, send(fld(this, f_role), jm_getSessionTimeout, []), bin(l, sub, send(l_calendar, jm_getTimeInMillis, []), l_timeCreated))])),
                do(send(l_stringBuffer, jm_append, [jesc("<br/>\\n")])),
                do(send(l_stringBuffer, jm_append, ["Inactivity Time Allowed: "])),
                do(send(l_stringBuffer, jm_appendlong, [send(fld(this, f_role), jm_getSessionTimeout, [])])),
                do(send(l_stringBuffer, jm_append, [jesc("<br/>\\n")])),
                do(send(l_stringBuffer, jm_append, ["Inactivity Time Allowed: "])),
                do(send(l_stringBuffer, jm_appendlong, [send(fld(this, f_role), jm_getSessionInactivityTimeout, [])])),
                do(send(l_stringBuffer, jm_append, [jesc("<br/>\\n")]))], [
                do(send(l_stringBuffer, jm_append, [jesc("Role Is Not Set<br/>\\n")]))]),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            ret("Error")])], none)]).

    
jmethod('JcAuthenticationHelper', i, jm_getRole, [],
    [nop,
        ret(fld(this, f_role))]).

