% Generated Code Do Not Modify

jclass('JcImagesRatioUtil', 'JObject', [], [f_logUtil = null, f_imageUtil = null], ['instance' = null], 'org.allbinary.media.image', class).

jmethod('JcImagesRatioUtil', s, jclinit, [],
    [nop,
        set(sf('JcImagesRatioUtil', 'instance'), new('JcImagesRatioUtil', []))]).

    
jmethod('JcImagesRatioUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcImagesRatioUtil', 'instance'))]).

    
jmethod('JcImagesRatioUtil', s, jnew, [],
    [ret(alloc('JcImagesRatioUtil', jinit_JcImagesRatioUtil, [], false))]).

jmethod('JcImagesRatioUtil', i, jinit_JcImagesRatioUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_imageUtil), scall('JcImageUtil', jm_getInstance, []))]).

    
jmethod('JcImagesRatioUtil', i, jm_isEqual, [l_bufferedImageArray, l_totalImages],
    [nop,
        local(l_end, l_totalImages),
        if(cmp(lt, alen(l_bufferedImageArray), l_totalImages), [
            set(l_end, alen(l_bufferedImageArray))], []),
        local(l_ratio, bin(d, div, conv(d, send(idx(l_bufferedImageArray, 0), jm_getWidth, [])), conv(d, send(idx(l_bufferedImageArray, 0), jm_getHeight, [])))),
        for([local(l_index, 1)], cmp(lt, l_index, l_end), [do(pre(l_index, i, 1))], [
            if(ne(l_ratio, bin(d, div, conv(d, send(idx(l_bufferedImageArray, l_index), jm_getWidth, [])), conv(d, send(idx(l_bufferedImageArray, l_index), jm_getHeight, [])))), [
                ret(false)], [])]),
        ret(true)]).

    
jmethod('JcImagesRatioUtil', i, jm_getAverage, [l_bufferedImageArray, l_totalImages],
    [nop,
        local(l_ratio, 0.0),
        local(l_end, l_totalImages),
        if(cmp(lt, alen(l_bufferedImageArray), l_totalImages), [
            set(l_end, alen(l_bufferedImageArray))], []),
        for([local(l_index, 0)], cmp(lt, l_index, l_end), [do(pre(l_index, i, 1))], [
            set(l_ratio, bin(d, add, l_ratio, bin(d, div, conv(d, send(idx(l_bufferedImageArray, l_index), jm_getWidth, [])), conv(d, send(idx(l_bufferedImageArray, l_index), jm_getHeight, [])))))]),
        ret(bin(d, div, l_ratio, conv(d, l_end)))]).

    
