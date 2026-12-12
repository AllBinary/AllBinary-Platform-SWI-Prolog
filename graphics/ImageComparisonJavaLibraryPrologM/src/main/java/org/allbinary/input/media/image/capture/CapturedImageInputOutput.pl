% Generated Code Do Not Modify

jclass('JcCapturedImageInputOutput', 'JObject', ['JcImageIOInterface'], [f_logUtil = null], [], 'org.allbinary.input.media.image.capture', class).

jmethod('JcCapturedImageInputOutput', s, jclinit, [],
    [nop]).

jmethod('JcCapturedImageInputOutput', s, jnew, [],
    [ret(alloc('JcCapturedImageInputOutput', jinit_JcCapturedImageInputOutput, [], false))]).

jmethod('JcCapturedImageInputOutput', i, jinit_JcCapturedImageInputOutput, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcCapturedImageInputOutput', i, jm_save, [l_frame],
    [nop,
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        local(l_capturedBufferedImageCacheable, send(scall('JcCapturedBufferedImagesCacheSingleton', jm_getInstance, []), jm_get, [l_frame])),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str("Saving: "), str(send(l_capturedBufferedImageCacheable, jm_toString, []))), this, fld(l_commonStrings, f_SAVE)])),
        do(send(this, jm_save, [send(l_capturedBufferedImageCacheable, jm_getBufferedImage, []), l_frame]))]).

    
jmethod('JcCapturedImageInputOutput', i, jm_save, [l_bufferedImage, l_frame],
    [nop,
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        local(l_imageUtil, scall('JcImageUtil', jm_getInstance, [])),
        local(l_filePathStringBuffer, new('JcStringMaker', [])),
        do(send(l_filePathStringBuffer, jm_append, [sf('JcImageOutputData', 'SAVE_PATH')])),
        do(send(l_filePathStringBuffer, jm_append, [scall('JcLongUtil', jm_fillIn, [send(l_frame, jm_toString, [])])])),
        do(send(l_filePathStringBuffer, jm_append, [send(fld(scall('JcMediaDataFactory', jm_getInstance, []), f_JPG), jm_getExtension, [])])),
        local(l_filePath, send(l_filePathStringBuffer, jm_toString, [])),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str(cat(str("Image File Path: "), str(l_filePath))), str(send(l_imageUtil, jm_toString, [l_bufferedImage]))), this, fld(l_commonStrings, f_SAVE)])),
        local(l_imagePersistanceUtil, scall('JcImagePersistanceUtil', jm_getInstance, [])),
        do(send(l_imagePersistanceUtil, jm_saveWithImageIO, [l_filePath, l_bufferedImage]))]).

