% Generated Code Do Not Modify

jclass('JcResizeImageJPanel', 'JcJPanel', ['JcImageProcessorInputCompositeInterface'], [f_logUtil = null, f_commonStrings = null, f_imageProcessorInput = null, f_aboveJButton = null, f_adjustFor16AboveJButton = null, f_adjustFor16BelowJButton = null, f_floatPercentJTextField = null, f_jComboBox1 = null, f_jLabel1 = null, f_jLabel2 = null, f_jLabel3 = null, f_jTextField1 = null, f_jTextField2 = null, f_updateJButton = null], [], 'org.allbinary.image.gui', class).

jmethod('JcResizeImageJPanel', s, jclinit, [],
    [nop,
        do(scall('JcJPanel', jclinit, []))]).

    
jmethod('JcResizeImageJPanel', s, jnew, [l_imageProcessorInput],
    [ret(alloc('JcResizeImageJPanel', jinit_JcResizeImageJPanel, [l_imageProcessorInput], false))]).

jmethod('JcResizeImageJPanel', i, jinit_JcResizeImageJPanel, [l_imageProcessorInput],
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
        do(send(fld(this, f_jComboBox1), jm_setModel, [new('JcDefaultComboBoxModel', [l_numberStringArray])])),
        local(l_araster, send(idx(send(fld(this, f_imageProcessorInput), jm_getBufferedImageArray, []), 0), jm_getAlphaRaster, [])),
        if(eq(l_araster, null), [
            do(rt(println, [str("there is no Alpha channel!!!!!!!!!")]))], [
            do(rt(println, [str("Alpha channel found !")]))])]).

    
jmethod('JcResizeImageJPanel', i, jm_process, [],
    [nop,
        do(send(anon(1, 'JcAnon_org_allbinary_image_gui_ResizeImageJPanel_1', 'JcThread', [], [m(jm_run, [], [nop,
                local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
                try([
                    local(l_imageUtil, scall('JcImageUtil', jm_getInstance, [])),
                    local(l_percent, send(fld(this, f_jComboBox1), jm_getSelectedItem, [])),
                    local(l_percentAsFloat, scall('JcFloat', jm_parseFloat, [send(fld(this, f_floatPercentJTextField), jm_getText, [])])),
                    local(l_imageProcessorInput, send(this, jm_getImageProcessorInput, [])),
                    local(l_files, send(l_imageProcessorInput, jm_getFiles, [])),
                    local(l_generatedBufferedImageArray, null),
                    if(ne(send(l_percentAsFloat, jm_intValue, []), neg(i, 1)), [
                        set(l_generatedBufferedImageArray, send(l_imageUtil, jm_createBufferedImage2, [send(l_imageProcessorInput, jm_getBufferedImageArray, []), l_percentAsFloat, true]))], [
                        if(ne(send(l_percent, jm_intValue, []), neg(i, 1)), [
                        set(l_generatedBufferedImageArray, send(l_imageUtil, jm_createBufferedImageForResize, [send(l_imageProcessorInput, jm_getBufferedImageArray, []), l_percent, true]))], [
                        local(l_width, send(fld(this, f_jTextField1), jm_getText, [])),
                        local(l_height, send(fld(this, f_jTextField2), jm_getText, [])),
                        set(l_generatedBufferedImageArray, send(l_imageUtil, jm_createBufferedImage3, [send(l_imageProcessorInput, jm_getBufferedImageArray, []), l_width, l_height, true]))])]),
                    local(l_araster, send(idx(l_generatedBufferedImageArray, 0), jm_getAlphaRaster, [])),
                    if(eq(l_araster, null), [
                        do(rt(println, [str("No Alpha Channel In Result")]))], [
                        do(rt(println, [str("Found Alpha Channel In Result")]))]),
                    local(l_imagePersistanceUtil, scall('JcImagePersistanceUtil', jm_getInstance, [])),
                    for([local(l_index, 0)], cmp(lt, l_index, alen(l_generatedBufferedImageArray)), [do(pre(l_index, i, 1))], [
                        do(send(l_imagePersistanceUtil, jm_saveWithBatik, [scall('JcFileWrapperUtil', jm_wrapFile, [idx(l_files, l_index)]), idx(l_generatedBufferedImageArray, l_index)]))]),
                    do(send(send(this, jm_getParent, []), jm_repaint, []))], [c(['JcException'], l_e, [
                    do(send(l_logUtil, jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), ja(1), fld(fld(this, f_commonStrings), f_RUN), l_e]))])], none)])], []), jm_start, []))]).

    
