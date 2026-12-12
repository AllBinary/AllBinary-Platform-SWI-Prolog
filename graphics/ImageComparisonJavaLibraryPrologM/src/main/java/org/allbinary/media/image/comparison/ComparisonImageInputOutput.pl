% Generated Code Do Not Modify

jclass('JcComparisonImageInputOutput', 'JObject', ['JcImageIOInterface'], [f_logUtil = null], ['ROOT_NAME' = null], 'org.allbinary.media.image.comparison', class).

jmethod('JcComparisonImageInputOutput', s, jclinit, [],
    [nop,
        set(sf('JcComparisonImageInputOutput', 'ROOT_NAME'), "_Changed_")]).

    
jmethod('JcComparisonImageInputOutput', s, jnew, [],
    [ret(alloc('JcComparisonImageInputOutput', jinit_JcComparisonImageInputOutput, [], false))]).

jmethod('JcComparisonImageInputOutput', i, jinit_JcComparisonImageInputOutput, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcComparisonImageInputOutput', i, jm_save, [l_frame],
    [nop,
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        if(cmp(gt, l_frame, 0), [
            local(l_imageComparisonResultFrameCacheable, send(scall('JcImageComparisonResultCacheSingleton', jm_getInstance, []), jm_get, [l_frame])),
            if(ne(l_imageComparisonResultFrameCacheable, null), [
                local(l_imageComparisonResult, send(l_imageComparisonResultFrameCacheable, jm_getImageComparisonResult, [])),
                do(send(this, jm_save, [l_imageComparisonResult, send(l_imageComparisonResultFrameCacheable, jm_getFrame, [])]))], [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Comparison Results Not Available for Output: "), str(l_frame)), this, fld(l_commonStrings, f_SAVE)]))])], [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("No Comparison Results: for first frame: "), str(l_frame)), this, fld(l_commonStrings, f_SAVE)]))])]).

    
jmethod('JcComparisonImageInputOutput', i, jm_save, [l_imageComparisonResult, l_frame],
    [nop,
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        local(l_filePathStringBuffer, new('JcStringMaker', [])),
        do(send(l_filePathStringBuffer, jm_append, [sf('JcImageOutputData', 'SAVE_PATH')])),
        do(send(l_filePathStringBuffer, jm_append, [scall('JcLongUtil', jm_fillIn, [send(l_frame, jm_toString, [])])])),
        do(send(l_filePathStringBuffer, jm_append, [sf('JcComparisonImageInputOutput', 'ROOT_NAME')])),
        local(l_filePathStringBuffer1, new('JcStringMaker', [])),
        do(send(l_filePathStringBuffer1, jm_append, [send(l_filePathStringBuffer, jm_toString, [])])),
        do(send(l_filePathStringBuffer1, jm_append, ["_1"])),
        do(send(l_filePathStringBuffer1, jm_append, [send(fld(scall('JcMediaDataFactory', jm_getInstance, []), f_JPG), jm_getExtension, [])])),
        local(l_filePath1, send(l_filePathStringBuffer1, jm_toString, [])),
        local(l_filePathStringBuffer2, new('JcStringMaker', [])),
        do(send(l_filePathStringBuffer2, jm_append, [send(l_filePathStringBuffer, jm_toString, [])])),
        do(send(l_filePathStringBuffer2, jm_append, ["_2"])),
        do(send(l_filePathStringBuffer2, jm_append, [send(fld(scall('JcMediaDataFactory', jm_getInstance, []), f_JPG), jm_getExtension, [])])),
        local(l_filePath2, send(l_filePathStringBuffer2, jm_toString, [])),
        local(l_bufferedImageCacheables, scall('JcChangedPixelsUtil', jm_generateBufferedImageChacheables, [l_imageComparisonResult])),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str("Comparison Image File Path 1: "), str(l_filePath1)), this, fld(l_commonStrings, f_SAVE)])),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str("Comparison Image File Path 2: "), str(l_filePath2)), this, fld(l_commonStrings, f_SAVE)])),
        local(l_bufferedImageArray, newarr([2], null)),
        set(idx(l_bufferedImageArray, 0), send(idx(l_bufferedImageCacheables, 0), jm_getBufferedImage, [])),
        set(idx(l_bufferedImageArray, 1), send(idx(l_bufferedImageCacheables, 1), jm_getBufferedImage, [])),
        local(l_imagePersistanceUtil, scall('JcImagePersistanceUtil', jm_getInstance, [])),
        do(send(l_imagePersistanceUtil, jm_saveWithImageIO, [l_filePath1, idx(l_bufferedImageArray, 0)])),
        do(send(l_imagePersistanceUtil, jm_saveWithImageIO, [l_filePath2, idx(l_bufferedImageArray, 1)]))]).

