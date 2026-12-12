% Generated Code Do Not Modify

jclass('JcTrueTypeFontUtil', 'JcTrueTypeFontUtilBase', [], [f_logUtil = null, f_preResourceImageUtil = null, f_realFontSize = 0, f_fontImage = null], ['instance' = null], 'org.allbinary.emulator.device', class).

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
        do(nv(this, 'JcTrueTypeFontUtilBase', jinit_JcTrueTypeFontUtilBase, [1])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_preResourceImageUtil), scall('JcPreResourceImageUtil', jm_getInstance, [])),
        set(fld(this, f_realFontSize), 18),
        set(fld(this, f_fontImage), sf('JcOpenGLESImage', 'NULL_OPENGL_IMAGE'))]).

    
jmethod('JcTrueTypeFontUtil', i, jm_saveFontAtlasAsFile, [],
    [nop,
        try([
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            local(l_file, send(send(scall('JcResourceUtil', jm_getInstance, []), jm_getContext, []), jm_getFilesDir, [])),
            local(l_path, cat(str(send(l_file, jm_getAbsolutePath, [])), str(fld(scall('JcCanvasStrings', jm_getInstance, []), f_FONT_ATLAS)))),
            do(send(fld(this, f_logUtil), jm_putF, [l_path, this, fld(l_commonStrings, f_CONSTRUCTOR)])),
            local(l_fos, new('JcFileOutputStream', [l_path])),
            local(l_bitmap, send(send(fld(fld(this, f_fontImage), f_openGLBitmap), jm_getImage, []), jm_getBitmap, [])),
            do(send(l_bitmap, jm_compress, [fld(sf('JcBitmap', 'CompressFormat'), f_PNG), 100, l_fos]))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(scall('JcPreLogUtil', jm_putOE, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_EXCEPTION), l_e]))])], none)]).

    
jmethod('JcTrueTypeFontUtil', i, jm_getFontBitmapGL, [l_gl, l_filename, l_cellSize, l_basicColor],
    [nop,
        if(eq(fld(this, f_fontImage), sf('JcOpenGLESImage', 'NULL_OPENGL_IMAGE')), [
            local(l_cellsPerRow2, bin(i, mul, fld(this, f_CELLS_PER_ROW), 2)),
            local(l_cellsPerRow3, bin(i, mul, fld(this, f_CELLS_PER_ROW), 3)),
            local(l_cellsPerRow4, bin(i, mul, fld(this, f_CELLS_PER_ROW), 4)),
            local(l_cellsPerRow5, bin(i, mul, fld(this, f_CELLS_PER_ROW), 5)),
            local(l_cellsPerRow6, bin(i, mul, fld(this, f_CELLS_PER_ROW), 6)),
            local(l_cellsPerRow7, bin(i, mul, fld(this, f_CELLS_PER_ROW), 7)),
            local(l_typeface, sf('JcTypeface', 'DEFAULT')),
            local(l_textureSize, send(this, jm_getAsTextureSize, [bin(i, mul, fld(this, f_CELLS_PER_ROW), l_cellSize)])),
            local(l_bitmap, scall('JcBitmap', jm_createBitmap, [l_textureSize, l_textureSize, fld(sf('JcBitmap', 'Config'), f_ARGB_8888)])),
            local(l_canvas, new('JcCanvas', [l_bitmap])),
            local(l_paint, new('JcPaint', [])),
            do(send(l_paint, jm_setTypeface, [l_typeface])),
            do(send(l_paint, jm_setTextSize, [conv(d, fld(this, f_realFontSize))])),
            do(send(l_paint, jm_setAlpha, [conv(i, fld(l_basicColor, f_alpha))])),
            do(send(l_paint, jm_setColor, [send(l_basicColor, jm_intValue, [])])),
            local(l_biggestHeight, 0),
            local(l_bounds, new('JcRect', [])),
            local(l_x, 0),
            local(l_y, 0),
            for([local(l_index, 0)], cmp(lt, l_index, fld(this, f_size)), [do(pre(l_index, i, 1))], [
                set(idx(fld(this, f_characterArray), 0), send(fld(this, f_pattern), jm_charAt, [l_index])),
                do(send(l_paint, jm_getTextBounds, [fld(this, f_characterArray), 0, 1, l_bounds])),
                set(idx(fld(this, f__characterWidth), l_index), fld(l_bounds, f_right)),
                if(cmp(gt, bin(i, sub, fld(l_bounds, f_bottom), fld(l_bounds, f_top)), l_biggestHeight), [
                    set(l_biggestHeight, bin(i, sub, fld(l_bounds, f_bottom), fld(l_bounds, f_top)))], []),
                set(l_x, bin(i, mul, bin(i, rem, l_index, fld(this, f_CELLS_PER_ROW)), l_cellSize)),
                set(l_x, bin(i, add, l_x, bin(i, shr, l_cellSize, 1))),
                set(l_x, bin(i, sub, l_x, bin(i, shr, idx(fld(this, f__characterWidth), l_index), 1))),
                set(l_y, 0),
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
                do(send(l_canvas, jm_drawText, [fld(this, f_characterArray), 0, 1, bin(d, sub, conv(d, l_x), 3.0), bin(d, sub, conv(d, l_y), 6.0), l_paint]))]),
            do(send(l_canvas, jm_save, [])),
            local(l_image, scall('JcAndroidImmutableImage', jm_create, [l_bitmap])),
            set(fld(this, f_fontImage), send(fld(this, f_preResourceImageUtil), jm_encapsulate, [l_image])),
            ret(fld(this, f_fontImage))], [
            ret(fld(this, f_fontImage))])]).

    
