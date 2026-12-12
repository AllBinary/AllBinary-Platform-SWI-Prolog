% Generated Code Do Not Modify

jclass('JcBasicTransformer', 'JcAbTransformer', [], [f_logUtil_BasicTransformer = null, f_streamUtil = null, f_abeClientInformation = null], [], 'org.allbinary.logic.visual.transform', class).

jmethod('JcBasicTransformer', s, jclinit, [],
    [nop,
        do(scall('JcAbTransformer', jclinit, []))]).

    
jmethod('JcBasicTransformer', s, jnew, [l_abeClientInformation, l_transformInfoInterface],
    [ret(alloc('JcBasicTransformer', jinit_JcBasicTransformer, [l_abeClientInformation, l_transformInfoInterface], false))]).

jmethod('JcBasicTransformer', i, jinit_JcBasicTransformer, [l_abeClientInformation, l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcAbTransformer', jinit_JcAbTransformer, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_BasicTransformer), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_streamUtil), scall('JcStreamUtil', jm_getInstance, [])),
        set(fld(this, f_abeClientInformation), l_abeClientInformation),
        do(send(this, jm_setTemplateAsInputStream, []))]).

    
jmethod('JcBasicTransformer', i, jm_setEncryptedTemplateFileAsInputStream, [l_file],
    [nop,
        local(l_outputStream, null),
        local(l_inputStream, null),
        try([
            set(l_outputStream, new('JcByteArrayOutputStream', [])),
            set(l_inputStream, scall('JcAbFileInputStream', jm_createFromAbFile, [l_file])),
            set(l_outputStream, send(fld(this, f_streamUtil), jm_get, [l_inputStream, l_outputStream, newarr([16384], 0)])),
            local(l_abCrypt, new('JcAbCrypt', [sf('JcKeySpecFactory', 'DESEDE'), send(scall('JcAbKeys', jm_getInstance, []), jm_getKey, [fld(this, f_abeClientInformation), send(l_file, jm_getAbsolutePath, [])])])),
            local(l_decrypted, send(l_abCrypt, jm_decrypt, [send(l_outputStream, jm_toByteArray, [])])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORY)]), [
                do(send(fld(this, f_logUtil_BasicTransformer), jm_putF, [cat(str(jesc("Decrypted Template: \\n")), str(rt(newString, [l_decrypted]))), this, "setEncryptedTemplateFileAsInputStream(file)"]))], []),
            do(send(this, jm_setInputStream, [new('JcByteArrayInputStream', [l_decrypted])])),
            do(send(this, jm_setURIResolver, [new('JcBasicUriResolver', [fld(scall('JcTransformInfoTemplateData', jm_getInstance, []), f_ENCRYPTED_EXTENSION)])]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORYERROR)]), [
                local(l_stringBuffer, new('JcStringMaker', [])),
                do(send(l_stringBuffer, jm_append, ["Failed to get Encrypted File: "])),
                do(send(l_stringBuffer, jm_append, [send(l_file, jm_getPath, [])])),
                do(send(l_stringBuffer, jm_append, [jesc(" \\nName:")])),
                do(send(l_stringBuffer, jm_append, [send(l_file, jm_getName, [])])),
                do(send(fld(this, f_logUtil_BasicTransformer), jm_put, [send(l_stringBuffer, jm_toString, []), this, "setEncryptedTemplateFileAsInputStream()", l_e]))], []),
            throw(l_e)])], [
            do(send(fld(this, f_streamUtil), jm_close, [l_outputStream])),
            do(send(fld(this, f_streamUtil), jm_close, [l_inputStream]))])]).

    
