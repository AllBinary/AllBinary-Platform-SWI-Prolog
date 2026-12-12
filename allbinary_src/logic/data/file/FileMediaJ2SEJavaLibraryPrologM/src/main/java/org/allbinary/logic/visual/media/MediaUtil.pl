% Generated Code Do Not Modify

jclass('JcMediaUtil', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.logic.visual.media', class).

jmethod('JcMediaUtil', s, jclinit, [],
    [nop,
        set(sf('JcMediaUtil', 'instance'), new('JcMediaUtil', []))]).

    
jmethod('JcMediaUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcMediaUtil', 'instance'))]).

    
jmethod('JcMediaUtil', s, jnew, [],
    [ret(alloc('JcMediaUtil', jinit_JcMediaUtil, [], false))]).

jmethod('JcMediaUtil', i, jinit_JcMediaUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcMediaUtil', i, jm_saveImageFile, [l_originalImageFile, l_newImageFileName, l_category, l_mediaData, l_newWidth, l_newHeight],
    [nop,
        if(or(eq(l_originalImageFile, null), not(send(l_originalImageFile, jm_isFile, []))), [
            throw(new('JcException', ["Original Image File Does Not Exist."]))], []),
        local(l_bufferedImage, scall('JcImageIOUtil', jm_read, [l_originalImageFile])),
        if(eq(l_bufferedImage, null), [
            throw(new('JcException', ["Unable to find ImageReader for this file."]))], []),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            local(l_hashMap, send(this, jm_getImageBufferPropertyHashMap, [l_bufferedImage])),
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Image Properties: "), str(send(l_hashMap, jm_toString, []))), this, "saveImageFile()"]))], []),
        local(l_imageFile, scall('JcAbFile', jm_createAbFile, [cat(str(l_category), str(l_newImageFileName))])),
        do(send(l_imageFile, jm_createNewFile, [])),
        local(l_imageUtil, scall('JcImageUtil', jm_getInstance, [])),
        local(l_newBufferedImage, send(l_imageUtil, jm_createBufferedImageForSave, [l_bufferedImage, l_newWidth, l_newHeight])),
        local(l_isWritten, scall('JcImageIOUtil', jm_write, [l_newBufferedImage, send(l_mediaData, jm_getName, []), l_imageFile])),
        if(not(l_isWritten), [
            throw(new('JcException', ["Unable to write."]))], []),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            local(l_commonLabels, scall('JcCommonLabels', jm_getInstance, [])),
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, ["Get Path: "])),
            do(send(l_stringBuffer, jm_append, [send(l_originalImageFile, jm_getPath, [])])),
            do(send(l_stringBuffer, jm_append, [jesc("\\nNewImageFileName: ")])),
            do(send(l_stringBuffer, jm_append, [l_newImageFileName])),
            do(send(l_stringBuffer, jm_append, [jesc("\\nCategory: ")])),
            do(send(l_stringBuffer, jm_append, [l_category])),
            do(send(l_stringBuffer, jm_append, [jesc("\\nSave File Type: ")])),
            do(send(l_stringBuffer, jm_append, [send(l_mediaData, jm_getName, [])])),
            do(send(send(l_stringBuffer, jm_append, [jesc("\\nNew")]), jm_append, [fld(l_commonLabels, f_WIDTH_LABEL)])),
            do(send(l_stringBuffer, jm_appendint, [l_newWidth])),
            do(send(send(l_stringBuffer, jm_append, [jesc("\\nNew")]), jm_append, [fld(l_commonLabels, f_HEIGHT_LABEL)])),
            do(send(l_stringBuffer, jm_appendint, [l_newHeight])),
            do(send(l_stringBuffer, jm_append, [jesc("\\nFile Length: ")])),
            do(send(l_stringBuffer, jm_appendlong, [conv(l, send(l_originalImageFile, jm_length, []))])),
            do(send(l_stringBuffer, jm_append, [jesc("\\nNew File Length: ")])),
            do(send(l_stringBuffer, jm_appendlong, [conv(l, send(l_imageFile, jm_length, []))])),
            do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "saveImageFile()"]))], [])]).

    
jmethod('JcMediaUtil', s, jm_getImageBufferPropertyHashMap, [l_bufferedImage],
    [nop,
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        local(l_propertyStringArray, send(l_bufferedImage, jm_getPropertyNames, [])),
        if(ne(l_propertyStringArray, null), [
            for([local(l_index, 0)], cmp(lt, l_index, alen(l_propertyStringArray)), [do(pre(l_index, i, 1))], [
                local(l_propertyObject, send(l_bufferedImage, jm_getProperty, [idx(l_propertyStringArray, l_index)])),
                do(send(l_hashMap, jm_put, [idx(l_propertyStringArray, l_index), send(l_propertyObject, jm_toString, [])]))])], []),
        ret(l_hashMap)]).

