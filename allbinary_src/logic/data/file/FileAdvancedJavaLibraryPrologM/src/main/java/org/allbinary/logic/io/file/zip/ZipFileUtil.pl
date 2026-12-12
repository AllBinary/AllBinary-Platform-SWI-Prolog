% Generated Code Do Not Modify

jclass('JcZipFileUtil', 'JObject', [], [f_logUtil = null, f_commonStrings = null], ['instance' = null], 'org.allbinary.logic.io.file.zip', class).

jmethod('JcZipFileUtil', s, jclinit, [],
    [nop,
        set(sf('JcZipFileUtil', 'instance'), new('JcZipFileUtil', []))]).

jmethod('JcZipFileUtil', s, jnew, [],
    [ret(alloc('JcZipFileUtil', jinit_JcZipFileUtil, [], false))]).

jmethod('JcZipFileUtil', i, jinit_JcZipFileUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, []))]).

    
jmethod('JcZipFileUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcZipFileUtil', 'instance'))]).

    
jmethod('JcZipFileUtil', i, jm_create, [l_outFilename, l_fileBasicArrayList],
    [nop,
        try([
            local(l_zipFile, scall('JcAbFile', jm_createAbFile, [l_outFilename])),
            if(send(l_zipFile, jm_exists, []), [
                do(send(l_zipFile, jm_delete, []))], []),
            do(send(l_zipFile, jm_createNewFile, [])),
            local(l_outputStream, new('JcZipOutputStream', [scall('JcAbFileOutputStream', jm_createFromAbFile, [l_zipFile])])),
            local(l_streamUtil, scall('JcStreamUtil', jm_getInstance, [])),
            local(l_stringBuffer, new('JcStringMaker', [])),
            local(l_byteArray, newarr([16384], 0)),
            local(l_fileInputStream, null),
            local(l_size, send(l_fileBasicArrayList, jm_size, [])),
            local(l_current, 0),
            for([local(l_i, 0)], cmp(lt, l_i, l_size), [do(pre(l_i, i, 1))], [
                local(l_file, send(l_fileBasicArrayList, jm_get, [l_i])),
                if(send(l_file, jm_isDirectory, []), [], [
                    if(send(l_file, jm_isFile, []), [
                    do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
                    do(send(l_stringBuffer, jm_appendint, [l_current])),
                    do(send(l_stringBuffer, jm_append, [" Creating Zip File Entry: "])),
                    do(send(l_stringBuffer, jm_append, [send(l_file, jm_getPath, [])])),
                    do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "create()"])),
                    try([
                        set(l_fileInputStream, scall('JcAbFileInputStream', jm_createFromAbFile, [l_file])),
                        do(send(l_outputStream, jm_putNextEntry, [new('JcZipEntry', [send(l_file, jm_getPath, [])])])),
                        do(send(l_streamUtil, jm_get, [l_fileInputStream, l_outputStream, l_byteArray])),
                        do(send(l_outputStream, jm_closeEntry, [])),
                        do(send(l_streamUtil, jm_close, [l_fileInputStream]))], [c(['JcException'], l_e, [
                        do(send(fld(this, f_logUtil), jm_putF, [cat(str("Skipping File (Probably Local): "), str(send(l_file, jm_getPath, []))), this, "create()"]))])], none)], [])]),
                do(pre(l_current, i, 1))]),
            do(send(l_streamUtil, jm_close, [l_outputStream]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "create", l_e]))])], none)]).

    
jmethod('JcZipFileUtil', i, jm_unzip, [l_path, l_zipFile, l_fileName],
    [nop,
        local(l_buffer, newarr([16384], 0)),
        local(l_inputStream, null),
        try([
            set(l_inputStream, new('JcZipInputStream', [scall('JcAbFileInputStream', jm_createFromAbFile, [l_zipFile])])),
            local(l_zipEntry, null),
            local(l_stringBuffer, new('JcStringMaker', [])),
            local(l_fileUtil, scall('JcFileUtil', jm_getInstance, [])),
            while(ne(asg(l_zipEntry, send(l_inputStream, jm_getNextEntry, [])), null), [
                local(l_entryName, send(l_zipEntry, jm_getName, [])),
                if(send(l_zipEntry, jm_isDirectory, []), [], [
                    local(l_entryFile, scall('JcAbFile', jm_createAbFile, [cat(str(l_path), str(l_entryName))])),
                    do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
                    do(send(l_stringBuffer, jm_append, ["ZipEntry Name: "])),
                    do(send(l_stringBuffer, jm_append, [l_entryName])),
                    do(send(l_stringBuffer, jm_append, [" isFile: "])),
                    do(send(l_stringBuffer, jm_appendboolean, [send(l_entryFile, jm_isFile, [])])),
                    do(send(l_stringBuffer, jm_append, [" isDirectory: "])),
                    do(send(l_stringBuffer, jm_appendboolean, [send(l_entryFile, jm_isDirectory, [])])),
                    do(send(l_stringBuffer, jm_append, [" getParent: "])),
                    do(send(l_stringBuffer, jm_append, [send(l_entryFile, jm_getParent, [])])),
                    do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "unzip"])),
                    local(l_dataOutputStream, send(scall('JcDataOutputStreamFactory', jm_getInstance, []), jm_getInstanceForAbFile, [l_entryFile])),
                    do(send(l_fileUtil, jm_write, [l_inputStream, l_dataOutputStream, l_buffer]))]),
                do(send(l_inputStream, jm_closeEntry, []))])], [], [
            do(send(scall('JcStreamUtil', jm_getInstance, []), jm_close, [l_inputStream]))])]).

