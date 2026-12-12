% Generated Code Do Not Modify

jclass('JcKeyboardActionScriptInputJPanel', 'JcJPanel', [], [f_logUtil = null, f_commonStrings = null, f_keyActionScriptInputInterface = null, f_addKeyJLabel = null, f_delayBetweenJLabel = null, f_delayJTextField = null, f_holdTimeJLabel = null, f_inputAutomationTypeJComboBox = null, f_inputTypeJLabel = null, f_jLabel1 = null, f_jPanel1 = null, f_keyActionJButton = null, f_keyActionJDialog = null, f_keyIntegerJComboBox = null, f_keyNameJComboBox = null, f_normalJRadioButton = null, f_okJButton = null, f_pressJRadioButton = null, f_releaseJRadioButton = null, f_sequenceJRadioButton = null, f_simultaneousJRadioButton = null, f_testJLabel = null, f_textJTextField = null, f_timeJTextField = null, f_titleJLabel = null], [], 'org.allbinary.input.automation.actions.script.condition.processors.input', class).

jmethod('JcKeyboardActionScriptInputJPanel', s, jclinit, [],
    [nop,
        do(scall('JcJPanel', jclinit, []))]).

    
jmethod('JcKeyboardActionScriptInputJPanel', s, jnew, [l_keyActionScriptInputInterface],
    [ret(alloc('JcKeyboardActionScriptInputJPanel', jinit_JcKeyboardActionScriptInputJPanel, [l_keyActionScriptInputInterface], false))]).

jmethod('JcKeyboardActionScriptInputJPanel', i, jinit_JcKeyboardActionScriptInputJPanel, [l_keyActionScriptInputInterface],
    [nop,
        do(nv(this, 'JcJPanel', jinit_JcJPanel, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
        do(send(this, jm_initComponents, [])),
        set(fld(this, f_keyActionScriptInputInterface), l_keyActionScriptInputInterface),
        local(l_defaultComboBoxModel, new('JcDefaultComboBoxModel', [])),
        do(send(l_defaultComboBoxModel, jm_addElement, [sf('JcTempInputRobotNames', 'DX_NAME')])),
        do(send(l_defaultComboBoxModel, jm_addElement, [sf('JcInputRobot', 'NAME')])),
        do(send(fld(this, f_inputAutomationTypeJComboBox), jm_setModel, [l_defaultComboBoxModel])),
        do(send(fld(this, f_keyNameJComboBox), jm_setModel, [scall('JcKeyNameDefaultComboBoxModelFactory', jm_getInstance, [])])),
        do(send(fld(this, f_keyIntegerJComboBox), jm_setModel, [scall('JcKeyCharDefaultComboBoxModelFactory', jm_getInstance, [])])),
        if(send(fld(this, f_keyActionScriptInputInterface), jm_isNormal, []), [
            do(send(fld(this, f_normalJRadioButton), jm_setSelected, [true])),
            do(send(fld(this, f_pressJRadioButton), jm_setSelected, [false])),
            do(send(fld(this, f_releaseJRadioButton), jm_setSelected, [false]))], [
            if(send(fld(this, f_keyActionScriptInputInterface), jm_isPress, []), [
            do(send(fld(this, f_normalJRadioButton), jm_setSelected, [false])),
            do(send(fld(this, f_pressJRadioButton), jm_setSelected, [true])),
            do(send(fld(this, f_releaseJRadioButton), jm_setSelected, [false]))], [
            if(send(fld(this, f_keyActionScriptInputInterface), jm_isRelease, []), [
            do(send(fld(this, f_normalJRadioButton), jm_setSelected, [false])),
            do(send(fld(this, f_pressJRadioButton), jm_setSelected, [false])),
            do(send(fld(this, f_releaseJRadioButton), jm_setSelected, [true]))], [])])]),
        do(send(this, jm_set, []))]).

    
jmethod('JcKeyboardActionScriptInputJPanel', i, jm_set, [],
    [nop,
        local(l_inputTypeComboBoxModel, send(fld(this, f_inputAutomationTypeJComboBox), jm_getModel, [])),
        do(send(l_inputTypeComboBoxModel, jm_setSelectedItem, [send(send(fld(this, f_keyActionScriptInputInterface), jm_getInputRobotInterface, []), jm_getName, [])])),
        do(send(fld(this, f_textJTextField), jm_setText, [send(fld(this, f_keyActionScriptInputInterface), jm_getText, [])])),
        do(send(fld(this, f_delayJTextField), jm_setText, [str(send(fld(this, f_keyActionScriptInputInterface), jm_getDelayBetweenKeys, []))])),
        do(send(fld(this, f_timeJTextField), jm_setText, [str(send(fld(this, f_keyActionScriptInputInterface), jm_getTime, []))])),
        do(send(fld(this, f_keyActionScriptInputInterface), jm_log, []))]).

    
jmethod('JcKeyboardActionScriptInputJPanel', i, jm_updateInputType, [],
    [nop,
        local(l_comboBoxModel, send(fld(this, f_inputAutomationTypeJComboBox), jm_getModel, [])),
        local(l_selectedItem, send(l_comboBoxModel, jm_getSelectedItem, [])),
        if(not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [l_selectedItem])), [
            do(send(fld(this, f_keyActionScriptInputInterface), jm_setInputRobotInterface, [send(scall('JcInputRobotFactory', jm_getInstance, []), jm_get, [l_selectedItem])]))], [])]).

    
