% Generated Code Do Not Modify

jclass('JcSpriteSplitterUtil', 'JObject', [], [f_logUtil = null, f_commonSeps = null, f_commonStrings = null, f_ANIMATIONS_LABELS = null, f_DIRECTIONAL_ANIMATIONS = null, f_HORIZONTAL_ANIMATIONS = null, f_HORIZONTAL_SPRITE = null, f_ROW_NAME = null, f__ROW = null], ['instance' = null], 'org.allbinary.media.image', class).

jmethod('JcSpriteSplitterUtil', s, jclinit, [],
    [nop,
        set(sf('JcSpriteSplitterUtil', 'instance'), new('JcSpriteSplitterUtil', []))]).

jmethod('JcSpriteSplitterUtil', s, jnew, [],
    [ret(alloc('JcSpriteSplitterUtil', jinit_JcSpriteSplitterUtil, [], false))]).

jmethod('JcSpriteSplitterUtil', i, jinit_JcSpriteSplitterUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonSeps), scall('JcCommonSeps', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_ANIMATIONS_LABELS), arr(["Row Total:", "Column Total:", "Column Total:", "Row Total:", "Column Total:", "Row Total:"])),
        set(fld(this, f_DIRECTIONAL_ANIMATIONS), "Directional DLRU"),
        set(fld(this, f_HORIZONTAL_ANIMATIONS), "Horizontal Animations"),
        set(fld(this, f_HORIZONTAL_SPRITE), "Horizontal A=R=Y F=C=X"),
        set(fld(this, f_ROW_NAME), arr(["idle", "walk", "attack", "defeat"])),
        set(fld(this, f__ROW), "_row")]).

    
