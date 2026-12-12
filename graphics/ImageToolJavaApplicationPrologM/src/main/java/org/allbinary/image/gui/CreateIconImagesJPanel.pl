% Generated Code Do Not Modify

jclass('JcCreateIconImagesJPanel', 'JcJPanel', ['JcImageProcessorInputCompositeInterface'], [f_logUtil = null, f_commonStrings = null, f_imageProcessorInput = null, f_aboveJButton = null], [], 'org.allbinary.image.gui', class).

jmethod('JcCreateIconImagesJPanel', s, jclinit, [],
    [nop,
        do(scall('JcJPanel', jclinit, []))]).

    
jmethod('JcCreateIconImagesJPanel', s, jnew, [l_imageProcessorInput],
    [ret(alloc('JcCreateIconImagesJPanel', jinit_JcCreateIconImagesJPanel, [l_imageProcessorInput], false))]).

jmethod('JcCreateIconImagesJPanel', i, jinit_JcCreateIconImagesJPanel, [l_imageProcessorInput],
    [nop,
        do(nv(this, 'JcJPanel', jinit_JcJPanel, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        do(send(this, jm_initComponents, [])),
        set(fld(this, f_imageProcessorInput), l_imageProcessorInput),
        local(l_numberStringArray, newarr([101], null)),
        set(idx(l_numberStringArray, 0), str(neg(i, 1))),
        for([local(l_index, 1)], cmp(lt, l_index, 100), [do(pre(l_index, i, 1))], [
            set(idx(l_numberStringArray, l_index), str(l_index))]),
        local(l_araster, send(idx(send(fld(this, f_imageProcessorInput), jm_getBufferedImageArray, []), 0), jm_getAlphaRaster, [])),
        if(eq(l_araster, null), [
            do(rt(println, [str("there is no Alpha channel!!!!!!!!!")]))], [
            do(rt(println, [str("Alpha channel found !")]))])]).

    
jmethod('JcCreateIconImagesJPanel', i, jm_process, [],
    [nop,
        do(send(anon(1, 'JcAnon_org_allbinary_image_gui_CreateIconImagesJPanel_1', 'JcThread', [], [m(jm_run, [], [nop,
                local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
                try([
                    local(l_imageUtil, scall('JcImageUtil', jm_getInstance, [])),
                    local(l_stringMaker, new('JcStringMaker', [])),
                    local(l_imageProcessorInput, send(this, jm_getImageProcessorInput, [])),
                    local(l_files, send(l_imageProcessorInput, jm_getFiles, [])),
                    local(l_iconWidthList, new('JcBasicArrayListD', [])),
                    local(l_iconHeightList, new('JcBasicArrayListD', [])),
                    do(send(l_iconWidthList, jm_add, [864])),
                    do(send(l_iconHeightList, jm_add, [864])),
                    local(l_ANDROID, "android-icon-"),
                    local(l_IOS, "ios-icon-"),
                    local(l_size, send(l_iconWidthList, jm_size, [])),
                    local(l_width, 0),
                    local(l_height, 0),
                    for([local(l_index2, 0)], cmp(lt, l_index2, l_size), [do(pre(l_index2, i, 1))], [
                        set(l_width, send(send(l_iconWidthList, jm_get, [l_index2]), jm_intValue, [])),
                        set(l_height, send(send(l_iconHeightList, jm_get, [l_index2]), jm_intValue, [])),
                        local(l_generatedBufferedImageArray, send(l_imageUtil, jm_createBufferedImage3, [send(l_imageProcessorInput, jm_getBufferedImageArray, []), l_width, l_height, true])),
                        local(l_imagePersistanceUtil, scall('JcImagePersistanceUtil', jm_getInstance, [])),
                        for([local(l_index, 0)], cmp(lt, l_index, alen(l_generatedBufferedImageArray)), [do(pre(l_index, i, 1))], [
                            local(l_filePath, send(idx(l_files, l_index), jm_getAbsolutePath, [])),
                            local(l_endIndex, sendh(l_filePath, jm_lastIndexOf, [92], ['C'])),
                            local(l_path, send(l_filePath, jm_substring, [0, bin(i, add, l_endIndex, 1)])),
                            do(send(l_stringMaker, jm_delete, [0, send(l_stringMaker, jm_length, [])])),
                            do(send(send(send(send(l_stringMaker, jm_append, [l_path]), jm_append, [l_ANDROID]), jm_appendint, [l_width]), jm_append, [fld(scall('JcCanvasStrings', jm_getInstance, []), f__PNG)])),
                            local(l_newFilePath, send(l_stringMaker, jm_toString, [])),
                            do(send(l_imagePersistanceUtil, jm_saveWithBatik, [scall('JcAbFile', jm_createAbFile, [l_newFilePath]), idx(l_generatedBufferedImageArray, l_index)])),
                            do(send(l_stringMaker, jm_delete, [0, send(l_stringMaker, jm_length, [])])),
                            do(send(send(send(send(l_stringMaker, jm_append, [l_path]), jm_append, [l_IOS]), jm_appendint, [l_width]), jm_append, [fld(scall('JcCanvasStrings', jm_getInstance, []), f__PNG)])),
                            set(l_newFilePath, send(l_stringMaker, jm_toString, [])),
                            do(send(l_imagePersistanceUtil, jm_saveWithBatik, [scall('JcAbFile', jm_createAbFile, [l_newFilePath]), idx(l_generatedBufferedImageArray, l_index)]))])]),
                    do(send(send(this, jm_getParent, []), jm_repaint, []))], [c(['JcException'], l_e, [
                    do(send(l_logUtil, jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), ja(1), fld(fld(this, f_commonStrings), f_RUN), l_e]))])], none)])], []), jm_start, []))]).

    
jmethod('JcCreateIconImagesJPanel', i, jm_getImageProcessorInput, [],
    [nop,
        ret(fld(this, f_imageProcessorInput))]).

    
jmethod('JcCreateIconImagesJPanel', i, jm_setImageProcessorInput, [l_imageProcessorInput],
    [nop,
        set(fld(this, f_imageProcessorInput), l_imageProcessorInput)]).

    
jmethod('JcCreateIconImagesJPanel', i, jm_initComponents, [],
    [nop,
        set(fld(this, f_aboveJButton), new('JcJButton', [])),
        do(send(fld(this, f_aboveJButton), jm_setText, ["Process"])),
        do(send(fld(this, f_aboveJButton), jm_addActionListener, [anon(2, 'JcAnon_org_allbinary_image_gui_CreateIconImagesJPanel_2', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_aboveJButtonActionPerformed, [l_evt]))])], [])])),
        local(l_layout, new('JcGroupLayout', [this])),
        do(send(this, jm_setLayout, [l_layout])),
        do(send(l_layout, jm_setHorizontalGroup, [send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(l_layout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_aboveJButton)]), jm_addGap, [0, 335, sf('JcShort', 'MAX_VALUE')])])])),
        do(send(l_layout, jm_setVerticalGroup, [send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(send(l_layout, jm_createSequentialGroup, []), jm_addContainerGap, []), jm_addComponent, [fld(this, f_aboveJButton)]), jm_addContainerGap, [286, sf('JcShort', 'MAX_VALUE')])])]))]).

    
jmethod('JcCreateIconImagesJPanel', i, jm_aboveJButtonActionPerformed, [l_evt],
    [nop,
        do(send(this, jm_process, []))]).

jclass('JcAnon_org_allbinary_image_gui_CreateIconImagesJPanel_1', 'JcThread', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_CreateIconImagesJPanel_2', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