jmethod('JcKeyboardActionScriptInputJPanel', i, jm_getSelectedKey, [],
    [nop,
        local(l_comboBoxModel, send(fld(this, f_keyNameJComboBox), jm_getModel, [])),
        local(l_selectedItem, send(l_comboBoxModel, jm_getSelectedItem, [])),
        if(not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [l_selectedItem])), [
            ret(send(scall('JcKeySingletonFactory', jm_getHashtable, []), jm_get, [l_selectedItem]))], []),
        ret(null)]).

    
jmethod('JcKeyboardActionScriptInputJPanel', i, jm_updateKeys, [],
    [nop,
        local(l_text, send(fld(this, f_textJTextField), jm_getText, [])),
        do(send(fld(this, f_keyActionScriptInputInterface), jm_setText, [l_text]))]).

    
jmethod('JcKeyboardActionScriptInputJPanel', i, jm_update, [],
    [nop,
        do(send(this, jm_updateInputType, [])),
        do(send(this, jm_updateKeys, [])),
        do(send(fld(this, f_keyActionScriptInputInterface), jm_setTime, [send(scall('JcInteger', jm_valueOf, [send(fld(this, f_timeJTextField), jm_getText, [])]), jm_intValue, [])])),
        do(send(fld(this, f_keyActionScriptInputInterface), jm_log, []))]).

    
jmethod('JcKeyboardActionScriptInputJPanel', i, jm_getKeyActionJDialog, [],
    [nop,
        ret(fld(this, f_keyActionJDialog))]).

    
jmethod('JcKeyboardActionScriptInputJPanel', i, jm_setKeyActionJDialog, [l_keyActionJDialog],
    [nop,
        set(fld(this, f_keyActionJDialog), l_keyActionJDialog)]).

    
