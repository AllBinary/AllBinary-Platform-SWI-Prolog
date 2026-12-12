% Generated Code Do Not Modify

jclass('JcStoreFileGenerator', 'JcTransformInfoObjectConfigGenerator', [], [f_logUtil = null, f_commonStrings_StoreFileGenerator = null, f_output = null, f_fileAbPath = null, f_file = null], [], 'org.allbinary.logic.visual.transform.info.objectConfig.generator', class).

jmethod('JcStoreFileGenerator', s, jclinit, [],
    [nop,
        do(scall('JcTransformInfoObjectConfigGenerator', jclinit, []))]).

    
jmethod('JcStoreFileGenerator', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcStoreFileGenerator', jinit_JcStoreFileGenerator, [l_transformInfoInterface], false))]).

jmethod('JcStoreFileGenerator', i, jinit_JcStoreFileGenerator, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcTransformInfoObjectConfigGenerator', jinit_JcTransformInfoObjectConfigGenerator, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings_StoreFileGenerator), scall('JcCommonStrings', jm_getInstance, [])),
        local(l_httpTransformInfoInterface, l_transformInfoInterface),
        local(l_weblisketSession, new('JcWeblisketSession', [send(l_httpTransformInfoInterface, jm_getPropertiesHashMap, []), send(l_httpTransformInfoInterface, jm_getPageContext, [])])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [scall('JcURLGLOBALS', jm_getWebappPath, [])])),
        do(send(l_stringBuffer, jm_append, [send(l_weblisketSession, jm_getStoreName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR)])),
        local(l_abPath, new('JcAbPath', [send(l_stringBuffer, jm_toString, []), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
        local(l_fileName, send(send(l_httpTransformInfoInterface, jm_getPropertiesHashMap, []), jm_get, [fld(scall('JcInputOutputTypeData', jm_getInstance, []), f_FILE)])),
        local(l_stringValidationUtil, scall('JcStringValidationUtil', jm_getInstance, [])),
        if(send(l_stringValidationUtil, jm_isEmpty, [l_fileName]), [
            local(l_transformInfoHttpStoreInterface, l_transformInfoInterface),
            set(l_fileName, send(send(l_transformInfoInterface, jm_getName, []), jm_substring, [bin(i, add, send(send(l_transformInfoHttpStoreInterface, jm_getStoreName, []), jm_length, []), 1)])),
            local(l_outputMappingHashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
            do(send(l_outputMappingHashMap, jm_put, [fld(scall('JcTransformInfosData', jm_getInstance, []), f_PREVIEW), "Preview"])),
            do(send(l_outputMappingHashMap, jm_put, [fld(scall('JcTransformInfosData', jm_getInstance, []), f_SMALL_PREVIEW), "SmallPreview"])),
            do(send(l_outputMappingHashMap, jm_put, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
            local(l_replace, new('JcReplace', [l_outputMappingHashMap])),
            set(l_fileName, send(l_replace, jm_all, [l_fileName]))], []),
        if(send(l_stringValidationUtil, jm_isEmpty, [l_fileName]), [
            throw(new('JcException', ["TransformInfoObjectConfigGenerator FileName Not Specified"]))], []),
        local(l_tempOutput, send(send(l_httpTransformInfoInterface, jm_getPropertiesHashMap, []), jm_get, [fld(scall('JcInputOutputTypeData', jm_getInstance, []), f_NAME)])),
        if(send(l_stringValidationUtil, jm_isEmpty, [l_tempOutput]), [
            set(l_tempOutput, fld(scall('JcInputOutputTypeData', jm_getInstance, []), f_DEFAULT))], []),
        set(fld(this, f_output), l_tempOutput),
        if(send(l_stringValidationUtil, jm_isEmpty, [fld(this, f_output)]), [
            throw(new('JcException', ["TransformInfoObjectConfigGenerator Output=extension Not Specified"]))], []),
        set(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [l_fileName])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcAbPathData', jm_getInstance, []), f_EXTENSION_SEP)])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_output)])),
        set(l_abPath, new('JcAbPath', [send(l_abPath, jm_toString, []), send(l_stringBuffer, jm_toString, [])])),
        set(fld(this, f_fileAbPath), l_abPath),
        set(fld(this, f_file), scall('JcAbFile', jm_createAbFileFromAbPath, [fld(this, f_fileAbPath)])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("File: "), str(send(fld(this, f_fileAbPath), jm_toString, []))), this, fld(fld(this, f_commonStrings_StoreFileGenerator), f_CONSTRUCTOR)]))], [])]).

    
jmethod('JcStoreFileGenerator', i, jm_process, [l_input],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil), jm_putF, ["Processing", this, fld(fld(this, f_commonStrings_StoreFileGenerator), f_PROCESS)]))], []),
        if(not(send(fld(this, f_file), jm_exists, [])), [
            do(send(fld(this, f_file), jm_createNewFile, []))], []),
        if(send(fld(this, f_file), jm_exists, []), [
            local(l_inputStream, new('JcByteArrayInputStream', [send(l_input, jm_getBytes, [])])),
            do(send(scall('JcFileUtil', jm_getInstance, []), jm_write, [l_inputStream, fld(this, f_file)]))], [
            throw(new('JcException', [cat(str("Could Not Create: "), str(send(fld(this, f_fileAbPath), jm_toString, [])))]))]),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil), jm_putF, ["Processed", this, fld(fld(this, f_commonStrings_StoreFileGenerator), f_PROCESS)]))], []),
        ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))]).