jmethod('JcBasicTransformer', i, jm_setEncryptedTemplateAsInputStream, [],
    [nop,
        local(l_outputStream, null),
        local(l_inputStream, null),
        try([
            set(l_outputStream, new('JcByteArrayOutputStream', [])),
            set(l_inputStream, new('JcByteArrayInputStream', [send(send(send(this, jm_getTransformInfoInterface, []), jm_getTemplate, []), jm_getBytes, [])])),
            set(l_outputStream, send(fld(this, f_streamUtil), jm_get, [l_inputStream, l_outputStream, newarr([16384], 0)])),
            local(l_abCrypt, new('JcAbCrypt', [sf('JcKeySpecFactory', 'DESEDE'), send(scall('JcAbKeys', jm_getInstance, []), jm_getKey, [fld(this, f_abeClientInformation), send(send(this, jm_getTransformInfoInterface, []), jm_getName, [])])])),
            local(l_decrypted, send(l_abCrypt, jm_decrypt, [send(l_outputStream, jm_toByteArray, [])])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORY)]), [
                do(send(fld(this, f_logUtil_BasicTransformer), jm_putF, [cat(str(jesc("Decrypted Template: \\n")), str(send(l_decrypted, jm_toString, []))), this, "setEncryptedTemplateAsInputStream()"]))], []),
            do(send(this, jm_setInputStream, [new('JcByteArrayInputStream', [l_decrypted])])),
            do(send(this, jm_setURIResolver, [new('JcBasicUriResolver', [fld(scall('JcTransformInfoTemplateData', jm_getInstance, []), f_ENCRYPTED_EXTENSION)])]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORYERROR)]), [
                do(send(fld(this, f_logUtil_BasicTransformer), jm_put, [cat(str("Failed to set with template: "), str(send(send(this, jm_getTransformInfoInterface, []), jm_getTemplateFilePath, []))), this, "setEncryptedTemplateFileAsInputStream()", l_e]))], []),
            throw(l_e)])], [
            do(send(fld(this, f_streamUtil), jm_close, [l_outputStream])),
            do(send(fld(this, f_streamUtil), jm_close, [l_inputStream]))])]).

    