jmethod('JcSpriteSplitterUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcSpriteSplitterUtil', 'instance'))]).

    
jmethod('JcSpriteSplitterUtil', i, jm_process, [l_imageProcessorInput, l_totalFrames, l_totalAnimations, l_widthReduction, l_heightReduction, l_increaseWidth, l_increaseHeight, l_spriteType, l_visitor],
    [nop,
        local(l_bufferedImage, null),
        local(l_generatedBufferedImageArray, null),
        local(l_bufferedImageArray, send(l_imageProcessorInput, jm_getBufferedImageArray, [])),
        for([local(l_index, 0)], cmp(lt, l_index, alen(l_bufferedImageArray)), [do(pre(l_index, i, 1))], [
            set(l_bufferedImage, idx(l_bufferedImageArray, l_index)),
            do(send(fld(this, f_logUtil), jm_putF, [l_spriteType, this, fld(fld(this, f_commonStrings), f_RUN)])),
            if(eq(l_spriteType, fld(this, f_HORIZONTAL_SPRITE)), [
                local(l_cellHeight, bin(i, div, send(l_bufferedImage, jm_getHeight, []), l_totalAnimations)),
                local(l_cellWidth, bin(i, div, send(l_bufferedImage, jm_getWidth, []), l_totalFrames)),
                local(l_columns, l_totalFrames),
                local(l_rows, l_totalAnimations),
                set(l_generatedBufferedImageArray, newarr([l_rows, l_columns], null)),
                do(send(fld(this, f_logUtil), jm_putF, [cat(str(cat(str(cat(str("Processing Individual Cells columns: "), str(l_columns))), str(" rows: "))), str(l_rows)), this, fld(fld(this, f_commonStrings), f_RUN)])),
                do(send(fld(this, f_logUtil), jm_putF, [cat(str(cat(str(cat(str("Processing Individual Cells cellHeight: "), str(l_cellHeight))), str(" cellWidth: "))), str(l_cellWidth)), this, fld(fld(this, f_commonStrings), f_RUN)])),
                local(l_imageUtil, scall('JcImageUtil', jm_getInstance, [])),
                local(l_nameEnding, null),
                local(l_x, 0),
                local(l_y, 0),
                for([local(l_index2, 0)], cmp(lt, l_index2, l_rows), [do(pre(l_index2, i, 1))], [
                    set(l_y, bin(i, mul, l_cellHeight, l_index2)),
                    for([local(l_index3, 0)], cmp(lt, l_index3, l_columns), [do(pre(l_index3, i, 1))], [
                        set(l_x, bin(i, mul, l_cellWidth, l_index3)),
                        set(idx(idx(l_generatedBufferedImageArray, l_index2), l_index3), send(l_bufferedImage, jm_getSubimage, [bin(i, add, l_x, l_widthReduction), bin(i, add, l_y, l_heightReduction), bin(i, sub, l_cellWidth, bin(i, mul, l_widthReduction, 2)), bin(i, sub, l_cellHeight, bin(i, mul, l_heightReduction, 2))])),
                        if(or(ne(l_increaseWidth, 0), ne(l_increaseHeight, 0)), [
                            set(idx(idx(l_generatedBufferedImageArray, l_index2), l_index3), send(l_imageUtil, jm_createBufferedImageAllowTranslate, [idx(idx(l_generatedBufferedImageArray, l_index2), l_index3), bin(i, add, l_cellWidth, l_increaseWidth), bin(i, add, l_cellHeight, l_increaseHeight), false, true]))], []),
                        set(l_nameEnding, send(send(send(send(new('JcStringMaker', []), jm_appendint, [l_index2]), jm_append, [fld(fld(this, f_commonSeps), f_UNDERSCORE)]), jm_appendint, [l_index3]), jm_toString, [])),
                        do(send(l_visitor, jm_visit, [idx(idx(l_generatedBufferedImageArray, l_index2), l_index3), l_nameEnding, l_index]))])]),
                do(send(fld(this, f_logUtil), jm_putF, ["Processing Rows from Cells", this, fld(fld(this, f_commonStrings), f_RUN)])),
                local(l_imageUnifierProperties, new('JcImageUnifierProperties', [])),
                do(send(l_imageUnifierProperties, jm_setRows, [1])),
                do(send(l_imageUnifierProperties, jm_setColumns, [l_columns])),
                local(l_imageUnifierCell, new('JcImageUnifierCell', [bin(i, sub, l_cellWidth, bin(i, mul, 2, l_widthReduction)), bin(i, sub, l_cellHeight, bin(i, mul, 2, l_heightReduction))])),
                do(send(l_imageUnifierProperties, jm_setImageUnifierCell, [l_imageUnifierCell])),
                for([local(l_index2, 0)], cmp(lt, l_index2, l_rows), [do(pre(l_index2, i, 1))], [
                    set(l_y, bin(i, mul, l_cellHeight, l_index2)),
                    local(l_tempBufferedImageArray, newarr([l_columns], null)),
                    for([local(l_index3, 0)], cmp(lt, l_index3, l_columns), [do(pre(l_index3, i, 1))], [
                        set(idx(l_tempBufferedImageArray, l_index3), idx(idx(l_generatedBufferedImageArray, l_index2), l_index3)),
                        set(l_nameEnding, send(send(send(send(send(new('JcStringMaker', []), jm_appendint, [l_index2]), jm_append, [fld(fld(this, f_commonSeps), f_UNDERSCORE)]), jm_appendint, [1]), jm_append, [fld(this, f__ROW)]), jm_toString, []))]),
                    local(l_generatedBufferedImage, send(scall('JcImageUnifierUtil', jm_getInstance, []), jm_getImage, [l_tempBufferedImageArray, l_imageUnifierProperties])),
                    do(send(l_visitor, jm_visit, [l_generatedBufferedImage, l_nameEnding, l_index]))])], [
                if(eq(l_spriteType, fld(this, f_HORIZONTAL_ANIMATIONS)), [], [
                if(eq(l_spriteType, fld(this, f_DIRECTIONAL_ANIMATIONS)), [
                local(l_totalFrames2, 4),
                local(l_cellHeight, bin(i, div, send(l_bufferedImage, jm_getHeight, []), l_totalFrames2)),
                local(l_cellWidth, bin(i, div, send(l_bufferedImage, jm_getWidth, []), l_totalAnimations)),
                local(l_columns, l_totalAnimations),
                local(l_rows, l_totalFrames2),
                set(l_generatedBufferedImageArray, newarr([l_rows, l_columns], null)),
                do(send(fld(this, f_logUtil), jm_putF, ["Processing Individual Cells for each Direction", this, fld(fld(this, f_commonStrings), f_RUN)])),
                local(l_nameEnding, null),
                local(l_x, 0),
                local(l_y, 0),
                for([local(l_index2, 0)], cmp(lt, l_index2, l_rows), [do(pre(l_index2, i, 1))], [
                    set(l_y, bin(i, mul, l_cellHeight, l_index2)),
                    for([local(l_index3, 0)], cmp(lt, l_index3, l_columns), [do(pre(l_index3, i, 1))], [
                        set(l_x, bin(i, mul, l_cellWidth, l_index3)),
                        set(idx(idx(l_generatedBufferedImageArray, l_index2), l_index3), send(l_bufferedImage, jm_getSubimage, [bin(i, add, l_x, l_widthReduction), bin(i, add, l_y, l_heightReduction), bin(i, sub, l_cellWidth, bin(i, mul, l_widthReduction, 2)), bin(i, sub, l_cellHeight, bin(i, mul, l_heightReduction, 2))])),
                        if(or(ne(l_increaseWidth, 0), ne(l_increaseHeight, 0)), [
                            set(idx(idx(l_generatedBufferedImageArray, l_index2), l_index3), send(scall('JcImageUtil', jm_getInstance, []), jm_createBufferedImageAllowTranslate, [idx(idx(l_generatedBufferedImageArray, l_index2), l_index3), bin(i, add, l_cellWidth, l_increaseWidth), bin(i, add, l_cellHeight, l_increaseHeight), false, true]))], []),
                        set(l_nameEnding, send(send(send(send(new('JcStringMaker', []), jm_append, [idx(fld(fld(this, f_commonStrings), f_DIRECTION_NAME), l_index2)]), jm_append, [fld(fld(this, f_commonSeps), f_UNDERSCORE)]), jm_appendint, [l_index3]), jm_toString, [])),
                        do(send(l_visitor, jm_visit, [idx(idx(l_generatedBufferedImageArray, l_index2), l_index3), l_nameEnding, l_index]))])]),
                local(l_imageUnifierProperties, new('JcImageUnifierProperties', [])),
                do(send(l_imageUnifierProperties, jm_setRows, [1])),
                do(send(l_imageUnifierProperties, jm_setColumns, [l_columns])),
                local(l_imageUnifierCell, new('JcImageUnifierCell', [bin(i, add, bin(i, sub, l_cellWidth, bin(i, mul, 2, l_widthReduction)), l_increaseWidth), bin(i, add, bin(i, sub, l_cellHeight, bin(i, mul, 2, l_heightReduction)), l_increaseHeight)])),
                do(send(l_imageUnifierProperties, jm_setImageUnifierCell, [l_imageUnifierCell])),
                do(send(fld(this, f_logUtil), jm_putF, ["Processing Rows from Cells for each Direction", this, fld(fld(this, f_commonStrings), f_RUN)])),
                for([local(l_index2, 0)], cmp(lt, l_index2, l_rows), [do(pre(l_index2, i, 1))], [
                    set(l_y, bin(i, mul, l_cellHeight, l_index2)),
                    local(l_tempBufferedImageArray, newarr([l_columns], null)),
                    for([local(l_index3, 0)], cmp(lt, l_index3, l_columns), [do(pre(l_index3, i, 1))], [
                        set(idx(l_tempBufferedImageArray, l_index3), idx(idx(l_generatedBufferedImageArray, l_index2), l_index3)),
                        set(l_nameEnding, send(send(send(send(send(new('JcStringMaker', []), jm_append, [idx(fld(fld(this, f_commonStrings), f_DIRECTION_NAME), l_index2)]), jm_append, [fld(fld(this, f_commonSeps), f_UNDERSCORE)]), jm_appendint, [1]), jm_append, [fld(this, f__ROW)]), jm_toString, []))]),
                    local(l_generatedBufferedImage, send(scall('JcImageUnifierUtil', jm_getInstance, []), jm_getImage, [l_tempBufferedImageArray, l_imageUnifierProperties])),
                    do(send(l_visitor, jm_visit, [l_generatedBufferedImage, l_nameEnding, l_index]))])], [])])])])]).

