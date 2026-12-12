% Generated Code Do Not Modify

jclass('JcTrueTypeFontUtil', 'JcTrueTypeFontUtilBase', [], [f_preResourceImageUtil = null, f_widthFloatArray = null, f_fontImage = null, f_widthScale = 0.0], ['instance' = null], 'org.allbinary.emulator.device', class).

jmethod('JcTrueTypeFontUtil', s, jclinit, [],
    [nop,
        do(scall('JcTrueTypeFontUtilBase', jclinit, [])),
        set(sf('JcTrueTypeFontUtil', 'instance'), new('JcTrueTypeFontUtil', []))]).

    
jmethod('JcTrueTypeFontUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTrueTypeFontUtil', 'instance'))]).

    
jmethod('JcTrueTypeFontUtil', s, jnew, [],
    [ret(alloc('JcTrueTypeFontUtil', jinit_JcTrueTypeFontUtil, [], false))]).

jmethod('JcTrueTypeFontUtil', i, jinit_JcTrueTypeFontUtil, [],
    [nop,
        do(nv(this, 'JcTrueTypeFontUtilBase', jinit_JcTrueTypeFontUtilBase, [2])),
        set(fld(this, f_preResourceImageUtil), scall('JcPreResourceImageUtil', jm_getInstance, [])),
        set(fld(this, f_fontImage), sf('JcOpenGLESImage', 'NULL_OPENGL_IMAGE')),
        if(scall('JcAvianUtil', jm_isAvian, []), [
            set(fld(this, f_widthFloatArray), arr([1504.0, 967.0, 527.0, 961.0, 957.0, 1087.0, 920.0, 954.0, 973.0, 961.0, 955.0, 1296.0, 1013.0, 1106.0, 1167.0, 815.0, 815.0, 1216.0, 1110.0, 170.0, 520.0, 1056.0, 815.0, 1448.0, 1142.0, 1345.0, 927.0, 1345.0, 1030.0, 920.0, 1096.0, 1119.0, 1219.0, 1841.0, 1166.0, 1147.0, 1005.0, 879.0, 965.0, 792.0, 964.0, 927.0, 753.0, 1034.0, 916.0, 196.0, 469.0, 877.0, 166.0, 1563.0, 916.0, 1007.0, 965.0, 964.0, 631.0, 777.0, 649.0, 917.0, 1026.0, 1548.0, 993.0, 1028.0, 795.0, 241.0, 798.0, 241.0, 905.0, 1477.0, 393.0, 961.0, 961.0, 961.0, 961.0, 555.0, 1029.0, 1010.0, 1378.0, 952.0, 952.0, 952.0, 952.0, 463.0, 463.0, 926.0, 961.0, 491.0, 930.0, 457.0, 457.0, 644.0, 643.0, 326.0, 186.0, 1219.0, 241.0, 1599.0, 961.0, 302.0, 711.0, 961.0, 961.0, 710.0, 141.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0]))], [
            set(fld(this, f_widthFloatArray), arr([1504.0, 967.0, 527.0, 961.0, 957.0, 1087.0, 920.0, 954.0, 973.0, 961.0, 955.0, 1296.0, 1013.0, 1106.0, 1167.0, 815.0, 815.0, 1216.0, 1110.0, 170.0, 520.0, 1056.0, 815.0, 1448.0, 1142.0, 1345.0, 927.0, 1345.0, 1030.0, 920.0, 1096.0, 1119.0, 1219.0, 1841.0, 1166.0, 1147.0, 1005.0, 879.0, 965.0, 792.0, 964.0, 927.0, 753.0, 1034.0, 916.0, 196.0, 469.0, 877.0, 166.0, 1563.0, 916.0, 1007.0, 965.0, 964.0, 631.0, 777.0, 649.0, 917.0, 1026.0, 1548.0, 993.0, 1028.0, 795.0, 241.0, 798.0, 241.0, 905.0, 1477.0, 393.0, 961.0, 555.0, 1029.0, 1010.0, 1378.0, 952.0, 463.0, 463.0, 926.0, 961.0, 491.0, 930.0, 457.0, 457.0, 644.0, 643.0, 326.0, 186.0, 1219.0, 241.0, 1599.0, 961.0, 302.0, 711.0, 961.0, 961.0, 710.0, 141.0, 1504.0, 1504.0]))]),
        set(fld(this, f_widthScale), cond(eq(fld(this, f_scale), 2), 1.2, 1.0))]).

    