jmethod('JcResizeImageJPanel', i, jm_update, [],
    [nop,
        do(send(anon(2, 'JcAnon_org_allbinary_image_gui_ResizeImageJPanel_2', 'JcThread', [], [m(jm_run, [], [nop,
                local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
                try([
                    local(l_imageProcessorInput, send(this, jm_getImageProcessorInput, [])),
                    local(l_size, alen(send(l_imageProcessorInput, jm_getBufferedImageArray, []))),
                    local(l_bufferedImageArray, send(l_imageProcessorInput, jm_getBufferedImageArray, [])),
                    local(l_bufferedImage, null),
                    for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                        set(l_bufferedImage, idx(l_bufferedImageArray, 0)),
                        do(send(fld(this, f_jTextField1), jm_setText, [str(send(l_bufferedImage, jm_getWidth, []))])),
                        do(send(fld(this, f_jTextField2), jm_setText, [str(send(l_bufferedImage, jm_getHeight, []))]))]),
                    do(send(send(this, jm_getParent, []), jm_repaint, []))], [c(['JcException'], l_e, [
                    do(send(l_logUtil, jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), ja(2), fld(fld(this, f_commonStrings), f_RUN), l_e]))])], none)])], []), jm_start, []))]).

    
jmethod('JcResizeImageJPanel', i, jm_updateFor16Above, [],
    [nop,
        do(send(anon(3, 'JcAnon_org_allbinary_image_gui_ResizeImageJPanel_3', 'JcThread', [], [m(jm_run, [], [nop,
                local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
                try([
                    local(l_imageProcessorInput, send(this, jm_getImageProcessorInput, [])),
                    local(l_size, alen(send(l_imageProcessorInput, jm_getBufferedImageArray, []))),
                    local(l_bufferedImageArray, send(l_imageProcessorInput, jm_getBufferedImageArray, [])),
                    local(l_bufferedImage, null),
                    for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                        set(l_bufferedImage, idx(l_bufferedImageArray, 0)),
                        do(send(fld(this, f_jTextField1), jm_setText, [str(bin(i, mul, bin(i, div, send(l_bufferedImage, jm_getWidth, []), 16), 16))])),
                        do(send(fld(this, f_jTextField2), jm_setText, [str(bin(i, mul, bin(i, div, send(l_bufferedImage, jm_getHeight, []), 16), 16))]))]),
                    do(send(send(this, jm_getParent, []), jm_repaint, []))], [c(['JcException'], l_e, [
                    do(send(l_logUtil, jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), ja(3), fld(fld(this, f_commonStrings), f_RUN), l_e]))])], none)])], []), jm_start, []))]).

    
