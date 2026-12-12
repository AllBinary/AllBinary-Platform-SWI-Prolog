% Generated Code Do Not Modify

jclass('JcPrintLicenseInitInfo', 'JObject', [], [], ['PATH' = null], 'org.allbinary.logic.system.security.licensing', class).

jmethod('JcPrintLicenseInitInfo', s, jclinit, [],
    [nop,
        set(sf('JcPrintLicenseInitInfo', 'PATH'), jesc("G:\\\\mnt\\\\bc\\\\mydev\\\\work\\\\allbinary_src\\\\licensing\\\\data\\\\"))]).

    
jmethod('JcPrintLicenseInitInfo', s, jnew, [l_options],
    [ret(alloc('JcPrintLicenseInitInfo', jinit_JcPrintLicenseInitInfo, [l_options], false))]).

jmethod('JcPrintLicenseInitInfo', i, jinit_JcPrintLicenseInitInfo, [l_options],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        do(send(scall('JcLicenseInitInfoUtil', jm_getInstance, []), jm_setFilePath, [cat(str(sf('JcPrintLicenseInitInfo', 'PATH')), str(fld(scall('JcPATH_GLOBALS', jm_getInstance, []), f_INIT_PATH)))]))]).

    
jmethod('JcPrintLicenseInitInfo', i, jm_getLicenseInitInfo, [],
    [nop,
        local(l_licenseInitInfoUtil, scall('JcLicenseInitInfoUtil', jm_getInstance, [])),
        if(send(scall('JcFileFactory', jm_getInstance, []), jm_isFile, [send(l_licenseInitInfoUtil, jm_getFilePath, [])]), [
            ret(send(l_licenseInitInfoUtil, jm_read, []))], [
            do(rt(println, [str(cat(str("No Licence File at: "), str(send(l_licenseInitInfoUtil, jm_getFilePath, []))))])),
            ret(new('JcLicenseInitInfo', []))])]).

    
jmethod('JcPrintLicenseInitInfo', i, jm_printInitInfo, [],
    [nop,
        try([
            local(l_licenseInitInfo, send(this, jm_getLicenseInitInfo, [])),
            do(rt(println, [str(cat(str("License ID: "), str(send(l_licenseInitInfo, jm_getLicenseId, []))))])),
            local(l_list, send(l_licenseInitInfo, jm_getServerList, [])),
            local(l_size, send(l_list, jm_size, [])),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                do(rt(println, [str(cat(str("Lic Serv: "), str(send(l_list, jm_get, [l_index]))))]))])], [c(['JcException'], l_e, [
            do(rt(print, [str(cat(str("Error: "), str(l_e)))])),
            do(send(l_e, jm_printStackTrace, []))])], none)]).

    
jmethod('JcPrintLicenseInitInfo', s, jm_main, [l_args],
    [nop,
        local(l_initInfo, new('JcPrintLicenseInitInfo', [l_args])),
        do(send(l_initInfo, jm_printInitInfo, []))]).

