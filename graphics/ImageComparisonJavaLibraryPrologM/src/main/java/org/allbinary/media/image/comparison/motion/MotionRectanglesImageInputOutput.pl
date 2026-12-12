% Generated Code Do Not Modify

jclass('JcMotionRectanglesImageInputOutput', 'JObject', ['JcImageIOInterface'], [f_logUtil = null, f_NUMBER_OF_IMAGES = 0], [], 'org.allbinary.media.image.comparison.motion', class).

jmethod('JcMotionRectanglesImageInputOutput', s, jclinit, [],
    [nop]).

    
jmethod('JcMotionRectanglesImageInputOutput', s, jnew, [],
    [ret(alloc('JcMotionRectanglesImageInputOutput', jinit_JcMotionRectanglesImageInputOutput, [], false))]).

jmethod('JcMotionRectanglesImageInputOutput', i, jinit_JcMotionRectanglesImageInputOutput, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_NUMBER_OF_IMAGES), 1)]).

    
jmethod('JcMotionRectanglesImageInputOutput', i, jm_save, [l_frame],
    [nop,
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        local(l_motionRectanglesResultsFrameCacheable, send(scall('JcAllMotionRectanglesResultsCacheSingleton', jm_getInstance, []), jm_get, [l_frame])),
        if(ne(l_motionRectanglesResultsFrameCacheable, null), [
            local(l_motionRectangles, send(l_motionRectanglesResultsFrameCacheable, jm_getMotionRectangles, [])),
            do(send(this, jm_save, [l_motionRectangles, l_frame])),
            set(l_motionRectanglesResultsFrameCacheable, send(scall('JcConsolidatedMotionRectanglesResultsCacheSingleton', jm_getInstance, []), jm_get, [l_frame])),
            set(l_motionRectangles, send(l_motionRectanglesResultsFrameCacheable, jm_getMotionRectangles, [])),
            do(send(this, jm_save, [l_motionRectangles, l_frame])),
            set(l_motionRectanglesResultsFrameCacheable, send(scall('JcConstrainedMotionRectanglesResultsCacheSingleton', jm_getInstance, []), jm_get, [l_frame])),
            set(l_motionRectangles, send(l_motionRectanglesResultsFrameCacheable, jm_getMotionRectangles, [])),
            do(send(this, jm_save, [l_motionRectangles, l_frame]))], [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("No Motion Rectangle Results for Frame: "), str(l_frame)), this, fld(l_commonStrings, f_SAVE)]))])]).

    
