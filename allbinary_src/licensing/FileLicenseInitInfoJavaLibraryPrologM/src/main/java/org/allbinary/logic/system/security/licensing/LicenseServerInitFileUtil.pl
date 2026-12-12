% Generated Code Do Not Modify

jclass('JcLicenseServerInitFileUtil', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_NULL_OUTPUT_STREAM = null], [], 'org.allbinary.logic.system.security.licensing', class).

jmethod('JcLicenseServerInitFileUtil', s, jclinit, [],
    [nop]).

jmethod('JcLicenseServerInitFileUtil', s, jnew, [],
    [ret(alloc('JcLicenseServerInitFileUtil', jinit_JcLicenseServerInitFileUtil, [], false))]).

jmethod('JcLicenseServerInitFileUtil', i, jinit_JcLicenseServerInitFileUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_NULL_OUTPUT_STREAM), scall('JcSimpleFileUtil', jm_nullOutputStream, []))]).

    
jmethod('JcLicenseServerInitFileUtil', i, jm_init, [],
    [nop,
        try([
            local(l_filePath, fld(scall('JcLicenseInitInfoUtil', jm_getInstance, []), f_INITFILENAME)),
            do(send(scall('JcLicenseInitInfoUtil', jm_getInstance, []), jm_setFilePath, [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
            if(send(scall('JcFileFactory', jm_getInstance, []), jm_isFile, [l_filePath]), [
                do(send(fld(this, f_logUtil), jm_putF, ["Using Existing License File", this, fld(fld(this, f_commonStrings), f_INIT)]))], [
                do(send(this, jm_write, []))])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_INIT), l_e]))])], none)]).

    
jmethod('JcLicenseServerInitFileUtil', i, jm_write, [],
    [nop,
        local(l_fileOutputStream, fld(this, f_NULL_OUTPUT_STREAM)),
        try([
            local(l_resourceUtil, scall('JcResourceUtil', jm_getInstance, [])),
            local(l_filePath, fld(scall('JcLicenseInitInfoUtil', jm_getInstance, []), f_INITFILENAME)),
            local(l_inputStream, send(l_resourceUtil, jm_getResourceAsStream, [l_filePath])),
            do(send(fld(this, f_logUtil), jm_putF, ["Writing Default License File", this, fld(fld(this, f_commonStrings), f_INIT)])),
            local(l_fileStreamFactory, scall('JcFileStreamFactory', jm_getInstance, [])),
            set(l_fileOutputStream, send(l_fileStreamFactory, jm_getFileOutputStreamInstance, [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), l_filePath])),
            local(l_b, 0),
            local(l_index, 0),
            while(true, [
                set(l_b, send(l_inputStream, jm_read, [])),
                if(eq(l_b, neg(i, 1)), [
                    break], []),
                do(send(l_fileOutputStream, jm_write, [l_b])),
                do(pre(l_index, i, 1))]),
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Wrote Bytes: "), str(l_index)), this, fld(fld(this, f_commonStrings), f_INIT)])),
            do(send(l_fileOutputStream, jm_flush, []))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_INIT), l_e]))])], [
            do(send(scall('JcStreamUtil', jm_getInstance, []), jm_close, [l_fileOutputStream]))])]).

