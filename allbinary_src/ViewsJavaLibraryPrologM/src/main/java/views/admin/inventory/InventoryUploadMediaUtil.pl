% Generated Code Do Not Modify

jclass('JcInventoryUploadMediaUtil', 'JObject', [], [f_logUtil = null, f_mediaUtil = null, f_LARGEWIDTH = 0, f_LARGEHEIGHT = 0, f_MEDIUMWIDTH = 0, f_MEDIUMHEIGHT = 0, f_SMALLWIDTH = 0, f_SMALLHEIGHT = 0, f_SMALL = null, f_MEDIUM = null, f_LARGE = null, f_storeFrontInterface = null, f_itemInterface = null], [], 'views.admin.inventory', class).

jmethod('JcInventoryUploadMediaUtil', s, jclinit, [],
    [nop]).

    
jmethod('JcInventoryUploadMediaUtil', s, jnew, [l_storeFrontInterface, l_itemInterface],
    [ret(alloc('JcInventoryUploadMediaUtil', jinit_JcInventoryUploadMediaUtil, [l_storeFrontInterface, l_itemInterface], false))]).

jmethod('JcInventoryUploadMediaUtil', i, jinit_JcInventoryUploadMediaUtil, [l_storeFrontInterface, l_itemInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_mediaUtil), scall('JcMediaUtil', jm_getInstance, [])),
        set(fld(this, f_LARGEWIDTH), 1024),
        set(fld(this, f_LARGEHEIGHT), 1024),
        set(fld(this, f_MEDIUMWIDTH), 256),
        set(fld(this, f_MEDIUMHEIGHT), 256),
        set(fld(this, f_SMALLWIDTH), 128),
        set(fld(this, f_SMALLHEIGHT), 128),
        set(fld(this, f_SMALL), "Small"),
        set(fld(this, f_MEDIUM), "Medium"),
        set(fld(this, f_LARGE), "Large"),
        set(fld(this, f_storeFrontInterface), l_storeFrontInterface),
        set(fld(this, f_itemInterface), l_itemInterface)]).

    
