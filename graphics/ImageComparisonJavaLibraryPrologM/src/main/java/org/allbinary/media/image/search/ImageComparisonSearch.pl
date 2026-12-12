% Generated Code Do Not Modify

jclass('JcImageComparisonSearch', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_isSameHeight = false, f_isSameWidth = false, f_pixelsThatMatch = 0, f_pixelsIgnored = 0, f_imageHeight = 0, f_imageWidth = 0, f_tolerance = 0, f_nonMatchingPixelVector = null, f_bufferedImages = null, f_matchingPercent = 0.0], [], 'org.allbinary.media.image.search', class).

jmethod('JcImageComparisonSearch', s, jclinit, [],
    [nop]).

    
jmethod('JcImageComparisonSearch', s, jnew, [l_bufferedImage, l_bufferedImage2, l_tolerance],
    [ret(alloc('JcImageComparisonSearch', jinit_JcImageComparisonSearch, [l_bufferedImage, l_bufferedImage2, l_tolerance], false))]).

jmethod('JcImageComparisonSearch', i, jinit_JcImageComparisonSearch, [l_bufferedImage, l_bufferedImage2, l_tolerance],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_matchingPercent), conv(d, neg(i, 1))),
        set(fld(this, f_nonMatchingPixelVector), new('JcBasicArrayListD', [])),
        do(send(this, jm_setBufferedImages, [newarr([2], null)])),
        set(idx(send(this, jm_getBufferedImages, []), 0), l_bufferedImage),
        set(idx(send(this, jm_getBufferedImages, []), 1), l_bufferedImage2),
        set(fld(this, f_imageHeight), send(l_bufferedImage, jm_getHeight, [])),
        set(fld(this, f_imageWidth), send(l_bufferedImage, jm_getWidth, [])),
        if(ne(send(l_bufferedImage, jm_getHeight, []), send(l_bufferedImage2, jm_getHeight, [])), [
            set(fld(this, f_isSameHeight), false),
            if(cmp(gt, fld(this, f_imageHeight), send(l_bufferedImage2, jm_getHeight, [])), [
                set(fld(this, f_imageHeight), send(l_bufferedImage2, jm_getHeight, []))], [])], [
            set(fld(this, f_isSameHeight), true)]),
        if(ne(send(l_bufferedImage, jm_getWidth, []), send(l_bufferedImage2, jm_getWidth, [])), [
            set(fld(this, f_isSameWidth), false),
            if(cmp(gt, fld(this, f_imageWidth), send(l_bufferedImage2, jm_getWidth, [])), [
                set(fld(this, f_imageWidth), send(l_bufferedImage2, jm_getWidth, []))], [])], [
            set(fld(this, f_isSameWidth), true)]),
        if(or(not(fld(this, f_isSameWidth)), not(fld(this, f_isSameHeight))), [
            local(l_imageUtil, scall('JcImageUtil', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_putF, ["Images were not the same size? Most likely a resolution change.", this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("1: "), str(send(l_imageUtil, jm_toString, [l_bufferedImage]))), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("2: "), str(send(l_imageUtil, jm_toString, [l_bufferedImage2]))), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], [])]).

    
jmethod('JcImageComparisonSearch', i, jm_getMatchingPercent, [],
    [nop,
        if(eq(fld(this, f_matchingPercent), conv(d, neg(i, 1))), [
            set(fld(this, f_matchingPercent), bin(d, div, conv(d, fld(this, f_pixelsThatMatch)), conv(d, bin(i, mul, fld(this, f_imageWidth), fld(this, f_imageHeight)))))], []),
        ret(fld(this, f_matchingPercent))]).

    
jmethod('JcImageComparisonSearch', i, jm_add, [l_pixel],
    [nop,
        do(send(fld(this, f_nonMatchingPixelVector), jm_add, [l_pixel]))]).

    
jmethod('JcImageComparisonSearch', i, jm_getNonMatchingPixelVector, [],
    [nop,
        ret(fld(this, f_nonMatchingPixelVector))]).

    
jmethod('JcImageComparisonSearch', i, jm_toString, [],
    [nop,
        ret(cat(str(cat(str(cat(str(cat(str(cat(str(cat(str(cat(str(cat(str("ImageComparisonInfo: "), str(" Number Of Matching Pixels: "))), str(fld(this, f_pixelsThatMatch)))), str(jesc("\\nNumber Of Non-Matching Pixels: ")))), str(send(send(this, jm_getNonMatchingPixelVector, []), jm_size, [])))), str(jesc("\\nNumber Of Pixels Ignored: ")))), str(fld(this, f_pixelsIgnored)))), str(jesc("\\nMatching Percentage: ")))), fstr(send(this, jm_getMatchingPercent, []))))]).

    
jmethod('JcImageComparisonSearch', i, jm_getBufferedImages, [],
    [nop,
        ret(fld(this, f_bufferedImages))]).

    
jmethod('JcImageComparisonSearch', i, jm_setBufferedImages, [l_bufferedImages],
    [nop,
        set(fld(this, f_bufferedImages), l_bufferedImages)]).

    
jmethod('JcImageComparisonSearch', i, jm_getTolerance, [],
    [nop,
        ret(fld(this, f_tolerance))]).

    
jmethod('JcImageComparisonSearch', i, jm_setTolerance, [l_tolerance],
    [nop,
        set(fld(this, f_tolerance), l_tolerance)]).

