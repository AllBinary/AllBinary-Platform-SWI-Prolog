% Generated Code Do Not Modify

jclass('JcCanvasImageJPanel', 'JcJPanel', ['JcImageProcessedVisitor'], [f_logUtil = null, f_commonStrings = null, f_commonSeps = null, f_imageStrings = null, f_imageProcessorInput = null, f_result = null, f_generateJButton = null, f_heightReductionTextField = null, f_heightReductionTextField1 = null, f_jLabel4 = null, f_jLabel5 = null, f_jLabel6 = null, f_jLabel7 = null, f_jLabel8 = null, f_jPanel1 = null, f_jPanel2 = null, f_widthReductionTextField = null, f_widthReductionTextField1 = null, f_writeOverOriginalJCheckBox = null], [], 'org.allbinary.image.gui', class).

jmethod('JcCanvasImageJPanel', s, jclinit, [],
    [nop,
        do(scall('JcJPanel', jclinit, []))]).

    
jmethod('JcCanvasImageJPanel', s, jnew, [l_imageProcessorInput],
    [ret(alloc('JcCanvasImageJPanel', jinit_JcCanvasImageJPanel, [l_imageProcessorInput], false))]).

jmethod('JcCanvasImageJPanel', i, jinit_JcCanvasImageJPanel, [l_imageProcessorInput],
    [nop,
        do(nv(this, 'JcJPanel', jinit_JcJPanel, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_commonSeps), scall('JcCommonSeps', jm_getInstance, [])),
        set(fld(this, f_imageStrings), scall('JcImageStrings', jm_getInstance, [])),
        do(send(this, jm_initComponents, [])),
        set(fld(this, f_imageProcessorInput), l_imageProcessorInput)]).

    
jmethod('JcCanvasImageJPanel', i, jm_process, [],
    [nop,
        do(send(anon(1, 'JcAnon_org_allbinary_image_gui_CanvasImageJPanel_1', 'JcThread', [], [m(jm_run, [], [nop,
                local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
                try([
                    local(l_canvasTrimUtil, scall('JcCanvasTrimUtil', jm_getInstance, [])),
                    local(l_canvasExpandUtil, scall('JcCanvasExpandUtil', jm_getInstance, [])),
                    local(l_leftReduction, send(fld(this, f_widthReductionTextField1), jm_getText, [])),
                    local(l_topReduction, send(fld(this, f_heightReductionTextField1), jm_getText, [])),
                    local(l_widthReduction, send(fld(this, f_widthReductionTextField), jm_getText, [])),
                    local(l_heightReduction, send(fld(this, f_heightReductionTextField), jm_getText, [])),
                    if(or(or(or(cmp(le, l_leftReduction, 0), cmp(le, l_topReduction, 0)), cmp(le, l_widthReduction, 0)), cmp(le, l_heightReduction, 0)), [
                        do(send(l_canvasTrimUtil, jm_process, [send(this, jm_getImageProcessorInput, []), neg(i, l_leftReduction), neg(i, l_topReduction), neg(i, l_widthReduction), neg(i, l_heightReduction), this]))], [
                        do(send(l_canvasExpandUtil, jm_process, [send(this, jm_getImageProcessorInput, []), l_leftReduction, l_topReduction, this]))])], [c(['JcException'], l_e, [
                    do(send(l_logUtil, jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), ja(1), fld(fld(this, f_commonStrings), f_RUN), l_e]))])], none)])], []), jm_start, []))]).

    
