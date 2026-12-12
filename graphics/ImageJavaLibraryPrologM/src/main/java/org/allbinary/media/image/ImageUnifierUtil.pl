% Generated Code Do Not Modify

jclass('JcImageUnifierUtil', 'JObject', [], [f_logUtil = null, f_imageUtil = null], ['instance' = null], 'org.allbinary.media.image', class).

jmethod('JcImageUnifierUtil', s, jclinit, [],
    [nop,
        set(sf('JcImageUnifierUtil', 'instance'), new('JcImageUnifierUtil', []))]).

    
jmethod('JcImageUnifierUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcImageUnifierUtil', 'instance'))]).

    
jmethod('JcImageUnifierUtil', s, jnew, [],
    [ret(alloc('JcImageUnifierUtil', jinit_JcImageUnifierUtil, [], false))]).

jmethod('JcImageUnifierUtil', i, jinit_JcImageUnifierUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_imageUtil), scall('JcImageUtil', jm_getInstance, []))]).

    
jmethod('JcImageUnifierUtil', i, jm_getDefaultConfiguration, [],
    [nop,
        local(l_ge, scall('JcGraphicsEnvironment', jm_getLocalGraphicsEnvironment, [])),
        local(l_gd, send(l_ge, jm_getDefaultScreenDevice, [])),
        ret(send(l_gd, jm_getDefaultConfiguration, []))]).

    
jmethod('JcImageUnifierUtil', i, jm_getImage, [l_bufferedImageArray, l_imageUnifierProperties],
    [nop,
        local(l_newBufferedImage, send(fld(this, f_imageUtil), jm_create, [send(l_imageUnifierProperties, jm_getWidth, []), send(l_imageUnifierProperties, jm_getHeight, [])])),
        local(l_commonLabels, scall('JcCommonLabels', jm_getInstance, [])),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str(cat(str(cat(str(cat(str("Setting Image - "), str(fld(l_commonLabels, f_WIDTH_LABEL)))), str(send(l_newBufferedImage, jm_getWidth, [])))), str(fld(l_commonLabels, f_HEIGHT_LABEL)))), str(send(l_newBufferedImage, jm_getHeight, []))), this, "getImage"])),
        local(l_g, send(l_newBufferedImage, jm_createGraphics, [])),
        local(l_columnIndex, 0),
        local(l_rowIndex, 0),
        for([local(l_index, 0)], cmp(lt, l_index, alen(l_bufferedImageArray)), [do(pre(l_index, i, 1))], [
            local(l_x, bin(i, mul, send(send(send(l_imageUnifierProperties, jm_getImageUnifierCell, []), jm_getWidth, []), jm_intValue, []), post(l_columnIndex, i, 1))),
            local(l_y, bin(i, mul, send(send(send(l_imageUnifierProperties, jm_getImageUnifierCell, []), jm_getHeight, []), jm_intValue, []), l_rowIndex)),
            do(send(fld(this, f_logUtil), jm_putF, [cat(str(cat(str(cat(str(cat(str(cat(str("Adding Image: "), str(l_index))), str(" x: "))), str(l_x))), str(" y: "))), str(l_y)), this, "getImage"])),
            do(send(l_g, jm_drawImage, [idx(l_bufferedImageArray, l_index), l_x, l_y, send(send(send(l_imageUnifierProperties, jm_getImageUnifierCell, []), jm_getWidth, []), jm_intValue, []), send(send(send(l_imageUnifierProperties, jm_getImageUnifierCell, []), jm_getHeight, []), jm_intValue, []), null])),
            local(l_totalColumnsMinusOne, bin(i, sub, send(send(l_imageUnifierProperties, jm_getColumns, []), jm_intValue, []), 1)),
            if(cmp(gt, l_columnIndex, l_totalColumnsMinusOne), [
                do(pre(l_rowIndex, i, 1)),
                set(l_columnIndex, 0)], [])]),
        do(send(l_g, jm_dispose, [])),
        ret(l_newBufferedImage)]).

