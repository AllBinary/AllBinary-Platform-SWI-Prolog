% Generated Code Do Not Modify

jclass('JcAuthenticationRequestHelper', 'JcTagHelper', [], [f_logUtil = null, f_abeClientInformation = null, f_weblisketSession = null, f_request = null], [], 'admin.taghelpers', class).

jmethod('JcAuthenticationRequestHelper', s, jclinit, [],
    [nop,
        do(scall('JcTagHelper', jclinit, []))]).

    
jmethod('JcAuthenticationRequestHelper', s, jnew, [l_hashMap, l_pageContext],
    [ret(alloc('JcAuthenticationRequestHelper', jinit_JcAuthenticationRequestHelper, [l_hashMap, l_pageContext], false))]).

jmethod('JcAuthenticationRequestHelper', i, jinit_JcAuthenticationRequestHelper, [l_hashMap, l_pageContext],
    [ret(overload(this, [jinit_JcAuthenticationRequestHelper__1, jinit_JcAuthenticationRequestHelper__2], [['L:JcHashMap', 'L:JcPageContext'], ['L:JcHashMap', 'L:JcHttpServletRequest']], [l_hashMap, l_pageContext]))]).

jmethod('JcAuthenticationRequestHelper', i, jinit_JcAuthenticationRequestHelper__1, [l_hashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcTagHelper', jinit_JcTagHelper, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_abeClientInformation), scall('JcServiceClientInformationInterfaceFactory', jm_getInstance, [])),
        set(fld(this, f_weblisketSession), new('JcWeblisketSession', [l_hashMap, l_pageContext])),
        set(fld(this, f_request), send(l_pageContext, jm_getRequest, []))]).

    
jmethod('JcAuthenticationRequestHelper', i, jinit_JcAuthenticationRequestHelper__2, [l_hashMap, l_httpServletRequest],
    [nop,
        do(nv(this, 'JcTagHelper', jinit_JcTagHelper, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_abeClientInformation), scall('JcServiceClientInformationInterfaceFactory', jm_getInstance, [])),
        set(fld(this, f_weblisketSession), new('JcWeblisketSession', [l_hashMap, l_httpServletRequest])),
        set(fld(this, f_request), l_httpServletRequest)]).

    
jmethod('JcAuthenticationRequestHelper', i, jm_generateNewPassword, [],
    [nop,
        if(and(ne(fld(this, f_weblisketSession), null), ne(send(fld(this, f_weblisketSession), jm_getId, []), null)), [
            local(l_startIndex, send(send(fld(this, f_weblisketSession), jm_getId, []), jm_length, [])),
            if(cmp(ge, l_startIndex, 8), [
                ret(send(send(fld(this, f_weblisketSession), jm_getId, []), jm_substring, [bin(i, sub, l_startIndex, 8)]))], [
                throw(new('JcException', ["Error Generating New Password"]))])], [
            throw(new('JcException', ["No Session Available For Generating New Password"]))])]).

    