jmethod('JcTrueTypeFontUtil', i, jm_getFontWidths, [l_filename, l_fontSize],
    [nop,
        local(l_typeface, sf('JcTypeface', 'DEFAULT')),
        local(l_paint, new('JcPaint', [])),
        do(send(l_paint, jm_setTypeface, [l_typeface])),
        do(send(l_paint, jm_setTextSize, [conv(d, l_fontSize)])),
        do(send(l_paint, jm_setARGB, [255, 255, 255, 255])),
        local(l_bounds, new('JcRect', [])),
        for([local(l_index, 0)], cmp(lt, l_index, fld(this, f_size)), [do(pre(l_index, i, 1))], [
            set(idx(fld(this, f_characterArray), 0), send(fld(this, f_pattern), jm_charAt, [l_index])),
            do(send(l_paint, jm_getTextBounds, [fld(this, f_characterArray), 0, 1, l_bounds])),
            if(cmp(lt, l_index, fld(this, f_lastCapIndex)), [
                if(eq(idx(fld(this, f_characterArray), 0), 49), [
                    set(idx(fld(this, f__characterWidth), l_index), bin(i, add, fld(l_bounds, f_right), 3))], [
                    if(or(or(or(or(or(or(eq(idx(fld(this, f_characterArray), 0), 74), eq(idx(fld(this, f_characterArray), 0), 86)), eq(idx(fld(this, f_characterArray), 0), 50)), eq(idx(fld(this, f_characterArray), 0), 57)), eq(idx(fld(this, f_characterArray), 0), 73)), eq(idx(fld(this, f_characterArray), 0), 78)), eq(idx(fld(this, f_characterArray), 0), 85)), [
                    set(idx(fld(this, f__characterWidth), l_index), bin(i, add, fld(l_bounds, f_right), 1))], [
                    if(or(or(or(eq(idx(fld(this, f_characterArray), 0), 52), eq(idx(fld(this, f_characterArray), 0), 67)), eq(idx(fld(this, f_characterArray), 0), 69)), eq(idx(fld(this, f_characterArray), 0), 79)), [
                    set(idx(fld(this, f__characterWidth), l_index), bin(i, sub, fld(l_bounds, f_right), 2))], [
                    if(or(or(or(or(or(eq(idx(fld(this, f_characterArray), 0), 66), eq(idx(fld(this, f_characterArray), 0), 68)), eq(idx(fld(this, f_characterArray), 0), 71)), eq(idx(fld(this, f_characterArray), 0), 72)), eq(idx(fld(this, f_characterArray), 0), 84)), eq(idx(fld(this, f_characterArray), 0), 87)), [
                    set(idx(fld(this, f__characterWidth), l_index), bin(i, sub, fld(l_bounds, f_right), 3))], [
                    if(or(or(eq(idx(fld(this, f_characterArray), 0), 65), eq(idx(fld(this, f_characterArray), 0), 81)), eq(idx(fld(this, f_characterArray), 0), 82)), [
                    set(idx(fld(this, f__characterWidth), l_index), bin(i, sub, fld(l_bounds, f_right), 5))], [
                    if(eq(idx(fld(this, f_characterArray), 0), 77), [
                    set(idx(fld(this, f__characterWidth), l_index), bin(i, sub, fld(l_bounds, f_right), 6))], [
                    if(eq(idx(fld(this, f_characterArray), 0), 109), [
                    set(idx(fld(this, f__characterWidth), l_index), bin(i, sub, fld(l_bounds, f_right), 8))], [
                    set(idx(fld(this, f__characterWidth), l_index), fld(l_bounds, f_right))])])])])])])])], [
                if(eq(idx(fld(this, f_characterArray), 0), 32), [
                    set(idx(fld(this, f__characterWidth), l_index), bin(i, add, fld(l_bounds, f_right), 10))], [
                    if(or(or(or(or(or(eq(idx(fld(this, f_characterArray), 0), 108), eq(idx(fld(this, f_characterArray), 0), 105)), eq(idx(fld(this, f_characterArray), 0), 106)), eq(idx(fld(this, f_characterArray), 0), 46)), eq(idx(fld(this, f_characterArray), 0), 33)), eq(idx(fld(this, f_characterArray), 0), 124)), [
                    set(idx(fld(this, f__characterWidth), l_index), bin(i, add, fld(l_bounds, f_right), 6))], [
                    if(or(or(or(eq(idx(fld(this, f_characterArray), 0), 102), eq(idx(fld(this, f_characterArray), 0), 116)), eq(idx(fld(this, f_characterArray), 0), 117)), eq(idx(fld(this, f_characterArray), 0), 118)), [
                    set(idx(fld(this, f__characterWidth), l_index), bin(i, add, fld(l_bounds, f_right), 1))], [
                    if(eq(idx(fld(this, f_characterArray), 0), 114), [
                    set(idx(fld(this, f__characterWidth), l_index), bin(i, add, fld(l_bounds, f_right), 2))], [
                    if(or(or(or(eq(idx(fld(this, f_characterArray), 0), 97), eq(idx(fld(this, f_characterArray), 0), 98)), eq(idx(fld(this, f_characterArray), 0), 103)), eq(idx(fld(this, f_characterArray), 0), 117)), [
                    set(idx(fld(this, f__characterWidth), l_index), bin(i, sub, fld(l_bounds, f_right), 1))], [
                    if(or(eq(idx(fld(this, f_characterArray), 0), 111), eq(idx(fld(this, f_characterArray), 0), 101)), [
                    set(idx(fld(this, f__characterWidth), l_index), bin(i, sub, fld(l_bounds, f_right), 2))], [
                    if(eq(idx(fld(this, f_characterArray), 0), 109), [
                    set(idx(fld(this, f__characterWidth), l_index), bin(i, sub, fld(l_bounds, f_right), 7))], [
                    set(idx(fld(this, f__characterWidth), l_index), fld(l_bounds, f_right))])])])])])])])])]),
        set(idx(fld(this, f__characterWidth), 0), bin(i, sub, bin(i, shr, l_fontSize, 1), 2)),
        ret(fld(this, f__characterWidth))]).

