% Generated Code Do Not Modify

jclass('JcImageComparator', 'JObject', [], [f_imageComparatorConstraintsInterface = null], [], 'org.allbinary.media.image.comparison', class).

jmethod('JcImageComparator', s, jclinit, [],
    [nop]).

    
jmethod('JcImageComparator', s, jnew, [l_imageComparatorConstraintsInterface],
    [ret(alloc('JcImageComparator', jinit_JcImageComparator, [l_imageComparatorConstraintsInterface], false))]).

jmethod('JcImageComparator', i, jinit_JcImageComparator, [l_imageComparatorConstraintsInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_imageComparatorConstraintsInterface), l_imageComparatorConstraintsInterface)]).

    
jmethod('JcImageComparator', i, jm_process, [l_imageComparisonInfo, l_point],
    [nop,
        local(l_isCollsionWithAvoidRectangles, send(fld(this, f_imageComparatorConstraintsInterface), jm_isCollisionWithAvoidRectangles, [l_point])),
        if(not(l_isCollsionWithAvoidRectangles), [
            local(l_rgb1, send(idx(send(l_imageComparisonInfo, jm_getBufferedImages, []), 0), jm_getRGB, [send(l_point, jm_getX, []), send(l_point, jm_getY, [])])),
            local(l_rgb2, send(idx(send(l_imageComparisonInfo, jm_getBufferedImages, []), 1), jm_getRGB, [send(l_point, jm_getX, []), send(l_point, jm_getY, [])])),
            local(l_automaticCacheInterface, scall('JcColorCacheFactory', jm_getInstance, [])),
            local(l_colorInteger, l_rgb1),
            local(l_colorCacheable, send(l_automaticCacheInterface, jm_get, [l_colorInteger])),
            local(l_color, send(l_colorCacheable, jm_getColor, [])),
            local(l_colorInteger2, l_rgb2),
            local(l_colorCacheable2, send(l_automaticCacheInterface, jm_get, [l_colorInteger])),
            local(l_color2, send(l_colorCacheable, jm_getColor, [])),
            if(or(send(fld(this, f_imageComparatorConstraintsInterface), jm_isColorAllowed, [0, l_point, l_color]), send(fld(this, f_imageComparatorConstraintsInterface), jm_isColorAllowed, [1, l_point, l_color2])), [
                if(cmp(le, rt(math_abs, [bin(i, sub, l_rgb1, l_rgb2)]), send(l_imageComparisonInfo, jm_getTolerance, [])), [
                    do(pre(fld(l_imageComparisonInfo, f_pixelsThatMatch), i, 1))], [
                    do(send(l_imageComparisonInfo, jm_add, [scall('JcPixelDeltaFactory', jm_getInstance, [send(l_point, jm_getX, []), send(l_point, jm_getY, []), l_rgb1, l_rgb2])]))])], [])], [
            do(pre(fld(l_imageComparisonInfo, f_pixelsIgnored), i, 1))])]).

    
jmethod('JcImageComparator', i, jm_compare, [l_bufferedImage1, l_bufferedImage2, l_frameOne, l_frameTwo, l_tolerance],
    [nop,
        ret(send(this, jm_compare, [l_bufferedImage1, l_bufferedImage2, l_frameOne, l_frameTwo, l_tolerance, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]))]).

    
jmethod('JcImageComparator', i, jm_compare, [l_bufferedImage1, l_bufferedImage2, l_frameOne, l_frameTwo, l_tolerance, l_name],
    [nop,
        if(or(eq(l_bufferedImage1, null), eq(l_bufferedImage2, null)), [
            throw(new('JcException', ["Input images must not be null."]))], []),
        local(l_imageComparisonInfo, new('JcImageComparisonResult', [l_name, l_bufferedImage1, l_bufferedImage2, l_frameOne, l_frameTwo, l_tolerance])),
        for([local(l_indexY, 0)], cmp(lt, l_indexY, fld(l_imageComparisonInfo, f_imageHeight)), [do(pre(l_indexY, i, 1))], [
            for([local(l_indexX, 0)], cmp(lt, l_indexX, fld(l_imageComparisonInfo, f_imageWidth)), [do(pre(l_indexX, i, 1))], [
                do(send(this, jm_process, [l_imageComparisonInfo, send(scall('JcPointFactory', jm_getInstance, []), jm_createXY, [l_indexX, l_indexY])])),
                if(cmp(gt, send(send(l_imageComparisonInfo, jm_getNonMatchingPixelVector, []), jm_size, []), send(fld(this, f_imageComparatorConstraintsInterface), jm_getMaxNonMatchingPixelDeltas, [])), [
                    break], [])])]),
        ret(l_imageComparisonInfo)]).

