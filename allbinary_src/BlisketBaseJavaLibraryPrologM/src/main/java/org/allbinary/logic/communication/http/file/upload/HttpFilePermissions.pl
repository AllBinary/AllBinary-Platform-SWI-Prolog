% Generated Code Do Not Modify

jclass('JcHttpFilePermissions', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_file = null, f_userRoles = null], [], 'org.allbinary.logic.communication.http.file.upload', class).

jmethod('JcHttpFilePermissions', s, jclinit, [],
    [nop]).

    
jmethod('JcHttpFilePermissions', s, jnew, [l_fullPath],
    [ret(alloc('JcHttpFilePermissions', jinit_JcHttpFilePermissions, [l_fullPath], false))]).

jmethod('JcHttpFilePermissions', i, jinit_JcHttpFilePermissions, [l_fullPath],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_userRoles), new('JcBasicArrayListD', [])),
        set(fld(this, f_file), scall('JcAbFile', jm_createAbFileFromAbPath, [new('JcAbPath', [send(l_fullPath, jm_toFileSystemString, []), fld(scall('JcFileUploadData', jm_getInstance, []), f_FILE)])])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Loading Privileges: "), str(send(l_fullPath, jm_toFileSystemString, []))), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], []),
        if(send(this, jm_isFile, []), [
            do(send(fld(this, f_userRoles), jm_add, [fld(scall('JcBasicUserRoleFactory', jm_getInstance, []), f_ADMINISTRATOR)]))], []),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("User Roles: "), str(fld(this, f_userRoles))), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], [])]).

    
jmethod('JcHttpFilePermissions', i, jm_isFile, [],
    [nop,
        ret(send(fld(this, f_file), jm_isFile, []))]).

    
jmethod('JcHttpFilePermissions', i, jm_getUserRoles, [],
    [nop,
        ret(fld(this, f_userRoles))]).