jmethod('JcTrueTypeFontUtil', i, jm_getFontBitmapGL, [l_gl, l_filename, l_cellSize, l_basicColor],
    [nop,
        try([
            if(eq(fld(this, f_fontImage), sf('JcOpenGLESImage', 'NULL_OPENGL_IMAGE')), [
                local(l_canvasStrings, scall('JcCanvasStrings', jm_getInstance, [])),
                local(l_openGLCapabilities, scall('JcOpenGLCapabilities', jm_getInstance, [])),
                if(and(send(l_openGLCapabilities, jm_isTextureSizeValid, [1024]), eq(fld(this, f_scale), 2)), [
                    local(l_FONT_ATLAS_1024, "/font_1024.png"),
                    local(l_image, scall('JcImage', jm_createImageFromInputStream, [send(scall('JcResourceUtil', jm_getInstance, []), jm_getResourceAsStream, [l_FONT_ATLAS_1024])])),
                    do(send(l_image, jm_setName, [fld(l_canvasStrings, f_FONT_ATLAS)])),
                    set(fld(this, f_fontImage), send(fld(this, f_preResourceImageUtil), jm_encapsulate, [l_image]))], [
                    if(send(l_openGLCapabilities, jm_isTextureSizeValid, [512]), [
                    local(l_FONT_ATLAS_512, "/font_512.png"),
                    local(l_image, scall('JcImage', jm_createImageFromInputStream, [send(scall('JcResourceUtil', jm_getInstance, []), jm_getResourceAsStream, [l_FONT_ATLAS_512])])),
                    do(send(l_image, jm_setName, [fld(l_canvasStrings, f_FONT_ATLAS)])),
                    set(fld(this, f_fontImage), send(fld(this, f_preResourceImageUtil), jm_encapsulate, [l_image]))], [
                    local(l_FONT_ATLAS_512, "/font_512.png"),
                    local(l_image, scall('JcImage', jm_createImageFromInputStream, [send(scall('JcResourceUtil', jm_getInstance, []), jm_getResourceAsStream, [l_FONT_ATLAS_512])])),
                    do(send(l_image, jm_setName, [fld(l_canvasStrings, f_FONT_ATLAS)])),
                    set(fld(this, f_fontImage), send(fld(this, f_preResourceImageUtil), jm_encapsulate, [l_image]))])]),
                ret(fld(this, f_fontImage))], [
                ret(fld(this, f_fontImage))])], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(scall('JcPreLogUtil', jm_putOE, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_EXCEPTION), l_e])),
            throw(new('JcRuntimeException', []))])], none)]).

    