jmethod('JcBasicTransformer', i, jm_setTemplateAsInputStream, [],
    [nop,
        local(l_inputStream, null),
        local(l_outputStream, null),
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORY)]), [
                do(send(fld(this, f_logUtil_BasicTransformer), jm_putF, [send(send(this, jm_getTransformInfoInterface, []), jm_log, []), this, "setTemplateAsInputStream()"]))], []),
            local(l_transformInfoTemplateData, scall('JcTransformInfoTemplateData', jm_getInstance, [])),
            local(l_pathUtil, scall('JcPathUtil', jm_getInstance, [])),
            if(ne(send(send(this, jm_getTransformInfoInterface, []), jm_getTemplateFilePath, []), null), [
                local(l_extension, send(l_pathUtil, jm_getExtensionWithAbPath, [send(send(this, jm_getTransformInfoInterface, []), jm_getTemplateFilePath, [])])),
                local(l_filePath, send(l_pathUtil, jm_getWithoutExtensionWithAbPath, [send(send(this, jm_getTransformInfoInterface, []), jm_getTemplateFilePath, [])])),
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORY)]), [
                    do(send(fld(this, f_logUtil_BasicTransformer), jm_putF, [send(send(this, jm_getTransformInfoInterface, []), jm_log, []), this, "setTemplateAsInputStream()"]))], []),
                if(eq(send(l_extension, jm_compareTo, [fld(l_transformInfoTemplateData, f_UNCRYPTED_EXTENSION)]), 0), [
                    local(l_stringBuffer, new('JcStringMaker', [])),
                    do(send(l_stringBuffer, jm_append, [l_filePath])),
                    do(send(l_stringBuffer, jm_append, [fld(scall('JcAbPathData', jm_getInstance, []), f_EXTENSION_SEP)])),
                    do(send(l_stringBuffer, jm_append, [fld(l_transformInfoTemplateData, f_ENCRYPTED_EXTENSION)])),
                    local(l_encFile, scall('JcAbFile', jm_createAbFile, [send(l_stringBuffer, jm_toString, [])])),
                    if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORY)]), [
                        do(send(fld(this, f_logUtil_BasicTransformer), jm_putF, [send(send(this, jm_getTransformInfoInterface, []), jm_log, []), this, "setTemplateAsInputStream()"]))], []),
                    if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORY)]), [
                        set(l_stringBuffer, new('JcStringMaker', [])),
                        do(send(l_stringBuffer, jm_append, ["Encrypted Template File isFile="])),
                        do(send(l_stringBuffer, jm_appendboolean, [send(l_encFile, jm_isFile, [])])),
                        do(send(l_stringBuffer, jm_append, [jesc("\\nEncTemplateFilePath: ")])),
                        do(send(l_stringBuffer, jm_append, [send(l_encFile, jm_getPath, [])])),
                        do(send(fld(this, f_logUtil_BasicTransformer), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "setTemplateAsInputStream()"]))], []),
                    if(send(l_encFile, jm_isFile, []), [
                        do(send(this, jm_setEncryptedTemplateFileAsInputStream, [l_encFile])),
                        ret], [
                        local(l_file, scall('JcAbFile', jm_createAbFileFromAbPath, [send(send(this, jm_getTransformInfoInterface, []), jm_getTemplateFilePath, [])])),
                        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORY)]), [
                            do(send(fld(this, f_logUtil_BasicTransformer), jm_putF, [send(send(this, jm_getTransformInfoInterface, []), jm_log, []), this, "setTemplateAsInputStream()"]))], []),
                        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORY)]), [
                            do(send(fld(this, f_logUtil_BasicTransformer), jm_putF, [cat(str("Template File isFile="), str(send(l_file, jm_isFile, []))), this, "setTemplateAsInputStream()"]))], []),
                        if(send(l_file, jm_isFile, []), [
                            set(l_inputStream, scall('JcAbFileInputStream', jm_createFromAbFile, [l_file])),
                            set(l_outputStream, new('JcByteArrayOutputStream', [])),
                            set(l_outputStream, send(fld(this, f_streamUtil), jm_get, [l_inputStream, l_outputStream, newarr([16384], 0)])),
                            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORY)]), [
                                do(send(fld(this, f_logUtil_BasicTransformer), jm_putF, [cat(str("Template: "), str(send(l_outputStream, jm_toString, []))), this, "getTemplateAsInputStream()"]))], []),
                            do(send(this, jm_setInputStream, [new('JcByteArrayInputStream', [send(l_outputStream, jm_toByteArray, [])])])),
                            do(send(this, jm_setURIResolver, [new('JcBasicUriResolver', [fld(l_transformInfoTemplateData, f_UNCRYPTED_EXTENSION)])])),
                            ret], [])])], [
                    if(eq(send(l_extension, jm_compareTo, [fld(l_transformInfoTemplateData, f_ENCRYPTED_EXTENSION)]), 0), [
                    local(l_stringBuffer, new('JcStringMaker', [])),
                    do(send(l_stringBuffer, jm_append, [l_filePath])),
                    do(send(l_stringBuffer, jm_append, [fld(scall('JcAbPathData', jm_getInstance, []), f_EXTENSION_SEP)])),
                    do(send(l_stringBuffer, jm_append, [fld(l_transformInfoTemplateData, f_ENCRYPTED_EXTENSION)])),
                    local(l_file, scall('JcAbFile', jm_createAbFile, [send(l_stringBuffer, jm_toString, [])])),
                    if(send(l_file, jm_isFile, []), [
                        do(send(this, jm_setEncryptedTemplateFileAsInputStream, [l_file]))], [])], [
                    throw(new('JcException', [cat(str("View Template File Type Is Not Recognized: "), str(send(send(this, jm_getTransformInfoInterface, []), jm_getTemplateFilePath, [])))]))])])], [
                do(send(this, jm_setEncryptedTemplateAsInputStream, []))])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORYERROR)]), [
                do(send(fld(this, f_logUtil_BasicTransformer), jm_put, ["Failed to get Template Data", this, "setTemplateAsInputStream()", l_e]))], []),
            throw(l_e)])], [
            do(send(fld(this, f_streamUtil), jm_close, [l_outputStream])),
            do(send(fld(this, f_streamUtil), jm_close, [l_inputStream]))]),
        throw(new('JcException', ["Error setTemplateAsInputStream()"]))]).

