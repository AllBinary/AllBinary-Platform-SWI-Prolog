% Generated Code Do Not Modify

jclass('JcImageAnalysis', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.media.image.analysis', class).

jmethod('JcImageAnalysis', s, jclinit, [],
    [nop,
        set(sf('JcImageAnalysis', 'instance'), new('JcImageAnalysis', []))]).

    
jmethod('JcImageAnalysis', s, jm_getInstance, [],
    [nop,
        ret(sf('JcImageAnalysis', 'instance'))]).

    
jmethod('JcImageAnalysis', s, jnew, [],
    [ret(alloc('JcImageAnalysis', jinit_JcImageAnalysis, [], false))]).

jmethod('JcImageAnalysis', i, jinit_JcImageAnalysis, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcImageAnalysis', i, jm_process, [l_bufferedImageArray, l_colorRangeInterface],
    [nop,
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str(fld(scall('JcCommonLabels', jm_getInstance, []), f_START)), str(send(l_colorRangeInterface, jm_toString, []))), this, fld(l_commonStrings, f_PROCESS)])),
        local(l_imageAnalysisResultsArray, newarr([alen(l_bufferedImageArray)], null)),
        for([local(l_index, 0)], cmp(lt, l_index, alen(l_bufferedImageArray)), [do(pre(l_index, i, 1))], [
            set(idx(l_imageAnalysisResultsArray, l_index), scall('JcImageAnalysis', jm_process, [idx(l_bufferedImageArray, l_index), l_colorRangeInterface]))]),
        ret(l_imageAnalysisResultsArray)]).

    
jmethod('JcImageAnalysis', s, jm_process, [l_bufferedImage, l_colorRangeInterface],
    [nop,
        local(l_imageAnalysisResults, new('JcImageAnalysisResults', [])),
        local(l_redTotal, 0),
        local(l_greenTotal, 0),
        local(l_blueTotal, 0),
        for([local(l_indexY, 0)], cmp(lt, l_indexY, send(l_bufferedImage, jm_getHeight, [])), [do(pre(l_indexY, i, 1))], [
            for([local(l_indexX, 0)], cmp(lt, l_indexX, send(l_bufferedImage, jm_getWidth, [])), [do(pre(l_indexX, i, 1))], [
                local(l_keyInteger, send(l_bufferedImage, jm_getRGB, [l_indexX, l_indexY])),
                local(l_colorCacheable, send(scall('JcColorCacheFactory', jm_getInstance, []), jm_get, [l_keyInteger])),
                local(l_color, send(l_colorCacheable, jm_getColor, [])),
                do(scall('JcImageAnalysis', jm_processColorRangeResults, [l_imageAnalysisResults, l_colorRangeInterface, l_color])),
                do(scall('JcImageAnalysis', jm_processImageColorResults, [send(l_imageAnalysisResults, jm_getImageColorResults, []), l_colorRangeInterface, l_color])),
                set(l_redTotal, bin(l, add, l_redTotal, conv(l, send(l_color, jm_getRed, [])))),
                set(l_greenTotal, bin(l, add, l_greenTotal, conv(l, send(l_color, jm_getGreen, [])))),
                set(l_blueTotal, bin(l, add, l_blueTotal, conv(l, send(l_color, jm_getBlue, []))))])]),
        local(l_totalPixels, send(send(l_imageAnalysisResults, jm_getImageColorRangeResults, []), jm_getTotalPixelsChecked, [])),
        local(l_colorAverage, send(send(l_imageAnalysisResults, jm_getImageColorResults, []), jm_getColorAverage, [])),
        do(send(l_colorAverage, jm_setAvgRed, [bin(d, div, conv(d, l_redTotal), conv(d, l_totalPixels))])),
        do(send(l_colorAverage, jm_setAvgGreen, [bin(d, div, conv(d, l_greenTotal), conv(d, l_totalPixels))])),
        do(send(l_colorAverage, jm_setAvgBlue, [bin(d, div, conv(d, l_blueTotal), conv(d, l_totalPixels))])),
        ret(l_imageAnalysisResults)]).

    
jmethod('JcImageAnalysis', s, jm_processColorRangeResults, [l_imageAnalysisResults, l_colorRangeInterface, l_color],
    [nop,
        if(send(l_colorRangeInterface, jm_isInRange, [l_color]), [
            do(send(send(l_imageAnalysisResults, jm_getImageColorRangeResults, []), jm_addMatchingPixelsChecked, []))], []),
        do(send(send(l_imageAnalysisResults, jm_getImageColorRangeResults, []), jm_addTotalPixelsChecked, []))]).

    
jmethod('JcImageAnalysis', s, jm_processImageColorResults, [l_imageColorResults, l_colorRangeInterface, l_color],
    [nop,
        if(cmp(lt, send(l_color, jm_getRed, []), send(send(l_imageColorResults, jm_getColorRange, []), jm_getMinRed, [])), [
            do(send(send(l_imageColorResults, jm_getColorRange, []), jm_setMinRed, [send(l_color, jm_getRed, [])]))], []),
        if(cmp(lt, send(l_color, jm_getGreen, []), send(send(l_imageColorResults, jm_getColorRange, []), jm_getMinGreen, [])), [
            do(send(send(l_imageColorResults, jm_getColorRange, []), jm_setMinGreen, [send(l_color, jm_getGreen, [])]))], []),
        if(cmp(lt, send(l_color, jm_getBlue, []), send(send(l_imageColorResults, jm_getColorRange, []), jm_getMinBlue, [])), [
            do(send(send(l_imageColorResults, jm_getColorRange, []), jm_setMinBlue, [send(l_color, jm_getBlue, [])]))], []),
        if(cmp(gt, send(l_color, jm_getRed, []), send(send(l_imageColorResults, jm_getColorRange, []), jm_getMaxRed, [])), [
            do(send(send(l_imageColorResults, jm_getColorRange, []), jm_setMaxRed, [send(l_color, jm_getRed, [])]))], []),
        if(cmp(gt, send(l_color, jm_getGreen, []), send(send(l_imageColorResults, jm_getColorRange, []), jm_getMaxGreen, [])), [
            do(send(send(l_imageColorResults, jm_getColorRange, []), jm_setMaxGreen, [send(l_color, jm_getGreen, [])]))], []),
        if(cmp(gt, send(l_color, jm_getBlue, []), send(send(l_imageColorResults, jm_getColorRange, []), jm_getMaxBlue, [])), [
            do(send(send(l_imageColorResults, jm_getColorRange, []), jm_setMaxBlue, [send(l_color, jm_getBlue, [])]))], [])]).