jmethod('JcTrueTypeFontUtil', i, jm_saveFontAtlasAsFile, [],
    [nop,
        local(l_image, send(this, jm_getFontBitmap, [null, fld(this, f_cellSize), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_WHITE)])),
        local(l_imageLoader, new('JcImageLoader', [])),
        local(l_width, send(l_image, jm_getWidth, [])),
        local(l_height, send(l_image, jm_getHeight, [])),
        local(l_pixels, newarr([bin(i, mul, l_width, l_height)], 0)),
        do(send(l_image, jm_getRGB, [l_pixels, 0, l_width, 0, 0, l_width, l_height])),
        local(l_imageData, new('JcEclipseImageData', [l_width, l_height, 32, new('JcPaletteData', [0xFF0000, 0xFF00, 0xFF])])),
        for([local(l_index, 0)], cmp(lt, l_index, alen(l_pixels)), [do(pre(l_index, i, 1))], [
            set(idx(l_pixels, l_index), bin(i, and, idx(l_pixels, l_index), 0xFFFFFF))]),
        for([local(l_row, 0)], cmp(lt, l_row, l_height), [do(pre(l_row, i, 1))], [
            do(send(l_imageData, jm_setPixels, [0, l_row, l_width, l_pixels, bin(i, mul, l_row, l_width)]))]),
        set(fld(l_imageData, f_transparentPixel), send(l_imageData, jm_getPixel, [0, 0])),
        set(fld(l_imageLoader, f_data), arr([l_imageData])),
        do(send(l_imageLoader, jm_save, [cat(str(fld(scall('JcCommonSeps', jm_getInstance, []), f_PERIOD)), str(fld(scall('JcCanvasStrings', jm_getInstance, []), f_FONT_ATLAS))), sf('JcSWT', 'IMAGE_PNG')]))]).

    
jmethod('JcTrueTypeFontUtil', i, jm_getFontBitmap, [l_filename, l_cellSize, l_basicColor],
    [nop,
        local(l_cellsPerRow2, bin(i, mul, fld(this, f_CELLS_PER_ROW), 2)),
        local(l_cellsPerRow3, bin(i, mul, fld(this, f_CELLS_PER_ROW), 3)),
        local(l_cellsPerRow4, bin(i, mul, fld(this, f_CELLS_PER_ROW), 4)),
        local(l_cellsPerRow5, bin(i, mul, fld(this, f_CELLS_PER_ROW), 5)),
        local(l_cellsPerRow6, bin(i, mul, fld(this, f_CELLS_PER_ROW), 6)),
        local(l_cellsPerRow7, bin(i, mul, fld(this, f_CELLS_PER_ROW), 7)),
        local(l_image, scall('JcImage', jm_createImageWH, [fld(this, f_textureSize), fld(this, f_textureSize)])),
        local(l_graphics, send(l_image, jm_getGraphics, [])),
        do(send(l_graphics, jm_setColor, [send(l_basicColor, jm_intValue, [])])),
        local(l_biggestHeight, 0),
        local(l_bounds, new('JcRectangle', [send(scall('JcPointFactory', jm_getInstance, []), jm_createXY, [0, 0]), l_cellSize, l_cellSize])),
        local(l_x, 0),
        local(l_y, 0),
        for([local(l_index, 0)], cmp(lt, l_index, fld(this, f_size)), [do(pre(l_index, i, 1))], [
            set(idx(fld(this, f_characterArray), 0), send(fld(this, f_pattern), jm_charAt, [l_index])),
            set(idx(fld(this, f__characterWidth), l_index), send(l_bounds, jm_getMaxX, [])),
            if(cmp(gt, bin(i, sub, send(l_bounds, jm_getMaxY, []), send(send(l_bounds, jm_getPoint, []), jm_getX, [])), l_biggestHeight), [
                set(l_biggestHeight, bin(i, sub, send(l_bounds, jm_getMaxY, []), send(send(l_bounds, jm_getPoint, []), jm_getX, [])))], []),
            set(l_x, bin(i, mul, bin(i, rem, l_index, fld(this, f_CELLS_PER_ROW)), l_cellSize)),
            set(l_x, bin(i, add, l_x, bin(i, shr, l_cellSize, 1))),
            set(l_x, bin(i, sub, l_x, bin(i, shr, idx(fld(this, f__characterWidth), l_index), 1))),
            set(l_y, neg(i, bin(i, shr, l_cellSize, 1))),
            if(cmp(ge, l_index, fld(this, f_CELLS_PER_ROW)), [
                set(l_y, bin(i, add, l_y, l_cellSize))], []),
            if(cmp(ge, l_index, l_cellsPerRow2), [
                set(l_y, bin(i, add, l_y, l_cellSize))], []),
            if(cmp(ge, l_index, l_cellsPerRow3), [
                set(l_y, bin(i, add, l_y, l_cellSize))], []),
            if(cmp(ge, l_index, l_cellsPerRow4), [
                set(l_y, bin(i, add, l_y, l_cellSize))], []),
            if(cmp(ge, l_index, l_cellsPerRow5), [
                set(l_y, bin(i, add, l_y, l_cellSize))], []),
            if(cmp(ge, l_index, l_cellsPerRow6), [
                set(l_y, bin(i, add, l_y, l_cellSize))], []),
            if(cmp(ge, l_index, l_cellsPerRow7), [
                set(l_y, bin(i, add, l_y, l_cellSize))], []),
            set(l_y, bin(i, add, l_y, l_cellSize)),
            set(l_y, bin(i, sub, l_y, bin(i, shr, l_cellSize, 2))),
            do(send(l_graphics, jm_drawChar, [idx(fld(this, f_characterArray), 0), l_x, l_y, 0]))]),
        ret(l_image)]).

    
