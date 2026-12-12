% Generated Code Do Not Modify

jclass('JcRotationImageJPanel', 'JcJPanel', ['JcImageProcessedVisitor'], [f_logUtil = null, f_commonStrings = null, f_imageStrings = null, f_imageProcessorInput = null, f_result = null, f_generateJButton = null, f_jLabel1 = null, f_jLabel2 = null, f_jLabel3 = null, f_jPanel1 = null, f_jPanel2 = null, f_jPanel3 = null, f_totalAngleJComboBox = null, f_writeOverOriginalJCheckBox = null], [], 'org.allbinary.image.gui', class).

jmethod('JcRotationImageJPanel', s, jclinit, [],
    [nop,
        do(scall('JcJPanel', jclinit, []))]).

    
jmethod('JcRotationImageJPanel', s, jnew, [l_imageProcessorInput],
    [ret(alloc('JcRotationImageJPanel', jinit_JcRotationImageJPanel, [l_imageProcessorInput], false))]).

jmethod('JcRotationImageJPanel', i, jinit_JcRotationImageJPanel, [l_imageProcessorInput],
    [nop,
        do(nv(this, 'JcJPanel', jinit_JcJPanel, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_imageStrings), scall('JcImageStrings', jm_getInstance, [])),
        do(send(this, jm_initComponents, [])),
        set(fld(this, f_imageProcessorInput), l_imageProcessorInput)]).

    
jmethod('JcRotationImageJPanel', i, jm_process, [],
    [nop,
        do(send(anon(1, 'JcAnon_org_allbinary_image_gui_RotationImageJPanel_1', 'JcThread', [], [m(jm_run, [], [nop,
                local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
                try([
                    local(l_angleAsString, send(fld(this, f_totalAngleJComboBox), jm_getSelectedItem, [])),
                    do(send(scall('JcImageArrayRotationUtil', jm_getInstance, []), jm_process, [send(this, jm_getImageProcessorInput, []), l_angleAsString, this]))], [c(['JcException'], l_e, [
                    do(send(l_logUtil, jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), ja(1), fld(fld(this, f_commonStrings), f_RUN), l_e]))])], none)])], []), jm_start, []))]).

    
