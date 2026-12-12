% Generated Code Do Not Modify

jclass('JcAuthenticationHelperUtil', 'JObject', [], [f_logUtil = null], ['instance' = null], 'admin.taghelpers', class).

jmethod('JcAuthenticationHelperUtil', s, jclinit, [],
    [nop,
        set(sf('JcAuthenticationHelperUtil', 'instance'), new('JcAuthenticationHelperUtil', []))]).

jmethod('JcAuthenticationHelperUtil', s, jnew, [],
    [ret(alloc('JcAuthenticationHelperUtil', jinit_JcAuthenticationHelperUtil, [], false))]).

jmethod('JcAuthenticationHelperUtil', i, jinit_JcAuthenticationHelperUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcAuthenticationHelperUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAuthenticationHelperUtil', 'instance'))]).

    
jmethod('JcAuthenticationHelperUtil', i, jm_isAuthorized, [l_authenticationHelper, l_filePath],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str(fld(scall('JcCommonLabels', jm_getInstance, []), f_START)), str(l_filePath)), this, "isAuthorized()"]))], []),
        local(l_endIndex, send(scall('JcHttpRequestUtil', jm_getInstance, []), jm_getLastSeparatorIndex, [l_filePath])),
        local(l_fullPath, new('JcAbPath', [cat(str(scall('JcURLGLOBALS', jm_getWebappPath, [])), str(send(l_filePath, jm_substring, [0, l_endIndex]))), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
        local(l_downloadFilePermissions, new('JcHttpFilePermissions', [l_fullPath])),
        local(l_userRoles, send(l_downloadFilePermissions, jm_getUserRoles, [])),
        local(l_userRole, send(l_authenticationHelper, jm_getRole, [])),
        local(l_basicUserRole, send(l_userRole, jm_getBasicUserRole, [])),
        if(send(l_userRoles, jm_contains, [l_basicUserRole]), [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil), jm_putF, ["Authorized", this, "isAuthorized()"]))], []),
            ret(true)], [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Not Authorized: "), str(send(l_basicUserRole, jm_toString, []))), this, "isAuthorized()"]))], []),
            ret(false)])]).