jmethod('JcInventoryUploadMediaUtil', i, jm_saveFiles, [l_byteArray, l_fileName, l_mediaData],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_CATEGORY)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Start FileName: "), str(l_fileName)), this, "saveFiles()"]))], []),
        if(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [l_fileName]), [
            throw(new('JcException', ["Image File Name Was Null"]))], []),
        local(l_fileUtil, scall('JcFileUtil', jm_getInstance, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [scall('JcURLGLOBALS', jm_getWebappPath, [])])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_storeFrontInterface), jm_getCurrentHostNamePath, [])])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_itemInterface), jm_getCategory, [])])),
        local(l_fullPath, send(l_stringBuffer, jm_toString, [])),
        local(l_imageDirectoryFile, scall('JcAbFile', jm_createAbFile, [l_fullPath])),
        if(not(send(l_imageDirectoryFile, jm_isDirectory, [])), [
            throw(new('JcException', ["Unable to save file to non existant directory"]))], []),
        do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
        do(send(l_stringBuffer, jm_append, [l_fullPath])),
        do(send(l_stringBuffer, jm_append, [l_fileName])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcAbPathData', jm_getInstance, []), f_EXTENSION_SEP)])),
        do(send(l_stringBuffer, jm_append, [send(l_mediaData, jm_getName, [])])),
        local(l_originalImageFile, scall('JcAbFile', jm_createAbFile, [send(l_stringBuffer, jm_toString, [])])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_CATEGORY)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Saving Original Image: "), str(l_originalImageFile)), this, "saveFiles()"]))], []),
        do(send(l_originalImageFile, jm_createNewFile, [])),
        do(send(l_fileUtil, jm_write, [new('JcByteArrayInputStream', [l_byteArray]), l_originalImageFile])),
        local(l_uploadMedia, scall('JcUploadMediaSingleton', jm_getInstance, [])),
        local(l_isMediaSupported, or(send(l_uploadMedia, jm_isWriterSupported, [send(l_mediaData, jm_getName, [])]), send(l_uploadMedia, jm_isReaderSupported, [send(l_mediaData, jm_getName, [])]))),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_CATEGORY)]), [
            do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
            do(send(l_stringBuffer, jm_append, ["Is Image Type: "])),
            do(send(l_stringBuffer, jm_append, [send(l_mediaData, jm_getName, [])])),
            do(send(l_stringBuffer, jm_append, [" supported: "])),
            do(send(l_stringBuffer, jm_appendboolean, [l_isMediaSupported])),
            do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "saveFiles()"]))], []),
        local(l_defaultMediaData, scall('JcMediaData', jm_getDefault, [])),
        do(send(this, jm_setFileNames, [l_fileName])),
        if(l_isMediaSupported, [
            local(l_isMediaResizable, send(l_uploadMedia, jm_isWriterMedia, [send(l_mediaData, jm_getName, []), fld(scall('JcMediaTypeData', jm_getInstance, []), f_RESIZABLE_MEDIA)])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_CATEGORY)]), [
                do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
                do(send(l_stringBuffer, jm_append, ["Is "])),
                do(send(l_stringBuffer, jm_append, [send(l_mediaData, jm_toString, [])])),
                do(send(l_stringBuffer, jm_append, [" Image Resize Supported:"])),
                do(send(l_stringBuffer, jm_appendboolean, [send(l_uploadMedia, jm_isSupported, [send(l_mediaData, jm_getName, [])])])),
                do(send(l_stringBuffer, jm_append, [" WriterMedia: "])),
                do(send(l_stringBuffer, jm_appendboolean, [l_isMediaResizable])),
                do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "saveFiles()"]))], []),
            if(l_isMediaResizable, [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_CATEGORY)]), [
                    do(send(fld(this, f_logUtil), jm_putF, [cat(str("Saving Small Image: "), str(send(fld(this, f_itemInterface), jm_getSmallImage, []))), this, "saveFiles()"]))], []),
                do(send(fld(this, f_mediaUtil), jm_saveImageFile, [l_originalImageFile, send(fld(this, f_itemInterface), jm_getSmallImage, []), l_fullPath, l_mediaData, fld(this, f_SMALLWIDTH), fld(this, f_SMALLHEIGHT)])),
                do(send(fld(this, f_mediaUtil), jm_saveImageFile, [l_originalImageFile, send(fld(this, f_itemInterface), jm_getMediumImage, []), l_fullPath, l_mediaData, fld(this, f_MEDIUMWIDTH), fld(this, f_MEDIUMHEIGHT)])),
                do(send(fld(this, f_mediaUtil), jm_saveImageFile, [l_originalImageFile, send(fld(this, f_itemInterface), jm_getLargeImage, []), l_fullPath, l_mediaData, fld(this, f_LARGEWIDTH), fld(this, f_LARGEHEIGHT)]))], [
                local(l_isConvertable, send(l_mediaData, jm_isConvertableTo, [l_defaultMediaData])),
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_CATEGORY)]), [
                    do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
                    do(send(l_stringBuffer, jm_append, ["Converting: "])),
                    do(send(l_stringBuffer, jm_append, [send(l_defaultMediaData, jm_getName, [])])),
                    do(send(l_stringBuffer, jm_append, [" into "])),
                    do(send(l_stringBuffer, jm_append, [send(l_mediaData, jm_getName, [])])),
                    do(send(l_stringBuffer, jm_append, [" if Convertable is it: "])),
                    do(send(l_stringBuffer, jm_appendboolean, [l_isConvertable])),
                    do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "saveFiles()"]))], []),
                if(l_isConvertable, [
                    if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_CATEGORY)]), [
                        do(send(fld(this, f_logUtil), jm_putF, [cat(str("Saving Small Image: "), str(send(fld(this, f_itemInterface), jm_getSmallImage, []))), this, "saveFiles()"]))], []),
                    do(send(fld(this, f_mediaUtil), jm_saveImageFile, [l_originalImageFile, send(fld(this, f_itemInterface), jm_getSmallImage, []), l_fullPath, l_defaultMediaData, fld(this, f_SMALLWIDTH), fld(this, f_SMALLHEIGHT)])),
                    do(send(fld(this, f_mediaUtil), jm_saveImageFile, [l_originalImageFile, send(fld(this, f_itemInterface), jm_getMediumImage, []), l_fullPath, l_defaultMediaData, fld(this, f_MEDIUMWIDTH), fld(this, f_MEDIUMHEIGHT)])),
                    do(send(fld(this, f_mediaUtil), jm_saveImageFile, [l_originalImageFile, send(fld(this, f_itemInterface), jm_getLargeImage, []), l_fullPath, l_defaultMediaData, fld(this, f_LARGEWIDTH), fld(this, f_LARGEHEIGHT)]))], [
                    local(l_smallImageFile, scall('JcAbFile', jm_createAbFile, [send(fld(this, f_itemInterface), jm_getSmallImage, [])])),
                    do(send(l_smallImageFile, jm_createNewFile, [])),
                    do(send(l_fileUtil, jm_write, [new('JcByteArrayInputStream', [l_byteArray]), l_smallImageFile])),
                    local(l_mediumImageFile, scall('JcAbFile', jm_createAbFile, [send(fld(this, f_itemInterface), jm_getMediumImage, [])])),
                    do(send(l_smallImageFile, jm_createNewFile, [])),
                    do(send(l_fileUtil, jm_write, [new('JcByteArrayInputStream', [l_byteArray]), l_mediumImageFile])),
                    local(l_largeImageFile, scall('JcAbFile', jm_createAbFile, [send(fld(this, f_itemInterface), jm_getSmallImage, [])])),
                    do(send(l_largeImageFile, jm_createNewFile, [])),
                    do(send(l_fileUtil, jm_write, [new('JcByteArrayInputStream', [l_byteArray]), l_largeImageFile]))])])], []),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_CATEGORY)]), [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_putF, [fld(l_commonStrings, f_END), this, "saveFiles()"]))], []),
        ret(fld(this, f_itemInterface))]).

    