jmethod('JcAuthenticationRequestHelper', i, jm_newPassword, [],
    [nop,
        try([
            local(l_userName, send(fld(this, f_request), jm_getParameter, [sf('JcWeblisketSessionData', 'REMOVABLEUSERNAME')])),
            local(l_email, send(fld(this, f_request), jm_getParameter, [sf('JcUserData', 'MAINEMAIL')])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPER)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Generating New Password For: "), str(l_userName)), this, "newPassword()"]))], []),
            local(l_userEntityInterface, scall('JcUserEntityFactory', jm_getInstance, [])),
            local(l_userInterface, send(l_userEntityInterface, jm_getUser, [l_userName])),
            if(ne(send(send(l_userInterface, jm_getMainEmail, []), jm_compareTo, [l_email]), 0), [
                if(and(ne(send(l_userInterface, jm_getSecondaryEmail, []), null), ne(send(send(l_userInterface, jm_getSecondaryEmail, []), jm_compareTo, [l_email]), 0)), [
                    if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPER)]), [
                        do(send(fld(this, f_logUtil), jm_putF, ["Requested Email Is Not In User Profile", this, "newPassword()"]))], []),
                    ret(false)], [])], []),
            local(l_newPassword, send(this, jm_generateNewPassword, [])),
            do(send(l_userInterface, jm_setPassword, [l_newPassword])),
            local(l_newPasswordHashMap, send(l_userInterface, jm_toPasswordHashMap, [])),
            do(send(scall('JcUserEntityFactory', jm_getInstance, []), jm_update, [l_userName, l_newPasswordHashMap])),
            do(send(new('JcNewPasswordEmail', [fld(this, f_abeClientInformation), l_userInterface, l_newPassword]), jm_process, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPER)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Generated New Password For: "), str(l_userName)), this, "newPassword()"]))], []),
            ret(true)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "newPassword()", l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcAuthenticationRequestHelper', i, jm_changePassword, [],
    [nop,
        try([
            local(l_userName, send(fld(this, f_request), jm_getParameter, [sf('JcWeblisketSessionData', 'REMOVABLEUSERNAME')])),
            local(l_passwordString, send(fld(this, f_request), jm_getParameter, [sf('JcWeblisketSessionData', 'REMOVABLEPASSWORD')])),
            local(l_newPassword, send(fld(this, f_request), jm_getParameter, [sf('JcWeblisketSessionData', 'REMOVABLENEWPASSWORD')])),
            local(l_newReenteredPassword, send(fld(this, f_request), jm_getParameter, [sf('JcWeblisketSessionData', 'REMOVABLEREENTERNEWPASSWORD')])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPER)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Changing Password For User: "), str(l_userName)), this, "changePassword()"]))], []),
            local(l_password, new('JcPassword', [l_newPassword])),
            if(not(send(send(l_password, jm_isValid, []), jm_booleanValue, [])), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPER)]), [
                    do(send(fld(this, f_logUtil), jm_putF, ["New Password Is Not Valid", this, "changePassword()"]))], []),
                ret(false)], []),
            if(ne(send(l_newPassword, jm_compareTo, [l_newReenteredPassword]), 0), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPER)]), [
                    do(send(fld(this, f_logUtil), jm_putF, ["New Password Fields Do Not Match", this, "changePassword()"]))], []),
                ret(false)], []),
            local(l_sessionPassword, send(fld(this, f_weblisketSession), jm_getPassword, [])),
            local(l_userEntityInterface, scall('JcUserEntityFactory', jm_getInstance, [])),
            local(l_userInterface, send(l_userEntityInterface, jm_getUser, [l_userName])),
            local(l_login, send(l_userEntityInterface, jm_login, [l_userName, l_passwordString])),
            if(eq(send(l_login, jm_compareTo, [sf('JcGLOBALS2', 'LOGINSUCCESS')]), 0), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPER)]), [
                    do(send(fld(this, f_logUtil), jm_putF, ["Authentication Successful", this, "changePassword()"]))], []),
                local(l_newPasswordHashMap, send(l_password, jm_toHashMap, [null])),
                do(send(scall('JcUserEntityFactory', jm_getInstance, []), jm_update, [l_userName, l_newPasswordHashMap])),
                do(send(new('JcNewPasswordEmail', [fld(this, f_abeClientInformation), l_userInterface, l_newPassword]), jm_process, [])),
                ret(true)], []),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPER)]), [
                do(send(fld(this, f_logUtil), jm_putF, ["Authentication Failed", this, "changePassword()"]))], []),
            ret(false)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Authentication Failed", this, "changePassword()", l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcAuthenticationRequestHelper', i, jm_isRoleValid, [l_userName, l_password, l_roles],
    [nop,
        try([
            local(l_userEntityInterface, scall('JcUserEntityFactory', jm_getInstance, [])),
            local(l_userInterface, send(l_userEntityInterface, jm_getUser, [l_userName])),
            if(eq(send(l_userInterface, jm_getRole, []), null), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPER)]), [
                    do(send(fld(this, f_logUtil), jm_putF, [cat(str(cat(str(cat(str("Role is null: "), str(send(l_userInterface, jm_getRole, [])))), str(" Valid Roles: "))), str(send(l_roles, jm_toString, []))), this, "isRoleValid()"]))], []),
                ret(false)], []),
            local(l_basicUserRoleArray, send(l_roles, jm_toArray, [])),
            local(l_size, alen(l_basicUserRoleArray)),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_nextRole, idx(l_basicUserRoleArray, l_index)),
                if(send(send(send(l_userInterface, jm_getRole, []), jm_getBasicUserRole, []), jm_equals, [l_nextRole]), [
                    do(send(l_userInterface, jm_validateSession, [fld(this, f_weblisketSession)])),
                    do(send(fld(this, f_request), jm_removeAttribute, [sf('JcWeblisketSessionData', 'REMOVABLEUSERNAME')])),
                    do(send(fld(this, f_request), jm_removeAttribute, [sf('JcWeblisketSessionData', 'REMOVABLEPASSWORD')])),
                    ret(true)], [])]),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPER)]), [
                local(l_stringBuffer, new('JcStringMaker', [])),
                do(send(l_stringBuffer, jm_append, ["Role is not valid: "])),
                do(send(l_stringBuffer, jm_append, [send(send(l_userInterface, jm_getRole, []), jm_toString, [])])),
                do(send(l_stringBuffer, jm_append, [" Valid Roles: "])),
                do(send(l_stringBuffer, jm_append, [send(l_roles, jm_toString, [])])),
                do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "isRoleValid()"]))], []),
            ret(false)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "isRoleValid()", l_e]))], []),
            ret(false)])], none)]).

