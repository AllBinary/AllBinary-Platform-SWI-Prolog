% Generated Code Do Not Modify

jclass('JcSpriteSplitterImageJPanel', 'JcJPanel', ['JcImageProcessedVisitor'], [f_logUtil = null, f_commonStrings = null, f_commonSeps = null, f_imageStrings = null, f_imageProcessorInput = null, f_result = null, f_generateJButton = null, f_heightReductionTextField = null, f_increaseHeightTextField = null, f_increaseWidthTextField = null, f_jLabel1 = null, f_jLabel2 = null, f_jLabel3 = null, f_jLabel4 = null, f_jLabel5 = null, f_jLabel6 = null, f_jLabel7 = null, f_jLabel8 = null, f_jPanel1 = null, f_jPanel2 = null, f_spriteTypeJComboBox = null, f_totalAnimationsJComboBox = null, f_totalFramesJComboBox = null, f_widthReductionTextField = null, f_writeOverOriginalJCheckBox = null], [], 'org.allbinary.image.gui', class).

jmethod('JcSpriteSplitterImageJPanel', s, jclinit, [],
    [nop,
        do(scall('JcJPanel', jclinit, []))]).

    
jmethod('JcSpriteSplitterImageJPanel', s, jnew, [l_imageProcessorInput],
    [ret(alloc('JcSpriteSplitterImageJPanel', jinit_JcSpriteSplitterImageJPanel, [l_imageProcessorInput], false))]).

jmethod('JcSpriteSplitterImageJPanel', i, jinit_JcSpriteSplitterImageJPanel, [l_imageProcessorInput],
    [nop,
        do(nv(this, 'JcJPanel', jinit_JcJPanel, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_commonSeps), scall('JcCommonSeps', jm_getInstance, [])),
        set(fld(this, f_imageStrings), scall('JcImageStrings', jm_getInstance, [])),
        do(send(this, jm_initComponents, [])),
        set(fld(this, f_imageProcessorInput), l_imageProcessorInput)]).

    
jmethod('JcSpriteSplitterImageJPanel', i, jm_process, [],
    [nop,
        do(send(anon(1, 'JcAnon_org_allbinary_image_gui_SpriteSplitterImageJPanel_1', 'JcThread', [], [m(jm_run, [], [nop,
                local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
                try([
                    local(l_spriteSplitterUtil, scall('JcSpriteSplitterUtil', jm_getInstance, [])),
                    local(l_spriteType, send(fld(this, f_spriteTypeJComboBox), jm_getSelectedItem, [])),
                    local(l_totalFrames, send(fld(this, f_totalFramesJComboBox), jm_getSelectedItem, [])),
                    local(l_totalAnimations, send(fld(this, f_totalAnimationsJComboBox), jm_getSelectedItem, [])),
                    local(l_widthReduction, send(fld(this, f_widthReductionTextField), jm_getText, [])),
                    local(l_heightReduction, send(fld(this, f_heightReductionTextField), jm_getText, [])),
                    local(l_increaseWidth, send(fld(this, f_increaseWidthTextField), jm_getText, [])),
                    local(l_increaseHeight, send(fld(this, f_increaseHeightTextField), jm_getText, [])),
                    do(send(l_spriteSplitterUtil, jm_process, [send(this, jm_getImageProcessorInput, []), l_totalFrames, l_totalAnimations, l_widthReduction, l_heightReduction, l_increaseWidth, l_increaseHeight, l_spriteType, this]))], [c(['JcException'], l_e, [
                    do(send(l_logUtil, jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), ja(1), fld(fld(this, f_commonStrings), f_RUN), l_e]))])], none)])], []), jm_start, []))]).

    