jmethod('JcInventoryUploadMediaUtil', i, jm_setFileNames, [l_fileName],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_itemInterface), jm_getId, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcAbPathData', jm_getInstance, []), f_EXTENSION_SEP)])),
        do(send(l_stringBuffer, jm_append, [send(scall('JcMediaData', jm_getDefault, []), jm_getName, [])])),
        local(l_END, send(l_stringBuffer, jm_toString, [])),
        do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
        do(send(l_stringBuffer, jm_append, [l_fileName])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_SMALL)])),
        do(send(l_stringBuffer, jm_append, [l_END])),
        local(l_newImageFileName, send(l_stringBuffer, jm_toString, [])),
        do(send(fld(this, f_itemInterface), jm_setSmallImage, [l_newImageFileName])),
        do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
        do(send(l_stringBuffer, jm_append, [l_fileName])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_MEDIUM)])),
        do(send(l_stringBuffer, jm_append, [l_END])),
        set(l_newImageFileName, send(l_stringBuffer, jm_toString, [])),
        do(send(fld(this, f_itemInterface), jm_setMediumImage, [l_newImageFileName])),
        do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
        do(send(l_stringBuffer, jm_append, [l_fileName])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_LARGE)])),
        do(send(l_stringBuffer, jm_append, [l_END])),
        set(l_newImageFileName, send(l_stringBuffer, jm_toString, [])),
        do(send(fld(this, f_itemInterface), jm_setLargeImage, [l_newImageFileName]))]).