jmethod('JcMotionRectanglesImageInputOutput', i, jm_save, [l_motionRectangles, l_frame],
    [nop,
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        local(l_filePathStringBuffer, new('JcStringMaker', [])),
        do(send(l_filePathStringBuffer, jm_append, [sf('JcImageOutputData', 'SAVE_PATH')])),
        do(send(l_filePathStringBuffer, jm_append, [scall('JcLongUtil', jm_fillIn, [send(l_frame, jm_toString, [])])])),
        do(send(l_filePathStringBuffer, jm_append, ["_"])),
        do(send(l_filePathStringBuffer, jm_append, [send(l_motionRectangles, jm_getName, [])])),
        local(l_filePathStringBuffer1, new('JcStringMaker', [])),
        do(send(l_filePathStringBuffer1, jm_append, [send(l_filePathStringBuffer, jm_toString, [])])),
        do(send(l_filePathStringBuffer1, jm_append, ["_1"])),
        do(send(l_filePathStringBuffer1, jm_append, [send(fld(scall('JcMediaDataFactory', jm_getInstance, []), f_JPG), jm_getExtension, [])])),
        local(l_filePathStringBuffer2, new('JcStringMaker', [])),
        do(send(l_filePathStringBuffer2, jm_append, [send(l_filePathStringBuffer, jm_toString, [])])),
        do(send(l_filePathStringBuffer2, jm_append, ["_2"])),
        do(send(l_filePathStringBuffer2, jm_append, [send(fld(scall('JcMediaDataFactory', jm_getInstance, []), f_JPG), jm_getExtension, [])])),
        local(l_filePathStringBuffer3, new('JcStringMaker', [])),
        do(send(l_filePathStringBuffer3, jm_append, [send(l_filePathStringBuffer, jm_toString, [])])),
        do(send(l_filePathStringBuffer3, jm_append, [send(fld(scall('JcMediaDataFactory', jm_getInstance, []), f_JPG), jm_getExtension, [])])),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str("Motion Image File Path 1: "), str(send(l_filePathStringBuffer1, jm_toString, []))), this, fld(l_commonStrings, f_SAVE)])),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str("Motion Image File Path 2: "), str(send(l_filePathStringBuffer2, jm_toString, []))), this, fld(l_commonStrings, f_SAVE)])),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str("Motion Image File Path 2: "), str(send(l_filePathStringBuffer3, jm_toString, []))), this, fld(l_commonStrings, f_SAVE)])),
        local(l_bufferedImageCacheables, newarr([fld(this, f_NUMBER_OF_IMAGES)], null)),
        local(l_imageComparisonInfo, send(l_motionRectangles, jm_getImageComparisonResult, [])),
        local(l_originalBufferedImage, idx(send(l_imageComparisonInfo, jm_getBufferedImages, []), 0)),
        local(l_bufferedImageInfo, scall('JcBufferedImageInfoFactory', jm_getInstance, [fld(l_imageComparisonInfo, f_imageWidth), fld(l_imageComparisonInfo, f_imageHeight), send(l_originalBufferedImage, jm_getType, [])])),
        local(l_poolInterface, scall('JcBufferedImagePoolSingleton', jm_getInstance, [])),
        for([local(l_index, 0)], cmp(lt, l_index, fld(this, f_NUMBER_OF_IMAGES)), [do(pre(l_index, i, 1))], [
            set(idx(l_bufferedImageCacheables, l_index), send(l_poolInterface, jm_remove, [l_bufferedImageInfo]))]),
        do(send(send(idx(l_bufferedImageCacheables, 0), jm_getBufferedImage, []), jm_setData, [send(idx(send(l_imageComparisonInfo, jm_getBufferedImages, []), 1), jm_getData, [])])),
        if(cmp(gt, fld(this, f_NUMBER_OF_IMAGES), 1), [
            do(send(send(idx(l_bufferedImageCacheables, 1), jm_getBufferedImage, []), jm_setData, [send(idx(send(l_imageComparisonInfo, jm_getBufferedImages, []), 1), jm_getData, [])]))], []),
        local(l_bufferedImageGraphicsArray, null),
        set(l_bufferedImageGraphicsArray, newarr([fld(this, f_NUMBER_OF_IMAGES)], null)),
        for([local(l_index, 0)], cmp(lt, l_index, fld(this, f_NUMBER_OF_IMAGES)), [do(pre(l_index, i, 1))], [
            set(idx(l_bufferedImageGraphicsArray, l_index), send(send(idx(l_bufferedImageCacheables, l_index), jm_getBufferedImage, []), jm_getGraphics, []))]),
        local(l_rectangelList, send(l_motionRectangles, jm_getVector, [])),
        local(l_size, send(l_rectangelList, jm_size, [])),
        for([local(l_index2, 0)], cmp(lt, l_index2, l_size), [do(pre(l_index2, i, 1))], [
            local(l_motionRectangle, send(l_rectangelList, jm_get, [l_index2])),
            local(l_rectangle, send(l_motionRectangle, jm_getRectangle, [])),
            for([local(l_index, 0)], cmp(lt, l_index, fld(this, f_NUMBER_OF_IMAGES)), [do(pre(l_index, i, 1))], [
                do(send(idx(l_bufferedImageGraphicsArray, l_index), jm_setColor, [sf('JcColor', 'ORANGE')])),
                do(send(idx(l_bufferedImageGraphicsArray, l_index), jm_drawRect, [fld(l_rectangle, f_x), fld(l_rectangle, f_y), fld(l_rectangle, f_width), fld(l_rectangle, f_height)]))])]),
        local(l_imagePersistanceUtil, scall('JcImagePersistanceUtil', jm_getInstance, [])),
        if(cmp(gt, fld(this, f_NUMBER_OF_IMAGES), 1), [
            do(send(l_imagePersistanceUtil, jm_saveWithImageIO, [send(l_filePathStringBuffer1, jm_toString, []), send(idx(l_bufferedImageCacheables, 1), jm_getBufferedImage, [])]))], []),
        do(send(l_imagePersistanceUtil, jm_saveWithImageIO, [send(l_filePathStringBuffer2, jm_toString, []), send(idx(l_bufferedImageCacheables, 0), jm_getBufferedImage, [])])),
        if(cmp(gt, fld(this, f_NUMBER_OF_IMAGES), 2), [
            do(send(l_imagePersistanceUtil, jm_saveWithImageIO, [send(l_filePathStringBuffer3, jm_toString, []), send(idx(l_bufferedImageCacheables, 2), jm_getBufferedImage, [])]))], [])]).