jmethod('JcKeyboardActionScriptInputJPanel', i, jm_initComponents, [],
    [nop,
        set(fld(this, f_keyActionJDialog), new('JcJDialog', [])),
        set(fld(this, f_titleJLabel), new('JcJLabel', [])),
        set(fld(this, f_addKeyJLabel), new('JcJLabel', [])),
        set(fld(this, f_keyNameJComboBox), new('JcJComboBox', [])),
        set(fld(this, f_timeJTextField), new('JcJTextField', [])),
        set(fld(this, f_holdTimeJLabel), new('JcJLabel', [])),
        set(fld(this, f_inputAutomationTypeJComboBox), new('JcJComboBox', [])),
        set(fld(this, f_inputTypeJLabel), new('JcJLabel', [])),
        set(fld(this, f_delayJTextField), new('JcJTextField', [])),
        set(fld(this, f_delayBetweenJLabel), new('JcJLabel', [])),
        set(fld(this, f_testJLabel), new('JcJLabel', [])),
        set(fld(this, f_textJTextField), new('JcJTextField', [])),
        set(fld(this, f_pressJRadioButton), new('JcJRadioButton', [])),
        set(fld(this, f_releaseJRadioButton), new('JcJRadioButton', [])),
        set(fld(this, f_normalJRadioButton), new('JcJRadioButton', [])),
        set(fld(this, f_simultaneousJRadioButton), new('JcJRadioButton', [])),
        set(fld(this, f_sequenceJRadioButton), new('JcJRadioButton', [])),
        set(fld(this, f_jPanel1), new('JcJPanel', [])),
        set(fld(this, f_okJButton), new('JcJButton', [])),
        set(fld(this, f_keyIntegerJComboBox), new('JcJComboBox', [])),
        set(fld(this, f_keyActionJButton), new('JcJButton', [])),
        set(fld(this, f_jLabel1), new('JcJLabel', [])),
        do(send(fld(this, f_keyActionJDialog), jm_setMinimumSize, [new('JcDimension', [255, 280])])),
        do(send(fld(this, f_titleJLabel), jm_setHorizontalAlignment, [sf('JcSwingConstants', 'CENTER')])),
        do(send(fld(this, f_titleJLabel), jm_setText, ["Keyboard Input Options"])),
        do(send(fld(this, f_addKeyJLabel), jm_setText, ["Add Key:"])),
        do(send(fld(this, f_keyNameJComboBox), jm_addActionListener, [anon(1, 'JcAnon_org_allbinary_input_automation_actions_script_condition_processors_input_KeyboardActionScriptInputJPanel_1', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_keyNameJComboBoxActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_timeJTextField), jm_setText, [fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_ZERO)])),
        do(send(fld(this, f_holdTimeJLabel), jm_setText, ["Hold Time (ms):"])),
        do(send(fld(this, f_inputTypeJLabel), jm_setText, ["Input Type:"])),
        do(send(fld(this, f_delayJTextField), jm_setText, [fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_ZERO)])),
        do(send(fld(this, f_delayBetweenJLabel), jm_setText, ["Delay Between Keys (ms):"])),
        do(send(fld(this, f_testJLabel), jm_setText, ["Text:"])),
        do(send(fld(this, f_textJTextField), jm_setText, [fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_ZERO)])),
        do(send(fld(this, f_pressJRadioButton), jm_setText, ["Press"])),
        do(send(fld(this, f_pressJRadioButton), jm_setBorder, [scall('JcBorderFactory', jm_createEmptyBorder, [0, 0, 0, 0])])),
        do(send(fld(this, f_pressJRadioButton), jm_setMargin, [new('JcInsets', [0, 0, 0, 0])])),
        do(send(fld(this, f_pressJRadioButton), jm_addActionListener, [anon(2, 'JcAnon_org_allbinary_input_automation_actions_script_condition_processors_input_KeyboardActionScriptInputJPanel_2', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_pressJRadioButtonActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_releaseJRadioButton), jm_setText, ["Release"])),
        do(send(fld(this, f_releaseJRadioButton), jm_setBorder, [scall('JcBorderFactory', jm_createEmptyBorder, [0, 0, 0, 0])])),
        do(send(fld(this, f_releaseJRadioButton), jm_setMargin, [new('JcInsets', [0, 0, 0, 0])])),
        do(send(fld(this, f_releaseJRadioButton), jm_addActionListener, [anon(3, 'JcAnon_org_allbinary_input_automation_actions_script_condition_processors_input_KeyboardActionScriptInputJPanel_3', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_releaseJRadioButtonActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_normalJRadioButton), jm_setSelected, [true])),
        do(send(fld(this, f_normalJRadioButton), jm_setText, ["Normal"])),
        do(send(fld(this, f_normalJRadioButton), jm_setBorder, [scall('JcBorderFactory', jm_createEmptyBorder, [0, 0, 0, 0])])),
        do(send(fld(this, f_normalJRadioButton), jm_setMargin, [new('JcInsets', [0, 0, 0, 0])])),
        do(send(fld(this, f_normalJRadioButton), jm_addActionListener, [anon(4, 'JcAnon_org_allbinary_input_automation_actions_script_condition_processors_input_KeyboardActionScriptInputJPanel_4', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_normalJRadioButtonActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_simultaneousJRadioButton), jm_setSelected, [true])),
        do(send(fld(this, f_simultaneousJRadioButton), jm_setText, ["Simultaneous"])),
        do(send(fld(this, f_simultaneousJRadioButton), jm_setBorder, [scall('JcBorderFactory', jm_createEmptyBorder, [0, 0, 0, 0])])),
        do(send(fld(this, f_simultaneousJRadioButton), jm_setMargin, [new('JcInsets', [0, 0, 0, 0])])),
        do(send(fld(this, f_simultaneousJRadioButton), jm_addActionListener, [anon(5, 'JcAnon_org_allbinary_input_automation_actions_script_condition_processors_input_KeyboardActionScriptInputJPanel_5', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_simultaneousJRadioButtonActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_sequenceJRadioButton), jm_setText, ["Sequence"])),
        do(send(fld(this, f_sequenceJRadioButton), jm_setBorder, [scall('JcBorderFactory', jm_createEmptyBorder, [0, 0, 0, 0])])),
        do(send(fld(this, f_sequenceJRadioButton), jm_setMargin, [new('JcInsets', [0, 0, 0, 0])])),
        do(send(fld(this, f_sequenceJRadioButton), jm_addActionListener, [anon(6, 'JcAnon_org_allbinary_input_automation_actions_script_condition_processors_input_KeyboardActionScriptInputJPanel_6', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_sequenceJRadioButtonActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_okJButton), jm_setText, ["OK"])),
        do(send(fld(this, f_okJButton), jm_setHorizontalTextPosition, [sf('JcSwingConstants', 'CENTER')])),
        do(send(fld(this, f_okJButton), jm_addActionListener, [anon(7, 'JcAnon_org_allbinary_input_automation_actions_script_condition_processors_input_KeyboardActionScriptInputJPanel_7', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_okJButtonActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_jPanel1), jm_add, [fld(this, f_okJButton)])),
        do(send(fld(this, f_keyIntegerJComboBox), jm_addActionListener, [anon(8, 'JcAnon_org_allbinary_input_automation_actions_script_condition_processors_input_KeyboardActionScriptInputJPanel_8', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_keyIntegerJComboBoxActionPerformed, [l_evt]))])], [])])),
        local(l_keyActionJDialogLayout, new('JcGroupLayout', [send(fld(this, f_keyActionJDialog), jm_getContentPane, [])])),
        do(send(send(fld(this, f_keyActionJDialog), jm_getContentPane, []), jm_setLayout, [l_keyActionJDialogLayout])),
        do(send(l_keyActionJDialogLayout, jm_setHorizontalGroup, [send(send(send(send(l_keyActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(send(l_keyActionJDialogLayout, jm_createSequentialGroup, []), jm_addContainerGap, []), jm_addGroup, [send(send(send(send(send(send(send(l_keyActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(send(l_keyActionJDialogLayout, jm_createSequentialGroup, []), jm_addGroup, [send(send(send(l_keyActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING), false]), jm_addComponent, [fld(this, f_addKeyJLabel), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [fld(this, f_inputTypeJLabel), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcShort', 'MAX_VALUE')])]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addGroup, [send(send(send(send(l_keyActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_TRAILING)]), jm_addComponent, [fld(this, f_inputAutomationTypeJComboBox), 0, 148, sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [fld(this, f_textJTextField), fld(sf('JcGroupLayout', 'Alignment'), f_LEADING), sf('JcGroupLayout', 'DEFAULT_SIZE'), 148, sf('JcShort', 'MAX_VALUE')]), jm_addGroup, [send(send(send(send(l_keyActionJDialogLayout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_keyNameJComboBox), 0, 101, sf('JcShort', 'MAX_VALUE')]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_keyIntegerJComboBox), sf('JcGroupLayout', 'PREFERRED_SIZE'), 41, sf('JcGroupLayout', 'PREFERRED_SIZE')])])])]), jm_addComponent, [fld(this, f_testJLabel), sf('JcGroupLayout', 'PREFERRED_SIZE'), 60, sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addGroup, [send(send(send(send(send(send(send(l_keyActionJDialogLayout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_normalJRadioButton)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_pressJRadioButton)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_releaseJRadioButton)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED), 48, sf('JcGroupLayout', 'PREFERRED_SIZE')])]), jm_addGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_TRAILING), send(send(send(send(l_keyActionJDialogLayout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_holdTimeJLabel)]), jm_addGap, [22, 22, 22]), jm_addComponent, [fld(this, f_timeJTextField), sf('JcGroupLayout', 'DEFAULT_SIZE'), 113, sf('JcShort', 'MAX_VALUE')])]), jm_addGroup, [send(send(send(send(l_keyActionJDialogLayout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_delayBetweenJLabel)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED), 15, sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [fld(this, f_delayJTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), 68, sf('JcGroupLayout', 'PREFERRED_SIZE')])]), jm_addGroup, [send(send(send(send(l_keyActionJDialogLayout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_simultaneousJRadioButton)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_sequenceJRadioButton)])])]), jm_addContainerGap, [])]), jm_addComponent, [fld(this, f_titleJLabel), fld(sf('JcGroupLayout', 'Alignment'), f_TRAILING), sf('JcGroupLayout', 'DEFAULT_SIZE'), 229, sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [fld(this, f_jPanel1), sf('JcGroupLayout', 'DEFAULT_SIZE'), 229, sf('JcShort', 'MAX_VALUE')])])),
        do(send(l_keyActionJDialogLayout, jm_setVerticalGroup, [send(send(l_keyActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(l_keyActionJDialogLayout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_titleJLabel)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addGroup, [send(send(send(l_keyActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_BASELINE)]), jm_addComponent, [fld(this, f_inputTypeJLabel)]), jm_addComponent, [fld(this, f_inputAutomationTypeJComboBox), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')])]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addGroup, [send(send(send(send(l_keyActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_BASELINE)]), jm_addComponent, [fld(this, f_addKeyJLabel)]), jm_addComponent, [fld(this, f_keyIntegerJComboBox), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addComponent, [fld(this, f_keyNameJComboBox), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')])]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addGroup, [send(send(send(l_keyActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_BASELINE)]), jm_addComponent, [fld(this, f_testJLabel)]), jm_addComponent, [fld(this, f_textJTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')])]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addGroup, [send(send(send(send(l_keyActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_BASELINE)]), jm_addComponent, [fld(this, f_pressJRadioButton)]), jm_addComponent, [fld(this, f_normalJRadioButton)]), jm_addComponent, [fld(this, f_releaseJRadioButton)])]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addGroup, [send(send(send(l_keyActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_BASELINE)]), jm_addComponent, [fld(this, f_holdTimeJLabel)]), jm_addComponent, [fld(this, f_timeJTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')])]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addGroup, [send(send(send(l_keyActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_BASELINE)]), jm_addComponent, [fld(this, f_delayBetweenJLabel)]), jm_addComponent, [fld(this, f_delayJTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')])]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addGroup, [send(send(send(l_keyActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_BASELINE)]), jm_addComponent, [fld(this, f_simultaneousJRadioButton)]), jm_addComponent, [fld(this, f_sequenceJRadioButton)])]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_jPanel1), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addContainerGap, [])])])),
        do(send(this, jm_setMinimumSize, [new('JcDimension', [100, 0])])),
        do(send(fld(this, f_keyActionJButton), jm_setText, ["Edit"])),
        do(send(fld(this, f_keyActionJButton), jm_addActionListener, [anon(9, 'JcAnon_org_allbinary_input_automation_actions_script_condition_processors_input_KeyboardActionScriptInputJPanel_9', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_keyActionJButtonActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_jLabel1), jm_setText, ["Key:"])),
        local(l_layout, new('JcGroupLayout', [this])),
        do(send(this, jm_setLayout, [l_layout])),
        do(send(l_layout, jm_setHorizontalGroup, [send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(send(l_layout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_jLabel1)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED), 49, sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [fld(this, f_keyActionJButton)])])])),
        do(send(l_layout, jm_setVerticalGroup, [send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_BASELINE)]), jm_addComponent, [fld(this, f_jLabel1)]), jm_addComponent, [fld(this, f_keyActionJButton)])])]))]).

    
jmethod('JcKeyboardActionScriptInputJPanel', i, jm_prependText, [l_integer],
    [nop,
        if(ne(l_integer, null), [
            local(l_newKey, cat(str(cat(str("&#"), str(send(l_integer, jm_toString, [])))), str(";"))),
            do(send(fld(this, f_textJTextField), jm_setText, [cat(str(l_newKey), str(send(fld(this, f_textJTextField), jm_getText, [])))]))], [])]).

    
jmethod('JcKeyboardActionScriptInputJPanel', i, jm_keyIntegerJComboBoxActionPerformed, [l_evt],
    [nop,
        do(send(fld(this, f_keyIntegerJComboBox), jm_getSelectedIndex, [])),
        do(send(fld(this, f_keyNameJComboBox), jm_setSelectedIndex, [send(fld(this, f_keyIntegerJComboBox), jm_getSelectedIndex, [])]))]).

    
jmethod('JcKeyboardActionScriptInputJPanel', i, jm_sequenceJRadioButtonActionPerformed, [l_evt],
    [nop,
        if(send(fld(this, f_sequenceJRadioButton), jm_isSelected, []), [
            do(send(fld(this, f_delayJTextField), jm_setText, [fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_ONE)])),
            do(send(fld(this, f_simultaneousJRadioButton), jm_setSelected, [false]))], [])]).

    
jmethod('JcKeyboardActionScriptInputJPanel', i, jm_simultaneousJRadioButtonActionPerformed, [l_evt],
    [nop,
        if(send(fld(this, f_simultaneousJRadioButton), jm_isSelected, []), [
            do(send(fld(this, f_delayJTextField), jm_setText, [fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_ZERO)])),
            do(send(fld(this, f_sequenceJRadioButton), jm_setSelected, [false]))], [])]).

    
jmethod('JcKeyboardActionScriptInputJPanel', i, jm_keyNameJComboBoxActionPerformed, [l_evt],
    [nop,
        local(l_integer, send(this, jm_getSelectedKey, [])),
        do(send(this, jm_prependText, [l_integer])),
        do(send(fld(this, f_keyIntegerJComboBox), jm_setSelectedIndex, [send(fld(this, f_keyNameJComboBox), jm_getSelectedIndex, [])]))]).

    
jmethod('JcKeyboardActionScriptInputJPanel', i, jm_okJButtonActionPerformed, [l_evt],
    [nop,
        try([
            do(send(this, jm_update, [])),
            do(send(send(this, jm_getKeyActionJDialog, []), jm_setVisible, [false]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "okButtonActionPerformed", l_e]))])], none)]).

    
jmethod('JcKeyboardActionScriptInputJPanel', i, jm_keyActionJButtonActionPerformed, [l_evt],
    [nop,
        do(send(send(this, jm_getKeyActionJDialog, []), jm_setVisible, [true]))]).

    
jmethod('JcKeyboardActionScriptInputJPanel', i, jm_normalJRadioButtonActionPerformed, [l_evt],
    [nop,
        if(send(fld(this, f_normalJRadioButton), jm_isSelected, []), [
            do(send(fld(this, f_keyActionScriptInputInterface), jm_setNormal, [])),
            do(send(fld(this, f_pressJRadioButton), jm_setSelected, [false])),
            do(send(fld(this, f_releaseJRadioButton), jm_setSelected, [false]))], [])]).

    
jmethod('JcKeyboardActionScriptInputJPanel', i, jm_releaseJRadioButtonActionPerformed, [l_evt],
    [nop,
        if(send(fld(this, f_releaseJRadioButton), jm_isSelected, []), [
            do(send(fld(this, f_keyActionScriptInputInterface), jm_setRelease, [true])),
            do(send(fld(this, f_keyActionScriptInputInterface), jm_setPress, [false])),
            do(send(fld(this, f_pressJRadioButton), jm_setSelected, [false])),
            do(send(fld(this, f_normalJRadioButton), jm_setSelected, [false]))], [])]).

    
jmethod('JcKeyboardActionScriptInputJPanel', i, jm_pressJRadioButtonActionPerformed, [l_evt],
    [nop,
        if(send(fld(this, f_pressJRadioButton), jm_isSelected, []), [
            do(send(fld(this, f_keyActionScriptInputInterface), jm_setPress, [true])),
            do(send(fld(this, f_keyActionScriptInputInterface), jm_setRelease, [false])),
            do(send(fld(this, f_releaseJRadioButton), jm_setSelected, [false])),
            do(send(fld(this, f_normalJRadioButton), jm_setSelected, [false]))], [])]).

jclass('JcAnon_org_allbinary_input_automation_actions_script_condition_processors_input_KeyboardActionScriptInputJPanel_1', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.input.automation.actions.script.condition.processors.input', anonymous).

jclass('JcAnon_org_allbinary_input_automation_actions_script_condition_processors_input_KeyboardActionScriptInputJPanel_2', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.input.automation.actions.script.condition.processors.input', anonymous).

jclass('JcAnon_org_allbinary_input_automation_actions_script_condition_processors_input_KeyboardActionScriptInputJPanel_3', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.input.automation.actions.script.condition.processors.input', anonymous).

jclass('JcAnon_org_allbinary_input_automation_actions_script_condition_processors_input_KeyboardActionScriptInputJPanel_4', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.input.automation.actions.script.condition.processors.input', anonymous).

jclass('JcAnon_org_allbinary_input_automation_actions_script_condition_processors_input_KeyboardActionScriptInputJPanel_5', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.input.automation.actions.script.condition.processors.input', anonymous).

jclass('JcAnon_org_allbinary_input_automation_actions_script_condition_processors_input_KeyboardActionScriptInputJPanel_6', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.input.automation.actions.script.condition.processors.input', anonymous).

jclass('JcAnon_org_allbinary_input_automation_actions_script_condition_processors_input_KeyboardActionScriptInputJPanel_7', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.input.automation.actions.script.condition.processors.input', anonymous).

jclass('JcAnon_org_allbinary_input_automation_actions_script_condition_processors_input_KeyboardActionScriptInputJPanel_8', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.input.automation.actions.script.condition.processors.input', anonymous).

jclass('JcAnon_org_allbinary_input_automation_actions_script_condition_processors_input_KeyboardActionScriptInputJPanel_9', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.input.automation.actions.script.condition.processors.input', anonymous).

