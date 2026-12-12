% Generated Code Do Not Modify

jclass('JcImageActionScriptOutputJPanel', 'JcJPanel', [], [f_logUtil = null, f_commonStrings = null, f_capturedImageActionScriptOutputInterface = null, f_capturedImageActionJButton = null, f_capturedImageActionJDialog = null, f_displayJCheckBox = null, f_itemTypesJList = null, f_jLabel1 = null, f_jScrollPane1 = null, f_okJButton = null, f_saveJCheckBox = null, f_titleJLabel = null], [], 'org.allbinary.input.automation.module.actions.script.condition.processors.output', class).

jmethod('JcImageActionScriptOutputJPanel', s, jclinit, [],
    [nop,
        do(scall('JcJPanel', jclinit, []))]).

    
jmethod('JcImageActionScriptOutputJPanel', s, jnew, [l_capturedImageActionScriptOutputInterface],
    [ret(alloc('JcImageActionScriptOutputJPanel', jinit_JcImageActionScriptOutputJPanel, [l_capturedImageActionScriptOutputInterface], false))]).

jmethod('JcImageActionScriptOutputJPanel', i, jinit_JcImageActionScriptOutputJPanel, [l_capturedImageActionScriptOutputInterface],
    [nop,
        do(nv(this, 'JcJPanel', jinit_JcJPanel, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
        do(send(this, jm_initComponents, [])),
        set(fld(this, f_capturedImageActionScriptOutputInterface), l_capturedImageActionScriptOutputInterface),
        do(send(this, jm_set, []))]).

    
jmethod('JcImageActionScriptOutputJPanel', i, jm_set, [],
    [nop,
        do(send(this, jm_setImageTypeJlistModel, [])),
        local(l_imageTypes, send(fld(this, f_capturedImageActionScriptOutputInterface), jm_getImageTypes, [])),
        local(l_vector, send(l_imageTypes, jm_getVector, [])),
        local(l_selectedArray, newarr([send(l_vector, jm_size, [])], 0)),
        local(l_size, send(l_vector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_imageType, send(l_vector, jm_get, [l_index])),
            set(idx(l_selectedArray, post(l_index, i, 1)), send(l_imageType, jm_getIndex, []))]),
        do(send(fld(this, f_itemTypesJList), jm_setSelectedIndices, [l_selectedArray])),
        if(send(fld(this, f_capturedImageActionScriptOutputInterface), jm_isSaved, []), [
            do(send(fld(this, f_saveJCheckBox), jm_setSelected, [true]))], []),
        if(send(fld(this, f_capturedImageActionScriptOutputInterface), jm_isSaved, []), [
            do(send(fld(this, f_displayJCheckBox), jm_setSelected, [true]))], []),
        do(send(fld(this, f_capturedImageActionScriptOutputInterface), jm_log, []))]).

    
jmethod('JcImageActionScriptOutputJPanel', i, jm_update, [],
    [nop,
        local(l_anyType, send(fld(this, f_itemTypesJList), jm_getSelectedValues, [])),
        local(l_imageTypes, scall('JcImageTypes', jm_valueOf, [l_anyType])),
        do(send(fld(this, f_capturedImageActionScriptOutputInterface), jm_setImageTypes, [l_imageTypes])),
        if(send(fld(this, f_saveJCheckBox), jm_isSelected, []), [
            do(send(fld(this, f_capturedImageActionScriptOutputInterface), jm_setSaved, [true]))], [
            do(send(fld(this, f_capturedImageActionScriptOutputInterface), jm_setSaved, [false]))]),
        if(send(fld(this, f_displayJCheckBox), jm_isSelected, []), [
            do(send(fld(this, f_capturedImageActionScriptOutputInterface), jm_setDisplay, [true]))], [
            do(send(fld(this, f_capturedImageActionScriptOutputInterface), jm_setDisplay, [false]))]),
        do(send(fld(this, f_capturedImageActionScriptOutputInterface), jm_log, []))]).

    
jmethod('JcImageActionScriptOutputJPanel', i, jm_setImageTypeJlistModel, [],
    [nop,
        local(l_defaultListModel, new('JcDefaultListModel', [])),
        local(l_vector, scall('JcInputImageType', jm_getAllAsVector, [])),
        local(l_size, send(l_vector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_imageType, send(l_vector, jm_get, [l_index])),
            do(send(l_defaultListModel, jm_addElement, [send(l_imageType, jm_getName, [])]))]),
        do(send(fld(this, f_itemTypesJList), jm_setModel, [l_defaultListModel]))]).

    