jmethod('JcRotationImageJPanel', i, jm_initComponents, [],
    [nop,
        set(fld(this, f_jPanel1), anon(2, 'JcAnon_org_allbinary_image_gui_RotationImageJPanel_2', 'JcJPanel', [], [m(jm_paint, [l_graphics], [nop,
                if(ne(fld(this, f_result), null), [
                    do(send(l_graphics, jm_drawImage, [fld(this, f_result), 0, 0, send(fld(this, f_result), jm_getWidth, [null]), send(fld(this, f_result), jm_getHeight, [null]), null]))], [])])], [])),
        set(fld(this, f_jPanel2), new('JcJPanel', [])),
        set(fld(this, f_jLabel1), new('JcJLabel', [])),
        set(fld(this, f_generateJButton), new('JcJButton', [])),
        set(fld(this, f_totalAngleJComboBox), new('JcJComboBox', [])),
        set(fld(this, f_jLabel3), new('JcJLabel', [])),
        set(fld(this, f_writeOverOriginalJCheckBox), new('JcJCheckBox', [])),
        set(fld(this, f_jPanel3), new('JcJPanel', [])),
        set(fld(this, f_jLabel2), new('JcJLabel', [])),
        local(l_jPanel1Layout, new('JcGroupLayout', [fld(this, f_jPanel1)])),
        do(send(fld(this, f_jPanel1), jm_setLayout, [l_jPanel1Layout])),
        do(send(l_jPanel1Layout, jm_setHorizontalGroup, [send(send(l_jPanel1Layout, jm_createParallelGroup, [sf('JcGroupLayout', 'LEADING')]), jm_add, [0, 436, sf('JcShort', 'MAX_VALUE')])])),
        do(send(l_jPanel1Layout, jm_setVerticalGroup, [send(send(l_jPanel1Layout, jm_createParallelGroup, [sf('JcGroupLayout', 'LEADING')]), jm_add, [0, 227, sf('JcShort', 'MAX_VALUE')])])),
        do(send(fld(this, f_generateJButton), jm_setText, ["Generate"])),
        do(send(fld(this, f_generateJButton), jm_addActionListener, [anon(3, 'JcAnon_org_allbinary_image_gui_RotationImageJPanel_3', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_generateJButtonActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_totalAngleJComboBox), jm_setModel, [new('JcDefaultComboBoxModel', [arr([fld(fld(this, f_commonStrings), f_UP), fld(fld(this, f_commonStrings), f_DOWN), "-90", "90"])])])),
        do(send(fld(this, f_totalAngleJComboBox), jm_addActionListener, [anon(4, 'JcAnon_org_allbinary_image_gui_RotationImageJPanel_4', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_totalAngleJComboBoxActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_jLabel3), jm_setText, ["Total Angle:"])),
        do(send(fld(this, f_writeOverOriginalJCheckBox), jm_setText, ["Write Over Original"])),
        local(l_jPanel2Layout, new('JcGroupLayout', [fld(this, f_jPanel2)])),
        do(send(fld(this, f_jPanel2), jm_setLayout, [l_jPanel2Layout])),
        do(send(l_jPanel2Layout, jm_setHorizontalGroup, [send(send(l_jPanel2Layout, jm_createParallelGroup, [sf('JcGroupLayout', 'LEADING')]), jm_add, [send(send(send(send(send(send(send(send(send(send(send(send(l_jPanel2Layout, jm_createSequentialGroup, []), jm_add, [8, 8, 8]), jm_add, [fld(this, f_jLabel1)]), jm_addPreferredGap, [sf('JcLayoutStyle', 'RELATED')]), jm_add, [fld(this, f_jLabel3)]), jm_addPreferredGap, [sf('JcLayoutStyle', 'RELATED')]), jm_add, [fld(this, f_totalAngleJComboBox), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addPreferredGap, [sf('JcLayoutStyle', 'RELATED')]), jm_add, [fld(this, f_writeOverOriginalJCheckBox)]), jm_addPreferredGap, [sf('JcLayoutStyle', 'RELATED')]), jm_add, [fld(this, f_generateJButton)]), jm_addContainerGap, [sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcShort', 'MAX_VALUE')])])])),
        do(send(l_jPanel2Layout, jm_setVerticalGroup, [send(send(l_jPanel2Layout, jm_createParallelGroup, [sf('JcGroupLayout', 'LEADING')]), jm_add, [send(send(send(send(send(send(l_jPanel2Layout, jm_createParallelGroup, [sf('JcGroupLayout', 'BASELINE')]), jm_add, [fld(this, f_jLabel1)]), jm_add, [fld(this, f_generateJButton)]), jm_add, [fld(this, f_totalAngleJComboBox), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_add, [fld(this, f_jLabel3)]), jm_add, [fld(this, f_writeOverOriginalJCheckBox)])])])),
        do(send(fld(this, f_jLabel2), jm_setText, ["Results:"])),
        local(l_jPanel3Layout, new('JcGroupLayout', [fld(this, f_jPanel3)])),
        do(send(fld(this, f_jPanel3), jm_setLayout, [l_jPanel3Layout])),
        do(send(l_jPanel3Layout, jm_setHorizontalGroup, [send(send(l_jPanel3Layout, jm_createParallelGroup, [sf('JcGroupLayout', 'LEADING')]), jm_add, [send(send(send(l_jPanel3Layout, jm_createSequentialGroup, []), jm_add, [fld(this, f_jLabel2)]), jm_addContainerGap, [377, sf('JcShort', 'MAX_VALUE')])])])),
        do(send(l_jPanel3Layout, jm_setVerticalGroup, [send(send(l_jPanel3Layout, jm_createParallelGroup, [sf('JcGroupLayout', 'LEADING')]), jm_add, [fld(this, f_jLabel2)])])),
        local(l_layout, new('JcGroupLayout', [this])),
        do(send(this, jm_setLayout, [l_layout])),
        do(send(l_layout, jm_setHorizontalGroup, [send(send(send(send(l_layout, jm_createParallelGroup, [sf('JcGroupLayout', 'LEADING')]), jm_add, [sf('JcGroupLayout', 'TRAILING'), fld(this, f_jPanel2), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcShort', 'MAX_VALUE')]), jm_add, [send(send(send(send(l_layout, jm_createSequentialGroup, []), jm_addContainerGap, []), jm_add, [fld(this, f_jPanel3), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcShort', 'MAX_VALUE')]), jm_addContainerGap, [])]), jm_add, [fld(this, f_jPanel1), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcShort', 'MAX_VALUE')])])),
        do(send(l_layout, jm_setVerticalGroup, [send(send(l_layout, jm_createParallelGroup, [sf('JcGroupLayout', 'LEADING')]), jm_add, [send(send(send(send(send(send(l_layout, jm_createSequentialGroup, []), jm_add, [fld(this, f_jPanel2), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addPreferredGap, [sf('JcLayoutStyle', 'UNRELATED')]), jm_add, [fld(this, f_jPanel3), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addPreferredGap, [sf('JcLayoutStyle', 'RELATED')]), jm_add, [fld(this, f_jPanel1), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcShort', 'MAX_VALUE')])])]))]).

    
jmethod('JcRotationImageJPanel', i, jm_generateJButtonActionPerformed, [l_evt],
    [nop,
        do(send(this, jm_process, []))]).

    
jmethod('JcRotationImageJPanel', i, jm_totalAngleJComboBoxActionPerformed, [l_evt],
    [nop]).

    
jmethod('JcRotationImageJPanel', i, jm_getImageProcessorInput, [],
    [nop,
        ret(fld(this, f_imageProcessorInput))]).

    
jmethod('JcRotationImageJPanel', i, jm_setImageProcessorInput, [l_imageProcessorInput],
    [nop,
        set(fld(this, f_imageProcessorInput), l_imageProcessorInput)]).

    
jmethod('JcRotationImageJPanel', i, jm_visit, [l_generatedBufferedImage, l_name, l_index],
    [nop,
        set(fld(this, f_result), l_generatedBufferedImage),
        do(send(send(this, jm_getParent, []), jm_repaint, [])),
        local(l_file, idx(send(fld(this, f_imageProcessorInput), jm_getFiles, []), l_index)),
        if(not(send(fld(this, f_writeOverOriginalJCheckBox), jm_isSelected, [])), [
            local(l_filePath, send(l_file, jm_getAbsolutePath, [])),
            local(l_extensionIndex, send(l_filePath, jm_indexOf, [fld(fld(this, f_imageStrings), f_PNG_EXTENSION)])),
            set(l_filePath, send(send(send(send(send(new('JcStringMaker', []), jm_append, [send(l_filePath, jm_substring, [0, l_extensionIndex])]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_UNDERSCORE)]), jm_append, [l_name]), jm_append, [fld(fld(this, f_imageStrings), f_PNG_EXTENSION)]), jm_toString, [])),
            set(l_file, new('JcFile', [l_filePath]))], []),
        local(l_isWritten, scall('JcImageIO', jm_write, [fld(this, f_result), fld(fld(this, f_imageStrings), f_PNG), l_file])),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str(cat(str(cat(str("File: "), str(l_file))), str(" Wrote: "))), str(l_isWritten)), this, fld(fld(this, f_commonStrings), f_RUN)]))]).

jclass('JcAnon_org_allbinary_image_gui_RotationImageJPanel_1', 'JcThread', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_RotationImageJPanel_2', 'JcJPanel', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_RotationImageJPanel_3', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_RotationImageJPanel_4', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