jmethod('JcSpriteSplitterImageJPanel', i, jm_initComponents, [],
    [nop,
        set(fld(this, f_writeOverOriginalJCheckBox), new('JcJCheckBox', [])),
        set(fld(this, f_widthReductionTextField), new('JcJTextField', [])),
        set(fld(this, f_jLabel5), new('JcJLabel', [])),
        set(fld(this, f_jPanel1), anon(2, 'JcAnon_org_allbinary_image_gui_SpriteSplitterImageJPanel_2', 'JcJPanel', [], [m(jm_paint, [l_graphics], [nop,
                if(ne(fld(this, f_result), null), [
                    do(send(l_graphics, jm_drawImage, [fld(this, f_result), 0, 0, send(fld(this, f_result), jm_getWidth, [null]), send(fld(this, f_result), jm_getHeight, [null]), null]))], [])])], [])),
        set(fld(this, f_jLabel4), new('JcJLabel', [])),
        set(fld(this, f_jLabel6), new('JcJLabel', [])),
        set(fld(this, f_heightReductionTextField), new('JcJTextField', [])),
        set(fld(this, f_generateJButton), new('JcJButton', [])),
        set(fld(this, f_jPanel2), new('JcJPanel', [])),
        set(fld(this, f_jLabel1), new('JcJLabel', [])),
        set(fld(this, f_totalFramesJComboBox), new('JcJComboBox', [])),
        local(l_size, 70),
        local(l_animationStringArray2, newarr([bin(i, sub, l_size, 1)], null)),
        for([local(l_index, 1)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(idx(l_animationStringArray2, bin(i, sub, l_index, 1)), str(l_index))]),
        do(send(fld(this, f_totalFramesJComboBox), jm_setModel, [new('JcDefaultComboBoxModel', [l_animationStringArray2])])),
        set(fld(this, f_jLabel2), new('JcJLabel', [])),
        set(fld(this, f_totalAnimationsJComboBox), new('JcJComboBox', [])),
        local(l_animationStringArray, newarr([bin(i, sub, l_size, 1)], null)),
        for([local(l_index, 1)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(idx(l_animationStringArray, bin(i, sub, l_index, 1)), str(l_index))]),
        do(send(fld(this, f_totalAnimationsJComboBox), jm_setModel, [new('JcDefaultComboBoxModel', [l_animationStringArray])])),
        set(fld(this, f_jLabel3), new('JcJLabel', [])),
        set(fld(this, f_spriteTypeJComboBox), new('JcJComboBox', [])),
        do(send(fld(this, f_spriteTypeJComboBox), jm_setModel, [new('JcDefaultComboBoxModel', [arr([fld(scall('JcSpriteSplitterUtil', jm_getInstance, []), f_DIRECTIONAL_ANIMATIONS), fld(scall('JcSpriteSplitterUtil', jm_getInstance, []), f_HORIZONTAL_ANIMATIONS), fld(scall('JcSpriteSplitterUtil', jm_getInstance, []), f_HORIZONTAL_SPRITE)])])])),
        set(fld(this, f_jLabel7), new('JcJLabel', [])),
        set(fld(this, f_increaseWidthTextField), new('JcJTextField', [])),
        set(fld(this, f_jLabel8), new('JcJLabel', [])),
        set(fld(this, f_increaseHeightTextField), new('JcJTextField', [])),
        do(send(fld(this, f_writeOverOriginalJCheckBox), jm_setText, ["Write Over Original"])),
        do(send(fld(this, f_writeOverOriginalJCheckBox), jm_addActionListener, [anon(3, 'JcAnon_org_allbinary_image_gui_SpriteSplitterImageJPanel_3', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_writeOverOriginalJCheckBoxActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_widthReductionTextField), jm_setText, [fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_ZERO)])),
        do(send(fld(this, f_widthReductionTextField), jm_addActionListener, [anon(4, 'JcAnon_org_allbinary_image_gui_SpriteSplitterImageJPanel_4', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_widthReductionTextFieldActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_jLabel5), jm_setText, ["Less Width:"])),
        do(send(fld(this, f_jLabel4), jm_setText, ["Results:"])),
        local(l_jPanel1Layout, new('JcGroupLayout', [fld(this, f_jPanel1)])),
        do(send(fld(this, f_jPanel1), jm_setLayout, [l_jPanel1Layout])),
        do(send(l_jPanel1Layout, jm_setHorizontalGroup, [send(send(l_jPanel1Layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(l_jPanel1Layout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_jLabel4)]), jm_addGap, [0, 0, sf('JcShort', 'MAX_VALUE')])])])),
        do(send(l_jPanel1Layout, jm_setVerticalGroup, [send(send(l_jPanel1Layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(l_jPanel1Layout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_jLabel4)]), jm_addGap, [0, 184, sf('JcShort', 'MAX_VALUE')])])])),
        do(send(fld(this, f_jLabel6), jm_setText, ["Less Height:"])),
        do(send(fld(this, f_heightReductionTextField), jm_setText, [fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_ZERO)])),
        do(send(fld(this, f_generateJButton), jm_setText, ["Generate"])),
        do(send(fld(this, f_generateJButton), jm_addActionListener, [anon(5, 'JcAnon_org_allbinary_image_gui_SpriteSplitterImageJPanel_5', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_generateJButtonActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_jLabel1), jm_setText, ["Row Total:"])),
        do(send(fld(this, f_totalFramesJComboBox), jm_setSelectedIndex, [1])),
        do(send(fld(this, f_totalFramesJComboBox), jm_addActionListener, [anon(6, 'JcAnon_org_allbinary_image_gui_SpriteSplitterImageJPanel_6', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_totalFramesJComboBoxActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_jLabel2), jm_setText, ["Column Total :"])),
        do(send(fld(this, f_totalAnimationsJComboBox), jm_setSelectedIndex, [3])),
        do(send(fld(this, f_totalAnimationsJComboBox), jm_addActionListener, [anon(7, 'JcAnon_org_allbinary_image_gui_SpriteSplitterImageJPanel_7', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_totalAnimationsJComboBoxActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_jLabel3), jm_setText, ["Type:"])),
        do(send(fld(this, f_spriteTypeJComboBox), jm_addActionListener, [anon(8, 'JcAnon_org_allbinary_image_gui_SpriteSplitterImageJPanel_8', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_spriteTypeJComboBoxActionPerformed, [l_evt]))])], [])])),
        local(l_jPanel2Layout, new('JcGroupLayout', [fld(this, f_jPanel2)])),
        do(send(fld(this, f_jPanel2), jm_setLayout, [l_jPanel2Layout])),
        do(send(l_jPanel2Layout, jm_setHorizontalGroup, [send(send(l_jPanel2Layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_TRAILING), send(send(send(send(send(send(send(send(send(send(send(send(send(send(l_jPanel2Layout, jm_createSequentialGroup, []), jm_addContainerGap, []), jm_addComponent, [fld(this, f_jLabel1)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_totalFramesJComboBox), sf('JcGroupLayout', 'PREFERRED_SIZE'), 48, sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_jLabel2)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_totalAnimationsJComboBox), sf('JcGroupLayout', 'PREFERRED_SIZE'), 39, sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_jLabel3)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_spriteTypeJComboBox), sf('JcGroupLayout', 'PREFERRED_SIZE'), 172, sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addContainerGap, [sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcShort', 'MAX_VALUE')])])])),
        do(send(l_jPanel2Layout, jm_setVerticalGroup, [send(send(l_jPanel2Layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(l_jPanel2Layout, jm_createSequentialGroup, []), jm_addContainerGap, [sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcShort', 'MAX_VALUE')]), jm_addGroup, [send(send(send(send(send(send(send(l_jPanel2Layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_BASELINE)]), jm_addComponent, [fld(this, f_jLabel1)]), jm_addComponent, [fld(this, f_totalFramesJComboBox), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addComponent, [fld(this, f_jLabel2)]), jm_addComponent, [fld(this, f_totalAnimationsJComboBox), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addComponent, [fld(this, f_jLabel3)]), jm_addComponent, [fld(this, f_spriteTypeJComboBox), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')])])])])),
        do(send(fld(this, f_jLabel7), jm_setText, ["More Width:"])),
        do(send(fld(this, f_increaseWidthTextField), jm_setText, [fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_ZERO)])),
        do(send(fld(this, f_increaseWidthTextField), jm_addActionListener, [anon(9, 'JcAnon_org_allbinary_image_gui_SpriteSplitterImageJPanel_9', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_increaseWidthTextFieldActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_jLabel8), jm_setText, ["More Height:"])),
        do(send(fld(this, f_increaseHeightTextField), jm_setText, [fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_ZERO)])),
        local(l_layout, new('JcGroupLayout', [this])),
        do(send(this, jm_setLayout, [l_layout])),
        do(send(l_layout, jm_setHorizontalGroup, [send(send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(l_layout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_jPanel2), sf('JcGroupLayout', 'PREFERRED_SIZE'), 415, sf('JcShort', 'MAX_VALUE')]), jm_addGap, [78, 78, 78])]), jm_addGroup, [send(send(send(send(l_layout, jm_createSequentialGroup, []), jm_addContainerGap, []), jm_addGroup, [send(send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addComponent, [fld(this, f_jPanel1), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcShort', 'MAX_VALUE')]), jm_addGroup, [send(send(send(l_layout, jm_createSequentialGroup, []), jm_addGroup, [send(send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(send(l_layout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_writeOverOriginalJCheckBox)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_generateJButton)])]), jm_addGroup, [send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(l_layout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_jLabel5)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_widthReductionTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), 41, sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_jLabel6)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_heightReductionTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), 46, sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_jLabel7)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_increaseWidthTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), 41, sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_jLabel8)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_increaseHeightTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), 46, sf('JcGroupLayout', 'PREFERRED_SIZE')])])]), jm_addGap, [0, 0, sf('JcShort', 'MAX_VALUE')])])]), jm_addContainerGap, [])])])),
        do(send(l_layout, jm_setVerticalGroup, [send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(send(send(send(send(send(l_layout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_jPanel2), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addGroup, [send(send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_BASELINE)]), jm_addComponent, [fld(this, f_jLabel7)]), jm_addComponent, [fld(this, f_increaseWidthTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), 22, sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addComponent, [fld(this, f_jLabel8)]), jm_addComponent, [fld(this, f_increaseHeightTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')])]), jm_addGroup, [send(send(send(send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_BASELINE)]), jm_addComponent, [fld(this, f_jLabel5)]), jm_addComponent, [fld(this, f_widthReductionTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), 22, sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addComponent, [fld(this, f_jLabel6)]), jm_addComponent, [fld(this, f_heightReductionTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')])])]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addGroup, [send(send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_BASELINE)]), jm_addComponent, [fld(this, f_writeOverOriginalJCheckBox)]), jm_addComponent, [fld(this, f_generateJButton)])]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_jPanel1), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcShort', 'MAX_VALUE')])])]))]).

    
jmethod('JcSpriteSplitterImageJPanel', i, jm_writeOverOriginalJCheckBoxActionPerformed, [l_evt],
    [nop]).

    
jmethod('JcSpriteSplitterImageJPanel', i, jm_generateJButtonActionPerformed, [l_evt],
    [nop,
        do(send(this, jm_process, []))]).

    
jmethod('JcSpriteSplitterImageJPanel', i, jm_spriteTypeJComboBoxActionPerformed, [l_evt],
    [nop,
        local(l_spriteSplitterUtil, scall('JcSpriteSplitterUtil', jm_getInstance, [])),
        do(send(fld(this, f_jLabel1), jm_setText, [idx(fld(l_spriteSplitterUtil, f_ANIMATIONS_LABELS), send(fld(this, f_spriteTypeJComboBox), jm_getSelectedIndex, []))])),
        do(send(fld(this, f_jLabel2), jm_setText, [idx(fld(l_spriteSplitterUtil, f_ANIMATIONS_LABELS), bin(i, add, send(fld(this, f_spriteTypeJComboBox), jm_getSelectedIndex, []), 1))]))]).

    
jmethod('JcSpriteSplitterImageJPanel', i, jm_totalAnimationsJComboBoxActionPerformed, [l_evt],
    [nop]).

    
jmethod('JcSpriteSplitterImageJPanel', i, jm_totalFramesJComboBoxActionPerformed, [l_evt],
    [nop]).

    
jmethod('JcSpriteSplitterImageJPanel', i, jm_widthReductionTextFieldActionPerformed, [l_evt],
    [nop]).

    
jmethod('JcSpriteSplitterImageJPanel', i, jm_increaseWidthTextFieldActionPerformed, [l_evt],
    [nop]).

    
jmethod('JcSpriteSplitterImageJPanel', i, jm_getImageProcessorInput, [],
    [nop,
        ret(fld(this, f_imageProcessorInput))]).

    
jmethod('JcSpriteSplitterImageJPanel', i, jm_setImageProcessorInput, [l_imageProcessorInput],
    [nop,
        set(fld(this, f_imageProcessorInput), l_imageProcessorInput)]).

    
jmethod('JcSpriteSplitterImageJPanel', i, jm_visit, [l_generatedBufferedImage, l_name, l_index],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_VISIT), this, fld(fld(this, f_commonStrings), f_VISIT)])),
        set(fld(this, f_result), l_generatedBufferedImage),
        do(send(send(this, jm_getParent, []), jm_repaint, [])),
        local(l_file, idx(send(fld(this, f_imageProcessorInput), jm_getFiles, []), l_index)),
        if(not(send(fld(this, f_writeOverOriginalJCheckBox), jm_isSelected, [])), [
            local(l_filePath, send(l_file, jm_getAbsolutePath, [])),
            local(l_extensionIndex, send(l_filePath, jm_indexOf, [fld(fld(this, f_imageStrings), f_PNG_EXTENSION)])),
            set(l_filePath, send(send(send(send(send(new('JcStringMaker', []), jm_append, [send(l_filePath, jm_substring, [0, l_extensionIndex])]), jm_append, [fld(fld(this, f_commonSeps), f_UNDERSCORE)]), jm_append, [l_name]), jm_append, [fld(fld(this, f_imageStrings), f_PNG_EXTENSION)]), jm_toString, [])),
            set(l_file, new('JcFile', [l_filePath]))], []),
        local(l_isWritten, scall('JcImageIO', jm_write, [fld(this, f_result), fld(fld(this, f_imageStrings), f_PNG), l_file])),
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(send(new('JcStringMaker', []), jm_append, ["File: "]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_file])]), jm_append, [" Wrote: "]), jm_appendboolean, [l_isWritten]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_RUN)]))]).

jclass('JcAnon_org_allbinary_image_gui_SpriteSplitterImageJPanel_1', 'JcThread', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_SpriteSplitterImageJPanel_2', 'JcJPanel', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_SpriteSplitterImageJPanel_3', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_SpriteSplitterImageJPanel_4', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_SpriteSplitterImageJPanel_5', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_SpriteSplitterImageJPanel_6', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_SpriteSplitterImageJPanel_7', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_SpriteSplitterImageJPanel_8', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_SpriteSplitterImageJPanel_9', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