jmethod('JcCanvasImageJPanel', i, jm_initComponents, [],
    [nop,
        set(fld(this, f_writeOverOriginalJCheckBox), new('JcJCheckBox', [])),
        set(fld(this, f_jPanel1), anon(2, 'JcAnon_org_allbinary_image_gui_CanvasImageJPanel_2', 'JcJPanel', [], [m(jm_paint, [l_graphics], [nop,
                if(ne(fld(this, f_result), null), [
                    do(send(l_graphics, jm_drawImage, [fld(this, f_result), 0, 0, send(fld(this, f_result), jm_getWidth, [null]), send(fld(this, f_result), jm_getHeight, [null]), null]))], [])])], [])),
        set(fld(this, f_generateJButton), new('JcJButton', [])),
        set(fld(this, f_jLabel4), new('JcJLabel', [])),
        set(fld(this, f_jPanel2), new('JcJPanel', [])),
        set(fld(this, f_jLabel5), new('JcJLabel', [])),
        set(fld(this, f_widthReductionTextField), new('JcJTextField', [])),
        set(fld(this, f_jLabel6), new('JcJLabel', [])),
        set(fld(this, f_heightReductionTextField), new('JcJTextField', [])),
        set(fld(this, f_widthReductionTextField1), new('JcJTextField', [])),
        set(fld(this, f_jLabel7), new('JcJLabel', [])),
        set(fld(this, f_jLabel8), new('JcJLabel', [])),
        set(fld(this, f_heightReductionTextField1), new('JcJTextField', [])),
        do(send(fld(this, f_writeOverOriginalJCheckBox), jm_setSelected, [true])),
        do(send(fld(this, f_writeOverOriginalJCheckBox), jm_setText, ["Write Over Original"])),
        do(send(fld(this, f_writeOverOriginalJCheckBox), jm_addActionListener, [anon(3, 'JcAnon_org_allbinary_image_gui_CanvasImageJPanel_3', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_writeOverOriginalJCheckBoxActionPerformed, [l_evt]))])], [])])),
        local(l_jPanel1Layout, new('JcGroupLayout', [fld(this, f_jPanel1)])),
        do(send(fld(this, f_jPanel1), jm_setLayout, [l_jPanel1Layout])),
        do(send(l_jPanel1Layout, jm_setHorizontalGroup, [send(send(l_jPanel1Layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGap, [0, 0, sf('JcShort', 'MAX_VALUE')])])),
        do(send(l_jPanel1Layout, jm_setVerticalGroup, [send(send(l_jPanel1Layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGap, [0, 196, sf('JcShort', 'MAX_VALUE')])])),
        do(send(fld(this, f_generateJButton), jm_setText, ["Generate"])),
        do(send(fld(this, f_generateJButton), jm_addActionListener, [anon(4, 'JcAnon_org_allbinary_image_gui_CanvasImageJPanel_4', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_generateJButtonActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_jLabel4), jm_setText, ["Results:"])),
        do(send(fld(this, f_jLabel5), jm_setText, ["Right:"])),
        do(send(fld(this, f_widthReductionTextField), jm_setText, [fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_ZERO)])),
        do(send(fld(this, f_widthReductionTextField), jm_addActionListener, [anon(5, 'JcAnon_org_allbinary_image_gui_CanvasImageJPanel_5', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_widthReductionTextFieldActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_jLabel6), jm_setText, ["Bottom"])),
        do(send(fld(this, f_heightReductionTextField), jm_setText, [fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_ZERO)])),
        do(send(fld(this, f_widthReductionTextField1), jm_setText, [fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_ZERO)])),
        do(send(fld(this, f_widthReductionTextField1), jm_addActionListener, [anon(6, 'JcAnon_org_allbinary_image_gui_CanvasImageJPanel_6', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_widthReductionTextField1ActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_jLabel7), jm_setText, ["Top"])),
        do(send(fld(this, f_jLabel8), jm_setText, ["Left:"])),
        do(send(fld(this, f_heightReductionTextField1), jm_setText, [fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_ZERO)])),
        local(l_jPanel2Layout, new('JcGroupLayout', [fld(this, f_jPanel2)])),
        do(send(fld(this, f_jPanel2), jm_setLayout, [l_jPanel2Layout])),
        do(send(l_jPanel2Layout, jm_setHorizontalGroup, [send(send(l_jPanel2Layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(l_jPanel2Layout, jm_createSequentialGroup, []), jm_addContainerGap, []), jm_addComponent, [fld(this, f_jLabel8)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_widthReductionTextField1), sf('JcGroupLayout', 'PREFERRED_SIZE'), 41, sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_jLabel5)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_widthReductionTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), 41, sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_jLabel7)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_heightReductionTextField1), sf('JcGroupLayout', 'PREFERRED_SIZE'), 46, sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_jLabel6)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_heightReductionTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), 46, sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addContainerGap, [140, sf('JcShort', 'MAX_VALUE')])])])),
        do(send(l_jPanel2Layout, jm_setVerticalGroup, [send(send(l_jPanel2Layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_TRAILING), send(send(send(l_jPanel2Layout, jm_createSequentialGroup, []), jm_addGap, [0, 16, sf('JcShort', 'MAX_VALUE')]), jm_addGroup, [send(send(send(send(l_jPanel2Layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(l_jPanel2Layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_BASELINE)]), jm_addComponent, [fld(this, f_jLabel6)]), jm_addComponent, [fld(this, f_heightReductionTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')])]), jm_addGroup, [send(send(send(send(send(l_jPanel2Layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_BASELINE)]), jm_addComponent, [fld(this, f_jLabel8)]), jm_addComponent, [fld(this, f_widthReductionTextField1), sf('JcGroupLayout', 'PREFERRED_SIZE'), 22, sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addComponent, [fld(this, f_jLabel7)]), jm_addComponent, [fld(this, f_heightReductionTextField1), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')])]), jm_addGroup, [send(send(send(l_jPanel2Layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_BASELINE)]), jm_addComponent, [fld(this, f_jLabel5)]), jm_addComponent, [fld(this, f_widthReductionTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), 22, sf('JcGroupLayout', 'PREFERRED_SIZE')])])])])])),
        local(l_layout, new('JcGroupLayout', [this])),
        do(send(this, jm_setLayout, [l_layout])),
        do(send(l_layout, jm_setHorizontalGroup, [send(send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(l_layout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_jPanel2), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcShort', 'MAX_VALUE')]), jm_addGap, [78, 78, 78])]), jm_addGroup, [send(send(send(l_layout, jm_createSequentialGroup, []), jm_addGroup, [send(send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(l_layout, jm_createSequentialGroup, []), jm_addContainerGap, []), jm_addComponent, [fld(this, f_jPanel1), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcShort', 'MAX_VALUE')])]), jm_addGroup, [send(send(send(l_layout, jm_createSequentialGroup, []), jm_addGroup, [send(send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addComponent, [fld(this, f_jLabel4)]), jm_addGroup, [send(send(send(send(l_layout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_writeOverOriginalJCheckBox)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_generateJButton)])])]), jm_addGap, [0, 0, sf('JcShort', 'MAX_VALUE')])])]), jm_addContainerGap, [])])])),
        do(send(l_layout, jm_setVerticalGroup, [send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(send(send(send(send(send(l_layout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_jPanel2), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addGroup, [send(send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addComponent, [fld(this, f_generateJButton)]), jm_addComponent, [fld(this, f_writeOverOriginalJCheckBox)])]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_jLabel4)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_jPanel1), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcShort', 'MAX_VALUE')])])]))]).

    
jmethod('JcCanvasImageJPanel', i, jm_writeOverOriginalJCheckBoxActionPerformed, [l_evt],
    [nop]).

    
jmethod('JcCanvasImageJPanel', i, jm_generateJButtonActionPerformed, [l_evt],
    [nop,
        do(send(this, jm_process, []))]).

    
jmethod('JcCanvasImageJPanel', i, jm_widthReductionTextFieldActionPerformed, [l_evt],
    [nop]).

    
jmethod('JcCanvasImageJPanel', i, jm_widthReductionTextField1ActionPerformed, [l_evt],
    [nop]).

    
jmethod('JcCanvasImageJPanel', i, jm_getImageProcessorInput, [],
    [nop,
        ret(fld(this, f_imageProcessorInput))]).

    
jmethod('JcCanvasImageJPanel', i, jm_setImageProcessorInput, [l_imageProcessorInput],
    [nop,
        set(fld(this, f_imageProcessorInput), l_imageProcessorInput)]).

    
jmethod('JcCanvasImageJPanel', i, jm_visit, [l_generatedBufferedImage, l_name, l_index],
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

jclass('JcAnon_org_allbinary_image_gui_CanvasImageJPanel_1', 'JcThread', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_CanvasImageJPanel_2', 'JcJPanel', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_CanvasImageJPanel_3', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_CanvasImageJPanel_4', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_CanvasImageJPanel_5', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_CanvasImageJPanel_6', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