jmethod('JcImagesRatioUtil', i, jm_fudge, [l_bufferedImage, l_ratio],
    [nop,
        local(l_imageRatio, bin(d, div, conv(d, send(l_bufferedImage, jm_getWidth, [])), conv(d, send(l_bufferedImage, jm_getHeight, [])))),
        local(l_point, new('JcPoint', [])),
        local(l_newHeight, send(l_bufferedImage, jm_getHeight, [])),
        local(l_newWidth, send(l_bufferedImage, jm_getWidth, [])),
        if(cmp(gt, l_ratio, l_imageRatio), [
            set(l_newWidth, conv(i, bin(d, mul, conv(d, send(l_bufferedImage, jm_getHeight, [])), l_ratio))),
            set(fld(l_point, f_x), bin(i, div, bin(i, sub, l_newWidth, send(l_bufferedImage, jm_getWidth, [])), 2))], [
            set(l_newHeight, conv(i, bin(d, div, conv(d, send(l_bufferedImage, jm_getWidth, [])), l_ratio))),
            set(fld(l_point, f_y), bin(i, div, bin(i, sub, l_newHeight, send(l_bufferedImage, jm_getHeight, [])), 2))]),
        local(l_commonLabels, scall('JcCommonLabels', jm_getInstance, [])),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str(cat(str(cat(str(cat(str(cat(str(cat(str(cat(str(cat(str(cat(str(fld(l_commonLabels, f_WIDTH_LABEL)), str(send(l_bufferedImage, jm_getWidth, [])))), str(" newWidth: "))), str(l_newWidth))), str(fld(l_commonLabels, f_HEIGHT_LABEL)))), str(send(l_bufferedImage, jm_getHeight, [])))), str(" newHeight: "))), str(l_newHeight))), str(" needed ratio: "))), str(bin(d, div, conv(d, l_newWidth), conv(d, l_newHeight)))), this, "fudge"])),
        local(l_newBufferedImage, send(fld(this, f_imageUtil), jm_create, [l_newWidth, l_newHeight])),
        local(l_g, send(l_newBufferedImage, jm_createGraphics, [])),
        if(cmp(gt, fld(l_point, f_x), 0), [
            local(l_firstColumnBufferedImage, send(l_bufferedImage, jm_getSubimage, [0, 0, 1, send(l_bufferedImage, jm_getHeight, [])])),
            local(l_lastColumnBufferedImage, send(l_bufferedImage, jm_getSubimage, [bin(i, sub, send(l_bufferedImage, jm_getWidth, []), 1), 0, 1, send(l_bufferedImage, jm_getHeight, [])])),
            do(send(fld(this, f_logUtil), jm_putF, ["Draw some columns to fill in gap", this, "fudge"])),
            for([local(l_index, 0)], cmp(lt, l_index, fld(l_point, f_x)), [do(pre(l_index, i, 1))], [
                do(send(l_g, jm_drawImage, [l_firstColumnBufferedImage, l_index, 0, null])),
                do(send(l_g, jm_drawImage, [l_lastColumnBufferedImage, bin(i, sub, l_newWidth, l_index), 0, null]))])], []),
        if(cmp(gt, fld(l_point, f_y), 0), [
            local(l_firstRowBufferedImage, send(l_bufferedImage, jm_getSubimage, [0, 0, send(l_bufferedImage, jm_getWidth, []), 1])),
            local(l_lastRowBufferedImage, send(l_bufferedImage, jm_getSubimage, [0, bin(i, sub, send(l_bufferedImage, jm_getHeight, []), 1), send(l_bufferedImage, jm_getWidth, []), 1])),
            do(send(fld(this, f_logUtil), jm_putF, ["Draw some rows to fill in gap", this, "fudge"])),
            for([local(l_index, 0)], cmp(lt, l_index, fld(l_point, f_y)), [do(pre(l_index, i, 1))], [
                do(send(l_g, jm_drawImage, [l_firstRowBufferedImage, 0, l_index, null])),
                do(send(l_g, jm_drawImage, [l_lastRowBufferedImage, 0, bin(i, sub, l_newHeight, l_index), null]))])], []),
        do(send(l_g, jm_drawImage, [l_bufferedImage, fld(l_point, f_x), fld(l_point, f_y), send(l_bufferedImage, jm_getWidth, []), send(l_bufferedImage, jm_getHeight, []), null])),
        ret(l_newBufferedImage)]).

    
jmethod('JcImagesRatioUtil', i, jm_fudge, [l_bufferedImageArray, l_totalImages, l_ratio],
    [nop,
        local(l_end, l_totalImages),
        if(cmp(lt, alen(l_bufferedImageArray), l_totalImages), [
            set(l_end, alen(l_bufferedImageArray))], []),
        local(l_fudgedBufferedImageArray, newarr([l_end], null)),
        for([local(l_index, 0)], cmp(lt, l_index, l_end), [do(pre(l_index, i, 1))], [
            set(idx(l_fudgedBufferedImageArray, l_index), send(this, jm_fudge, [idx(l_bufferedImageArray, l_index), l_ratio]))]),
        ret(l_fudgedBufferedImageArray)]).

