% Generated Code Do Not Modify

jclass('JcHttpFilePermissionsUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary.logic.communication.http.file.upload', class).

jmethod('JcHttpFilePermissionsUtil', s, jclinit, [],
    [nop,
        set(sf('JcHttpFilePermissionsUtil', 'instance'), new('JcHttpFilePermissionsUtil', []))]).

jmethod('JcHttpFilePermissionsUtil', s, jnew, [],
    [ret(alloc('JcHttpFilePermissionsUtil', jinit_JcHttpFilePermissionsUtil, [], false))]).

jmethod('JcHttpFilePermissionsUtil', i, jinit_JcHttpFilePermissionsUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcHttpFilePermissionsUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcHttpFilePermissionsUtil', 'instance'))]).

    
jmethod('JcHttpFilePermissionsUtil', i, jm_create, [l_path],
    [nop,
        local(l_file, scall('JcAbFile', jm_createAbFileFromAbPath, [l_path])),
        if(not(send(l_file, jm_isFile, [])), [
            do(send(l_file, jm_createNewFile, []))], [])]).