jmethod('JcResizeImageJPanel', i, jm_updateFor16Below, [],
    [nop,
        do(send(anon(4, 'JcAnon_org_allbinary_image_gui_ResizeImageJPanel_4', 'JcThread', [], [m(jm_run, [], [nop,
                local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
                try([
                    local(l_imageProcessorInput, send(this, jm_getImageProcessorInput, [])),
                    local(l_size, alen(send(l_imageProcessorInput, jm_getBufferedImageArray, []))),
                    local(l_bufferedImageArray, send(l_imageProcessorInput, jm_getBufferedImageArray, [])),
                    local(l_bufferedImage, null),
                    for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                        set(l_bufferedImage, idx(l_bufferedImageArray, 0)),
                        do(send(fld(this, f_jTextField1), jm_setText, [str(bin(i, mul, bin(i, add, bin(i, div, send(l_bufferedImage, jm_getWidth, []), 16), 1), 16))])),
                        do(send(fld(this, f_jTextField2), jm_setText, [str(bin(i, mul, bin(i, add, bin(i, div, send(l_bufferedImage, jm_getHeight, []), 16), 1), 16))]))]),
                    do(send(send(this, jm_getParent, []), jm_repaint, []))], [c(['JcException'], l_e, [
                    do(send(l_logUtil, jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), ja(4), fld(fld(this, f_commonStrings), f_RUN), l_e]))])], none)])], []), jm_start, []))]).

    
jmethod('JcResizeImageJPanel', i, jm_getImageProcessorInput, [],
    [nop,
        ret(fld(this, f_imageProcessorInput))]).

    
jmethod('JcResizeImageJPanel', i, jm_setImageProcessorInput, [l_imageProcessorInput],
    [nop,
        set(fld(this, f_imageProcessorInput), l_imageProcessorInput)]).

    