jmethod('JcTrueTypeFontUtil', i, jm_getFontWidths, [l_filename, l_fontSize],
    [nop,
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        for([local(l_index, 0)], cmp(lt, l_index, fld(this, f_size)), [do(pre(l_index, i, 1))], [
            set(idx(fld(this, f_characterArray), 0), send(fld(this, f_pattern), jm_charAt, [l_index])),
            if(eq(idx(fld(this, f_characterArray), 0), 32), [
                set(idx(fld(this, f__characterWidth), l_index), bin(i, div, l_fontSize, 4))], [
                local(l_shortPatternIndex, send(fld(this, f_shortPattern), jm_indexOf, [idx(fld(this, f_characterArray), 0)])),
                local(l_w, bin(i, add, conv(i, bin(d, div, idx(fld(this, f_widthFloatArray), l_shortPatternIndex), 75.0)), 19)),
                set(idx(fld(this, f__characterWidth), l_index), l_w),
                if(or(eq(idx(fld(this, f_characterArray), 0), 46), eq(idx(fld(this, f_characterArray), 0), 49)), [
                    set(idx(fld(this, f__characterWidth), l_index), bin(i, add, idx(fld(this, f__characterWidth), l_index), 4))], []),
                if(and(cmp(ge, idx(fld(this, f_characterArray), 0), 97), cmp(lt, idx(fld(this, f_characterArray), 0), 107)), [
                    set(idx(fld(this, f__characterWidth), l_index), bin(i, sub, idx(fld(this, f__characterWidth), l_index), 2))], []),
                if(and(cmp(ge, idx(fld(this, f_characterArray), 0), 107), cmp(lt, idx(fld(this, f_characterArray), 0), 118)), [
                    set(idx(fld(this, f__characterWidth), l_index), bin(i, sub, idx(fld(this, f__characterWidth), l_index), 4))], []),
                if(and(cmp(ge, idx(fld(this, f_characterArray), 0), 118), cmp(lt, idx(fld(this, f_characterArray), 0), 122)), [
                    set(idx(fld(this, f__characterWidth), l_index), bin(i, sub, idx(fld(this, f__characterWidth), l_index), 8))], []),
                if(eq(idx(fld(this, f_characterArray), 0), 68), [
                    set(idx(fld(this, f__characterWidth), l_index), bin(i, sub, idx(fld(this, f__characterWidth), l_index), 4))], []),
                if(and(cmp(ge, idx(fld(this, f_characterArray), 0), 65), cmp(le, idx(fld(this, f_characterArray), 0), 90)), [
                    set(idx(fld(this, f__characterWidth), l_index), bin(i, sub, idx(fld(this, f__characterWidth), l_index), 2))], [])]),
            set(idx(fld(this, f__characterWidth), l_index), conv(i, bin(d, mul, idx(fld(this, f__characterWidth), l_index), fld(this, f_widthScale))))]),
        ret(fld(this, f__characterWidth))]).

