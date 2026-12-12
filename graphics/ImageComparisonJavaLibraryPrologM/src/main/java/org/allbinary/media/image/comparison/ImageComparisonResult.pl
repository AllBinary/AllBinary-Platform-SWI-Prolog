% Generated Code Do Not Modify

jclass('JcImageComparisonResult', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_bufferedImages = null, f_name = null, f_isSameHeight = false, f_isSameWidth = false, f_imageHeight = 0, f_imageWidth = 0, f_nonMatchingPixelVector = null, f_frameOne = null, f_frameTwo = null, f_pixelsThatMatch = 0, f_pixelsIgnored = 0, f_tolerance = 0, f_matchingPercent = 0.0], [], 'org.allbinary.media.image.comparison', class).

jmethod('JcImageComparisonResult', s, jclinit, [],
    [nop]).

    
jmethod('JcImageComparisonResult', s, jnew, [l_name, l_bufferedImage, l_bufferedImage2, l_frameOne, l_frameTwo, l_tolerance],
    [ret(alloc('JcImageComparisonResult', jinit_JcImageComparisonResult, [l_name, l_bufferedImage, l_bufferedImage2, l_frameOne, l_frameTwo, l_tolerance], false))]).

jmethod('JcImageComparisonResult', i, jinit_JcImageComparisonResult, [l_name, l_bufferedImage, l_bufferedImage2, l_frameOne, l_frameTwo, l_tolerance],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_bufferedImages), newarr([2], null)),
        set(fld(this, f_matchingPercent), conv(d, neg(i, 1))),
        set(fld(this, f_name), l_name),
        set(fld(this, f_nonMatchingPixelVector), new('JcBasicArrayListD', [])),
        set(idx(fld(this, f_bufferedImages), 0), l_bufferedImage),
        set(idx(fld(this, f_bufferedImages), 1), l_bufferedImage2),
        set(fld(this, f_frameOne), l_frameOne),
        set(fld(this, f_frameTwo), l_frameTwo),
        do(send(this, jm_setTolerance, [0])),
        local(l_imageHeight, send(l_bufferedImage, jm_getHeight, [])),
        local(l_imageWidth, send(l_bufferedImage, jm_getWidth, [])),
        if(ne(send(l_bufferedImage, jm_getHeight, []), send(l_bufferedImage2, jm_getHeight, [])), [
            set(fld(this, f_isSameHeight), false),
            if(cmp(gt, l_imageHeight, send(l_bufferedImage2, jm_getHeight, [])), [
                set(l_imageHeight, send(l_bufferedImage2, jm_getHeight, []))], [])], [
            set(fld(this, f_isSameHeight), true)]),
        if(ne(send(l_bufferedImage, jm_getWidth, []), send(l_bufferedImage2, jm_getWidth, [])), [
            set(fld(this, f_isSameWidth), false),
            if(cmp(gt, l_imageWidth, send(l_bufferedImage2, jm_getWidth, [])), [
                set(l_imageWidth, send(l_bufferedImage2, jm_getWidth, []))], [])], [
            set(fld(this, f_isSameWidth), true)]),
        set(fld(this, f_imageWidth), l_imageWidth),
        set(fld(this, f_imageHeight), l_imageHeight),
        if(or(not(fld(this, f_isSameWidth)), not(fld(this, f_isSameHeight))), [
            local(l_imageUtil, scall('JcImageUtil', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_putF, ["Images were not the same size? Most likely a resolution change.", this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("1: "), str(send(l_imageUtil, jm_toString, [l_bufferedImage]))), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("2: "), str(send(l_imageUtil, jm_toString, [l_bufferedImage2]))), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], [])]).

    
jmethod('JcImageComparisonResult', i, jm_getMatchingPercent, [],
    [nop,
        if(eq(fld(this, f_matchingPercent), conv(d, neg(i, 1))), [
            set(fld(this, f_matchingPercent), bin(d, div, conv(d, fld(this, f_pixelsThatMatch)), conv(d, bin(i, mul, fld(this, f_imageWidth), fld(this, f_imageHeight)))))], []),
        ret(fld(this, f_matchingPercent))]).

    
jmethod('JcImageComparisonResult', i, jm_add, [l_pixel],
    [nop,
        do(send(fld(this, f_nonMatchingPixelVector), jm_add, [l_pixel]))]).

    
jmethod('JcImageComparisonResult', i, jm_getNonMatchingPixelVector, [],
    [nop,
        ret(fld(this, f_nonMatchingPixelVector))]).

    
jmethod('JcImageComparisonResult', i, jm_toString, [],
    [nop,
        ret(send(send(send(send(send(send(send(send(send(send(send(new('JcStringMaker', []), jm_append, ["ImageComparisonInfo: "]), jm_append, [fld(this, f_name)]), jm_append, [" Number Of Matching Pixels: "]), jm_appendint, [fld(this, f_pixelsThatMatch)]), jm_append, [jesc("\\nNumber Of Non-Matching Pixels: ")]), jm_appendint, [send(send(this, jm_getNonMatchingPixelVector, []), jm_size, [])]), jm_append, [jesc("\\nNumber Of Pixels Ignored: ")]), jm_appendint, [fld(this, f_pixelsIgnored)]), jm_append, [jesc("\\nMatching Percentage: ")]), jm_appendfloat, [send(this, jm_getMatchingPercent, [])]), jm_toString, []))]).

    
jmethod('JcImageComparisonResult', i, jm_getBufferedImages, [],
    [nop,
        ret(fld(this, f_bufferedImages))]).

    
jmethod('JcImageComparisonResult', i, jm_getTolerance, [],
    [nop,
        ret(fld(this, f_tolerance))]).

    
jmethod('JcImageComparisonResult', i, jm_setTolerance, [l_tolerance],
    [nop,
        set(fld(this, f_tolerance), l_tolerance)]).

    
jmethod('JcImageComparisonResult', i, jm_getFrameOne, [],
    [nop,
        ret(fld(this, f_frameOne))]).

    
jmethod('JcImageComparisonResult', i, jm_getFrameTwo, [],
    [nop,
        ret(fld(this, f_frameTwo))]).