jmethod('JcImageActionScriptOutputJPanel', i, jm_getCapturedImageActionJDialog, [],
    [nop,
        ret(fld(this, f_capturedImageActionJDialog))]).

    
jmethod('JcImageActionScriptOutputJPanel', i, jm_setCapturedImageActionJDialog, [l_capturedImageActionJDialog],
    [nop,
        set(fld(this, f_capturedImageActionJDialog), l_capturedImageActionJDialog)]).

    
jmethod('JcImageActionScriptOutputJPanel', i, jm_initComponents, [],
    [nop,
        set(fld(this, f_capturedImageActionJDialog), new('JcJDialog', [])),
        set(fld(this, f_titleJLabel), new('JcJLabel', [])),
        set(fld(this, f_okJButton), new('JcJButton', [])),
        set(fld(this, f_saveJCheckBox), new('JcJCheckBox', [])),
        set(fld(this, f_displayJCheckBox), new('JcJCheckBox', [])),
        set(fld(this, f_jScrollPane1), new('JcJScrollPane', [])),
        set(fld(this, f_itemTypesJList), new('JcJList', [])),
        set(fld(this, f_capturedImageActionJButton), new('JcJButton', [])),
        set(fld(this, f_jLabel1), new('JcJLabel', [])),
        do(send(fld(this, f_capturedImageActionJDialog), jm_setMinimumSize, [new('JcDimension', [250, 250])])),
        do(send(fld(this, f_titleJLabel), jm_setText, ["Image Output Options"])),
        do(send(fld(this, f_okJButton), jm_setText, ["OK"])),
        do(send(fld(this, f_okJButton), jm_addActionListener, [anon(1, 'JcAnon_org_allbinary_input_automation_module_actions_script_condition_processors_output_ImageActionScriptOutputJPanel_1', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_okJButtonActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_saveJCheckBox), jm_setText, ["Save To File"])),
        do(send(fld(this, f_saveJCheckBox), jm_setBorder, [scall('JcBorderFactory', jm_createEmptyBorder, [0, 0, 0, 0])])),
        do(send(fld(this, f_saveJCheckBox), jm_setMargin, [new('JcInsets', [0, 0, 0, 0])])),
        do(send(fld(this, f_displayJCheckBox), jm_setText, ["Display"])),
        do(send(fld(this, f_displayJCheckBox), jm_setBorder, [scall('JcBorderFactory', jm_createEmptyBorder, [0, 0, 0, 0])])),
        do(send(fld(this, f_displayJCheckBox), jm_setMargin, [new('JcInsets', [0, 0, 0, 0])])),
        do(send(fld(this, f_displayJCheckBox), jm_addActionListener, [anon(2, 'JcAnon_org_allbinary_input_automation_module_actions_script_condition_processors_output_ImageActionScriptOutputJPanel_2', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_displayJCheckBoxActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_itemTypesJList), jm_setModel, [anon(3, 'JcAnon_org_allbinary_input_automation_module_actions_script_condition_processors_output_ImageActionScriptOutputJPanel_3', 'JcAbstractListModel', [], [m(jm_getSize, [], [nop,
                ret(alen(fld(ja(3), f_strings)))]), m(jm_getElementAt, [l_i], [nop,
                ret(idx(fld(ja(3), f_strings), l_i))])], [f_strings = arr(["Item 1", "Item 2", "Item 3", "Item 4", "Item 5"])])])),
        do(send(fld(this, f_jScrollPane1), jm_setViewportView, [fld(this, f_itemTypesJList)])),
        local(l_capturedImageActionJDialogLayout, new('JcGroupLayout', [send(fld(this, f_capturedImageActionJDialog), jm_getContentPane, [])])),
        do(send(send(fld(this, f_capturedImageActionJDialog), jm_getContentPane, []), jm_setLayout, [l_capturedImageActionJDialogLayout])),
        do(send(l_capturedImageActionJDialogLayout, jm_setHorizontalGroup, [send(send(l_capturedImageActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(l_capturedImageActionJDialogLayout, jm_createSequentialGroup, []), jm_addGroup, [send(send(send(send(l_capturedImageActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(l_capturedImageActionJDialogLayout, jm_createSequentialGroup, []), jm_addGap, [61, 61, 61]), jm_addComponent, [fld(this, f_titleJLabel)])]), jm_addGroup, [send(send(send(l_capturedImageActionJDialogLayout, jm_createSequentialGroup, []), jm_addContainerGap, []), jm_addGroup, [send(send(send(l_capturedImageActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(l_capturedImageActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addComponent, [fld(this, f_displayJCheckBox)]), jm_addComponent, [fld(this, f_saveJCheckBox), fld(sf('JcGroupLayout', 'Alignment'), f_TRAILING)])]), jm_addGroup, [send(send(send(l_capturedImageActionJDialogLayout, jm_createSequentialGroup, []), jm_addGap, [84, 84, 84]), jm_addComponent, [fld(this, f_okJButton)])])])]), jm_addGroup, [send(send(send(l_capturedImageActionJDialogLayout, jm_createSequentialGroup, []), jm_addContainerGap, []), jm_addComponent, [fld(this, f_jScrollPane1), sf('JcGroupLayout', 'DEFAULT_SIZE'), 216, sf('JcShort', 'MAX_VALUE')])])]), jm_addContainerGap, [])])])),
        do(send(l_capturedImageActionJDialogLayout, jm_setVerticalGroup, [send(send(l_capturedImageActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(send(send(send(send(send(send(send(send(l_capturedImageActionJDialogLayout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_titleJLabel)]), jm_addGap, [5, 5, 5]), jm_addComponent, [fld(this, f_jScrollPane1), sf('JcGroupLayout', 'DEFAULT_SIZE'), 105, sf('JcShort', 'MAX_VALUE')]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_saveJCheckBox)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_displayJCheckBox)]), jm_addGap, [9, 9, 9]), jm_addComponent, [fld(this, f_okJButton)]), jm_addContainerGap, [])])])),
        do(send(this, jm_setMinimumSize, [new('JcDimension', [100, 0])])),
        do(send(fld(this, f_capturedImageActionJButton), jm_setText, ["Edit"])),
        do(send(fld(this, f_capturedImageActionJButton), jm_addActionListener, [anon(4, 'JcAnon_org_allbinary_input_automation_module_actions_script_condition_processors_output_ImageActionScriptOutputJPanel_4', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_capturedImageActionJButtonActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_jLabel1), jm_setText, ["Capture Image:"])),
        local(l_layout, new('JcGroupLayout', [this])),
        do(send(this, jm_setLayout, [l_layout])),
        do(send(l_layout, jm_setHorizontalGroup, [send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(send(l_layout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_jLabel1)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [fld(this, f_capturedImageActionJButton)])])])),
        do(send(l_layout, jm_setVerticalGroup, [send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_BASELINE)]), jm_addComponent, [fld(this, f_jLabel1)]), jm_addComponent, [fld(this, f_capturedImageActionJButton)])])]))]).

    
