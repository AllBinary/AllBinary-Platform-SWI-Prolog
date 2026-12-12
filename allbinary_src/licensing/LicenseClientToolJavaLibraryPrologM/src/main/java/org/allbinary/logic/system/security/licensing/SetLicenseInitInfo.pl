% Generated Code Do Not Modify

jclass('JcSetLicenseInitInfo', 'JObject', [], [f_vector = null], ['stdinput' = null], 'org.allbinary.logic.system.security.licensing', class).

jmethod('JcSetLicenseInitInfo', s, jclinit, [],
    [nop,
        set(sf('JcSetLicenseInitInfo', 'stdinput'), new('JcBufferedReader', [new('JcInputStreamReader', [sf('JcSystem', 'in')])]))]).

    
jmethod('JcSetLicenseInitInfo', s, jnew, [l_options],
    [ret(alloc('JcSetLicenseInitInfo', jinit_JcSetLicenseInitInfo, [l_options], false))]).

jmethod('JcSetLicenseInitInfo', i, jinit_JcSetLicenseInitInfo, [l_options],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_vector), new('JcBasicArrayListD', [])),
        do(send(scall('JcLicenseInitInfoUtil', jm_getInstance, []), jm_setFilePath, [cat(str(sf('JcPrintLicenseInitInfo', 'PATH')), str(fld(scall('JcPATH_GLOBALS', jm_getInstance, []), f_INIT_PATH)))])),
        for([local(l_index, 1)], cmp(lt, l_index, alen(l_options)), [do(pre(l_index, i, 1))], [
            do(send(fld(this, f_vector), jm_add, [idx(l_options, l_index)]))])]).

    
jmethod('JcSetLicenseInitInfo', i, jm_getLicenseInitInfo, [],
    [nop,
        local(l_licenseInitInfoUtil, scall('JcLicenseInitInfoUtil', jm_getInstance, [])),
        if(send(scall('JcFileFactory', jm_getInstance, []), jm_isFile, [fld(l_licenseInitInfoUtil, f_INITFILENAME)]), [
            ret(send(l_licenseInitInfoUtil, jm_read, []))], [
            ret(new('JcLicenseInitInfo', []))])]).

    
jmethod('JcSetLicenseInitInfo', i, jm_createNewLicenseInitInfo, [l_licenceServerVector],
    [nop,
        try([
            if(eq(l_licenceServerVector, null), [
                throw(new('JcException', ["null BasicArrayList Passed - Just Make Empty if you want"]))], []),
            local(l_licenseInitInfo, send(this, jm_getLicenseInitInfo, [])),
            do(rt(println, [str("License Serv Example: http://www.dartstatistics.com/LicServ/serverssl.php")])),
            do(send(l_licenseInitInfo, jm_clearServers, [])),
            local(l_file, new('JcFile', [cat(str(sf('JcPrintLicenseInitInfo', 'PATH')), str("licenseservers.txt"))])),
            local(l_reader, new('JcFileReader', [l_file])),
            local(l_lineNumberReader, new('JcLineNumberReader', [l_reader])),
            while(send(l_lineNumberReader, jm_ready, []), [
                do(send(l_licenseInitInfo, jm_addServer, [send(l_lineNumberReader, jm_readLine, [])]))]),
            do(send(scall('JcLicenseInitInfoUtil', jm_getInstance, []), jm_write, [l_licenseInitInfo])),
            do(send(scall('JcLicenseInitInfoUtil', jm_getInstance, []), jm_read, []))], [c(['JcException'], l_e, [
            do(rt(print, [str(cat(str("Error: "), str(l_e)))])),
            do(send(l_e, jm_printStackTrace, []))])], none)]).

    
jmethod('JcSetLicenseInitInfo', s, jm_main, [l_args],
    [nop,
        local(l_initInfo, new('JcSetLicenseInitInfo', [l_args])),
        do(send(l_initInfo, jm_createNewLicenseInitInfo, [new('JcBasicArrayListD', [])]))]).