jmethod('JcResizeImageJPanel', i, jm_initComponents, [],
    [nop,
        set(fld(this, f_jLabel1), new('JcJLabel', [])),
        set(fld(this, f_jComboBox1), new('JcJComboBox', [])),
        set(fld(this, f_aboveJButton), new('JcJButton', [])),
        set(fld(this, f_jTextField1), new('JcJTextField', [])),
        set(fld(this, f_jLabel2), new('JcJLabel', [])),
        set(fld(this, f_jLabel3), new('JcJLabel', [])),
        set(fld(this, f_jTextField2), new('JcJTextField', [])),
        set(fld(this, f_updateJButton), new('JcJButton', [])),
        set(fld(this, f_floatPercentJTextField), new('JcJTextField', [])),
        set(fld(this, f_adjustFor16AboveJButton), new('JcJButton', [])),
        set(fld(this, f_adjustFor16BelowJButton), new('JcJButton', [])),
        do(send(fld(this, f_jLabel1), jm_setText, ["Percent:"])),
        do(send(fld(this, f_jComboBox1), jm_setModel, [new('JcDefaultComboBoxModel', [arr(["Item 1", "Item 2", "Item 3", "Item 4"])])])),
        do(send(fld(this, f_aboveJButton), jm_setText, ["Process"])),
        do(send(fld(this, f_aboveJButton), jm_addActionListener, [anon(5, 'JcAnon_org_allbinary_image_gui_ResizeImageJPanel_5', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_aboveJButtonActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_jLabel2), jm_setText, ["Width:"])),
        do(send(fld(this, f_jLabel3), jm_setText, ["Height:"])),
        do(send(fld(this, f_updateJButton), jm_setText, ["Update"])),
        do(send(fld(this, f_updateJButton), jm_addActionListener, [anon(6, 'JcAnon_org_allbinary_image_gui_ResizeImageJPanel_6', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_updateJButtonActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_floatPercentJTextField), jm_setText, ["-1.000000"])),
        do(send(fld(this, f_floatPercentJTextField), jm_setMinimumSize, [new('JcDimension', [120, 22])])),
        do(send(fld(this, f_adjustFor16AboveJButton), jm_setText, ["Adjust for 16 Above"])),
        do(send(fld(this, f_adjustFor16AboveJButton), jm_addActionListener, [anon(7, 'JcAnon_org_allbinary_image_gui_ResizeImageJPanel_7', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_adjustFor16AboveJButtonActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_adjustFor16BelowJButton), jm_setText, ["Adjust for 16 Below"])),
        do(send(fld(this, f_adjustFor16BelowJButton), jm_addActionListener, [anon(8, 'JcAnon_org_allbinary_image_gui_ResizeImageJPanel_8', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_adjustFor16BelowJButtonActionPerformed, [l_evt]))])], [])])),
        local(l_layout, new('JcGroupLayout', [this])),
        do(send(this, jm_setLayout, [l_layout])),
        do(send(l_layout, jm_setHorizontalGroup, [send(send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(send(send(send(send(send(l_layout, jm_createSequentialGroup, []), jm_addContainerGap, []), jm_addGroup, [send(send(send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addComponent, [fld(this, f_jLabel1)]), jm_addComponent, [fld(this, f_jLabel2)]), jm_addComponent, [fld(this, f_jLabel3)])]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addGroup, [send(send(send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING), false]), jm_addComponent, [fld(this, f_jComboBox1), 0, sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [fld(this, f_jTextField1)]), jm_addComponent, [fld(this, f_jTextField2)])]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_UNRELATED)]), jm_addGroup, [send(send(send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addComponent, [fld(this, f_floatPercentJTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addComponent, [fld(this, f_adjustFor16AboveJButton)]), jm_addComponent, [fld(this, f_adjustFor16BelowJButton)])]), jm_addContainerGap, [sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcShort', 'MAX_VALUE')])]), jm_addGroup, [send(send(send(send(send(l_layout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_updateJButton)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_aboveJButton)]), jm_addGap, [0, 250, sf('JcShort', 'MAX_VALUE')])])])),
        do(send(l_layout, jm_setVerticalGroup, [send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(send(send(send(send(send(send(send(l_layout, jm_createSequentialGroup, []), jm_addContainerGap, []), jm_addGroup, [send(send(send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_BASELINE)]), jm_addComponent, [fld(this, f_jLabel1)]), jm_addComponent, [fld(this, f_jComboBox1), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addComponent, [fld(this, f_floatPercentJTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')])]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addGroup, [send(send(send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_BASELINE)]), jm_addComponent, [fld(this, f_jTextField1), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addComponent, [fld(this, f_jLabel2)]), jm_addComponent, [fld(this, f_adjustFor16AboveJButton)])]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addGroup, [send(send(send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_BASELINE)]), jm_addComponent, [fld(this, f_jLabel3)]), jm_addComponent, [fld(this, f_jTextField2), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addComponent, [fld(this, f_adjustFor16BelowJButton)])]), jm_addGap, [18, 18, 18]), jm_addGroup, [send(send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_BASELINE)]), jm_addComponent, [fld(this, f_aboveJButton)]), jm_addComponent, [fld(this, f_updateJButton)])]), jm_addContainerGap, [175, sf('JcShort', 'MAX_VALUE')])])]))]).

    
jmethod('JcResizeImageJPanel', i, jm_aboveJButtonActionPerformed, [l_evt],
    [nop,
        do(send(this, jm_process, []))]).

    
jmethod('JcResizeImageJPanel', i, jm_updateJButtonActionPerformed, [l_evt],
    [nop,
        do(send(this, jm_update, []))]).

    
jmethod('JcResizeImageJPanel', i, jm_adjustFor16AboveJButtonActionPerformed, [l_evt],
    [nop,
        do(send(this, jm_updateFor16Above, []))]).

    
jmethod('JcResizeImageJPanel', i, jm_adjustFor16BelowJButtonActionPerformed, [l_evt],
    [nop,
        do(send(this, jm_updateFor16Below, []))]).

jclass('JcAnon_org_allbinary_image_gui_ResizeImageJPanel_1', 'JcThread', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_ResizeImageJPanel_2', 'JcThread', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_ResizeImageJPanel_3', 'JcThread', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_ResizeImageJPanel_4', 'JcThread', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_ResizeImageJPanel_5', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_ResizeImageJPanel_6', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_ResizeImageJPanel_7', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_ResizeImageJPanel_8', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

