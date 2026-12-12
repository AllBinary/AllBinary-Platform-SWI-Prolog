% Generated Code Do Not Modify

jclass('JcImagePersistanceUtil', 'JObject', [], [f_logUtil = null, f_commonStrings = null], ['instance' = null], 'org.allbinary.media.image', class).

jmethod('JcImagePersistanceUtil', s, jclinit, [],
    [nop,
        set(sf('JcImagePersistanceUtil', 'instance'), new('JcImagePersistanceUtil', []))]).

jmethod('JcImagePersistanceUtil', s, jnew, [],
    [ret(alloc('JcImagePersistanceUtil', jinit_JcImagePersistanceUtil, [], false))]).

jmethod('JcImagePersistanceUtil', i, jinit_JcImagePersistanceUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, []))]).

    
jmethod('JcImagePersistanceUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcImagePersistanceUtil', 'instance'))]).

    
jmethod('JcImagePersistanceUtil', i, jm_saveWithBatik, [l_file, l_bufferedImage],
    [nop,
        local(l_batikPNGImageWriter, new('JcPNGImageWriter', [])),
        local(l_fileOutputStream, scall('JcAbFileOutputStream', jm_createFromAbFile, [l_file])),
        try([
            do(send(l_batikPNGImageWriter, jm_writeImage, [l_bufferedImage, l_fileOutputStream]))], [], [
            do(send(l_fileOutputStream, jm_flush, [])),
            do(send(scall('JcStreamUtil', jm_getInstance, []), jm_close, [l_fileOutputStream]))]),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str("Wrote Image: "), str(send(l_file, jm_getAbsolutePath, []))), this, fld(fld(this, f_commonStrings), f_SAVE)]))]).

    
jmethod('JcImagePersistanceUtil', i, jm_saveWithImageIO, [l_filePath, l_bufferedImage],
    [ret(overload(this, [jm_saveWithImageIO__1, jm_saveWithImageIO__2], [['T', 'L:JcBufferedImage'], ['L:JcFile', 'L:JcBufferedImage']], [l_filePath, l_bufferedImage]))]).

jmethod('JcImagePersistanceUtil', i, jm_saveWithImageIO__1, [l_filePath, l_bufferedImage],
    [nop,
        do(send(this, jm_saveWithImageIO, [new('JcFile', [l_filePath]), l_bufferedImage]))]).

    
jmethod('JcImagePersistanceUtil', i, jm_saveWithImageIO__2, [l_file, l_bufferedImage],
    [nop,
        local(l_writer, null),
        local(l_ios, null),
        try([
            local(l_iter, scall('JcImageIO', jm_getImageWritersByFormatName, ["jpeg"])),
            if(not(send(l_iter, jm_hasNext, [])), [
                do(send(fld(this, f_logUtil), jm_putF, ["Unable to save image to jpeg file type.", this, fld(fld(this, f_commonStrings), f_SAVE)])),
                ret], []),
            set(l_writer, send(l_iter, jm_next, [])),
            set(l_ios, scall('JcImageIO', jm_createImageOutputStream, [l_file])),
            do(send(l_writer, jm_setOutput, [l_ios])),
            local(l_iwp, send(l_writer, jm_getDefaultWriteParam, [])),
            do(send(l_iwp, jm_setCompressionMode, [sf('JcImageWriteParam', 'MODE_EXPLICIT')])),
            do(send(l_iwp, jm_setCompressionQuality, [0.95])),
            do(send(l_writer, jm_write, [null, new('JcIIOImage', [l_bufferedImage, null, null]), l_iwp])),
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Wrote Image: "), str(send(l_file, jm_getAbsolutePath, []))), this, fld(fld(this, f_commonStrings), f_SAVE)]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_SAVE), l_e]))])], [
            try([
                if(ne(l_ios, null), [
                    do(send(l_ios, jm_flush, [])),
                    try([
                        if(ne(l_ios, null), [
                            do(send(fld(this, f_logUtil), jm_putF, [send(l_ios, jm_toString, []), l_ios, fld(fld(this, f_commonStrings), f_CLOSE)])),
                            do(send(l_ios, jm_close, []))], [])], [c(['JcException'], l_e, [
                        do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), l_ios, fld(fld(this, f_commonStrings), f_CLOSE), l_e]))])], none)], []),
                if(ne(l_writer, null), [
                    do(send(l_writer, jm_dispose, []))], [])], [c(['JcIOException'], l_e2, [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_SAVE), l_e2]))])], none)])]).

