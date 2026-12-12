% Generated Code Do Not Modify

jclass('JcUploadMediaSingleton', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_readerFileTypesHashMap = null, f_writerFileTypesHashMap = null], ['uploadMedia' = null], 'org.allbinary.logic.communication.http.file.upload.media', class).

jmethod('JcUploadMediaSingleton', s, jclinit, [],
    [nop]).

    
jmethod('JcUploadMediaSingleton', s, jnew, [],
    [ret(alloc('JcUploadMediaSingleton', jinit_JcUploadMediaSingleton, [], false))]).

jmethod('JcUploadMediaSingleton', i, jinit_JcUploadMediaSingleton, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_readerFileTypesHashMap), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        set(fld(this, f_writerFileTypesHashMap), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        local(l_hashMap, scall('JcMediaData', jm_toHashMap, [])),
        local(l_set, send(l_hashMap, jm_keySet, [])),
        local(l_mediaDataNameArray, send(l_set, jm_toArray, [])),
        local(l_size, alen(l_mediaDataNameArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_mediaDataName, idx(l_mediaDataNameArray, l_index)),
            local(l_mediaData, send(l_hashMap, jm_get, [l_mediaDataName])),
            do(send(fld(this, f_readerFileTypesHashMap), jm_put, [send(l_mediaData, jm_getName, []), send(l_mediaData, jm_getType, [])]))]),
        local(l_mediaIOUtil, scall('JcMediaIOUtil', jm_getInstance, [])),
        local(l_RESIZABLE_MEDIA, fld(scall('JcMediaTypeData', jm_getInstance, []), f_RESIZABLE_MEDIA)),
        local(l_readerFileTypes, send(l_mediaIOUtil, jm_getReaderFormatNames, [])),
        for([local(l_index, 0)], cmp(lt, l_index, alen(l_readerFileTypes)), [do(pre(l_index, i, 1))], [
            do(send(fld(this, f_readerFileTypesHashMap), jm_put, [idx(l_readerFileTypes, l_index), l_RESIZABLE_MEDIA]))]),
        local(l_writerFileTypes, send(l_mediaIOUtil, jm_getWriterFormatNames, [])),
        for([local(l_index, 0)], cmp(lt, l_index, alen(l_writerFileTypes)), [do(pre(l_index, i, 1))], [
            do(send(fld(this, f_writerFileTypesHashMap), jm_put, [idx(l_writerFileTypes, l_index), l_RESIZABLE_MEDIA]))]),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTPREQUEST)]), [
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, ["Supported Media Readers: "])),
            do(send(l_stringBuffer, jm_append, [send(fld(this, f_readerFileTypesHashMap), jm_toString, [])])),
            do(send(l_stringBuffer, jm_append, [" Writers: "])),
            do(send(l_stringBuffer, jm_append, [send(fld(this, f_writerFileTypesHashMap), jm_toString, [])])),
            do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], [])]).

    
jmethod('JcUploadMediaSingleton', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcUploadMediaSingleton', 'uploadMedia'), null), [
            set(sf('JcUploadMediaSingleton', 'uploadMedia'), new('JcUploadMediaSingleton', []))], []),
        ret(sf('JcUploadMediaSingleton', 'uploadMedia'))]).

    
jmethod('JcUploadMediaSingleton', i, jm_isReaderSupported, [l_mediaFileType],
    [nop,
        ret(send(fld(this, f_readerFileTypesHashMap), jm_containsKey, [l_mediaFileType]))]).

    
jmethod('JcUploadMediaSingleton', i, jm_isWriterSupported, [l_mediaFileType],
    [nop,
        ret(send(fld(this, f_readerFileTypesHashMap), jm_containsKey, [l_mediaFileType]))]).

    
jmethod('JcUploadMediaSingleton', i, jm_isSupported, [l_mediaFileType],
    [nop,
        ret(and(send(this, jm_isReaderSupported, [l_mediaFileType]), send(this, jm_isWriterSupported, [l_mediaFileType])))]).

    
jmethod('JcUploadMediaSingleton', i, jm_isMedia, [l_mediaFileType, l_aMediaType],
    [nop,
        ret(and(send(this, jm_isReaderMedia, [l_mediaFileType, l_aMediaType]), send(this, jm_isWriterMedia, [l_mediaFileType, l_aMediaType])))]).

    
jmethod('JcUploadMediaSingleton', i, jm_isReaderMedia, [l_mediaFileType, l_aMediaType],
    [nop,
        ret(send(this, jm_isMedia, [l_mediaFileType, l_aMediaType, fld(this, f_readerFileTypesHashMap)]))]).

    
jmethod('JcUploadMediaSingleton', i, jm_isWriterMedia, [l_mediaFileType, l_aMediaType],
    [nop,
        ret(send(this, jm_isMedia, [l_mediaFileType, l_aMediaType, fld(this, f_writerFileTypesHashMap)]))]).

    
jmethod('JcUploadMediaSingleton', i, jm_isMedia, [l_mediaFileType, l_aMediaType, l_hashMap],
    [nop,
        if(send(l_hashMap, jm_containsKey, [l_mediaFileType]), [
            local(l_mediaType, send(l_hashMap, jm_get, [l_mediaFileType])),
            if(eq(send(l_mediaType, jm_compareTo, [l_aMediaType]), 0), [
                ret(true)], [
                ret(false)])], [
            ret(false)])]).

