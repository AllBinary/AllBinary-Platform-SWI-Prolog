% Generated Code Do Not Modify

jclass('JcLicenseClientAndServerTest', 'JObject', [], [f_logUtil = null, f_vector = null], [], 'org.allbinary.logic.system.security.licensing', class).

jmethod('JcLicenseClientAndServerTest', s, jclinit, [],
    [nop]).

    
jmethod('JcLicenseClientAndServerTest', s, jnew, [l_options],
    [ret(alloc('JcLicenseClientAndServerTest', jinit_JcLicenseClientAndServerTest, [l_options], false))]).

jmethod('JcLicenseClientAndServerTest', i, jinit_JcLicenseClientAndServerTest, [l_options],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_vector), new('JcBasicArrayListD', [])),
        do(send(scall('JcLicenseInitInfoUtil', jm_getInstance, []), jm_setFilePath, [cat(str(sf('JcPrintLicenseInitInfo', 'PATH')), str(fld(scall('JcPATH_GLOBALS', jm_getInstance, []), f_INIT_PATH)))])),
        for([local(l_index, 1)], cmp(lt, l_index, alen(l_options)), [do(pre(l_index, i, 1))], [
            do(send(fld(this, f_vector), jm_add, [idx(l_options, l_index)]))]),
        if(cmp(lt, alen(l_options), 2), [
            local(l_file, new('JcFile', [cat(str(sf('JcPrintLicenseInitInfo', 'PATH')), str("testlicenseservers.txt"))])),
            local(l_reader, new('JcFileReader', [l_file])),
            local(l_lineNumberReader, new('JcLineNumberReader', [l_reader])),
            while(send(l_lineNumberReader, jm_ready, []), [
                do(send(fld(this, f_vector), jm_add, [send(l_lineNumberReader, jm_readLine, [])]))])], [])]).

    
jmethod('JcLicenseClientAndServerTest', i, jm_test, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        try([
            local(l_list, new('JcBasicArrayListD', [])),
            local(l_TESTING, "Testing with new licence:<br/>"),
            local(l_PROCESSING, "Processing: <br/>"),
            local(l_END, "<br/>End<br/>"),
            local(l_RESULT, "Test Result: "),
            local(l_size, send(fld(this, f_vector), jm_size, [])),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                do(send(l_stringBuffer, jm_append, [l_TESTING])),
                local(l_serverName, send(fld(this, f_vector), jm_get, [l_index])),
                try([
                    local(l_licenseInitInfo, new('JcLicenseInitInfo', [])),
                    do(send(l_licenseInitInfo, jm_addServer, [l_serverName])),
                    do(send(scall('JcLicenseInitInfoUtil', jm_getInstance, []), jm_write, [l_licenseInitInfo])),
                    local(l_abeClientInformation, scall('JcAbeClientInformationInterfaceFactory', jm_getInstance, [])),
                    local(l_xmlRpcAbeLicenseClient, new('JcXmlRpcAbeLicenseRetrievalClient', [l_abeClientInformation])),
                    local(l_abeLicenseInterface, send(l_xmlRpcAbeLicenseClient, jm_get, [null])),
                    if(ne(l_abeLicenseInterface, null), [
                        do(send(l_stringBuffer, jm_append, [l_PROCESSING])),
                        do(send(l_stringBuffer, jm_append, [send(l_abeLicenseInterface, jm_toString, [])]))], []),
                    do(send(l_stringBuffer, jm_append, [l_END])),
                    do(send(fld(this, f_logUtil), jm_putF, [cat(str(l_RESULT), str(send(l_stringBuffer, jm_toString, []))), this, "test"])),
                    do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])]))], [c(['JcException'], l_e, [
                    do(send(l_list, jm_add, [l_serverName])),
                    do(send(fld(this, f_logUtil), jm_put, [cat(str("Test Error: "), str(send(l_stringBuffer, jm_toString, []))), this, "test", l_e]))])], none)]),
            do(send(fld(this, f_logUtil), jm_putF, [cat(str(cat(str(cat(str("Total Servers Failed: "), str(send(l_list, jm_size, [])))), str(" Failed Servers: "))), str(send(l_list, jm_toString, []))), this, "test"]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [cat(str("Test Error: "), str(send(l_stringBuffer, jm_toString, []))), this, "test", l_e]))])], none)]).

    
jmethod('JcLicenseClientAndServerTest', s, jm_main, [l_args],
    [nop,
        try([
            local(l_licensingTest, new('JcLicenseClientAndServerTest', [l_args])),
            do(send(l_licensingTest, jm_test, []))], [c(['JcException'], l_e, [
            local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
            do(send(l_logUtil, jm_put, [fld(scall('JcCommonStrings', jm_getInstance, []), f_EXCEPTION), "main()", "main()", l_e]))])], none)]).

