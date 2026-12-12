% Generated Code Do Not Modify

jclass('JcCloudStreamUtil', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.logic.io', class).

jmethod('JcCloudStreamUtil', s, jclinit, [],
    [nop,
        set(sf('JcCloudStreamUtil', 'instance'), new('JcCloudStreamUtil', []))]).

jmethod('JcCloudStreamUtil', s, jnew, [],
    [ret(alloc('JcCloudStreamUtil', jinit_JcCloudStreamUtil, [], false))]).

jmethod('JcCloudStreamUtil', i, jinit_JcCloudStreamUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcCloudStreamUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcCloudStreamUtil', 'instance'))]).

    
jmethod('JcCloudStreamUtil', i, jm_getFile, [l_file],
    [nop,
        local(l_inputStream, scall('JcAbFileInputStream', jm_createFromAbFile, [l_file])),
        local(l_available, send(l_inputStream, jm_available, [])),
        if(cmp(gt, l_available, 0), [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Cloud File Bytes: "), str(l_available)), this, "processRequest()"]))], [])], []),
        ret(l_inputStream)]).

    
jmethod('JcCloudStreamUtil', i, jm_getFileAnyWhere, [l_file],
    [nop,
        local(l_inputStream, new('JcAbFileLocalInputStream', [l_file])),
        local(l_available, send(l_inputStream, jm_available, [])),
        if(cmp(gt, l_available, 0), [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Local File Bytes: "), str(l_available)), this, "processRequest()"]))], [])], [
            set(l_inputStream, scall('JcAbFileInputStream', jm_createFromAbFile, [l_file])),
            set(l_available, send(l_inputStream, jm_available, [])),
            if(cmp(gt, l_available, 0), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                    do(send(fld(this, f_logUtil), jm_putF, [cat(str("Cloud File Bytes: "), str(l_available)), this, "processRequest()"]))], [])], [])]),
        ret(l_inputStream)]).

    
jmethod('JcCloudStreamUtil', i, jm_getFileLocal, [l_file],
    [nop,
        local(l_inputStream, new('JcAbFileLocalInputStream', [l_file])),
        local(l_available, send(l_inputStream, jm_available, [])),
        if(cmp(gt, l_available, 0), [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Local File Bytes: "), str(l_available)), this, "processRequest()"]))], [])], []),
        ret(l_inputStream)]).