jmethod('JcImageActionScriptOutputJPanel', i, jm_displayJCheckBoxActionPerformed, [l_evt],
    [nop]).

    
jmethod('JcImageActionScriptOutputJPanel', i, jm_okJButtonActionPerformed, [l_evt],
    [nop,
        do(send(this, jm_update, [])),
        do(send(send(this, jm_getCapturedImageActionJDialog, []), jm_setVisible, [false]))]).

    
jmethod('JcImageActionScriptOutputJPanel', i, jm_capturedImageActionJButtonActionPerformed, [l_evt],
    [nop,
        do(send(send(this, jm_getCapturedImageActionJDialog, []), jm_setVisible, [true]))]).

jclass('JcAnon_org_allbinary_input_automation_module_actions_script_condition_processors_output_ImageActionScriptOutputJPanel_1', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.input.automation.module.actions.script.condition.processors.output', anonymous).

jclass('JcAnon_org_allbinary_input_automation_module_actions_script_condition_processors_output_ImageActionScriptOutputJPanel_2', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.input.automation.module.actions.script.condition.processors.output', anonymous).

jclass('JcAnon_org_allbinary_input_automation_module_actions_script_condition_processors_output_ImageActionScriptOutputJPanel_3', 'JcAbstractListModel', [], [jcap = [], f_strings = null], [], 'org.allbinary.input.automation.module.actions.script.condition.processors.output', anonymous).

jclass('JcAnon_org_allbinary_input_automation_module_actions_script_condition_processors_output_ImageActionScriptOutputJPanel_4', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.input.automation.module.actions.script.condition.processors.output', anonymous).

