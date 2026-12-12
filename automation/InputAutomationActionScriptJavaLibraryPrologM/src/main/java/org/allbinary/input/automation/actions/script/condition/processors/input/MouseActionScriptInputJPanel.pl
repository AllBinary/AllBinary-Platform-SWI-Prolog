% Generated Code Do Not Modify

jclass('JcMouseActionScriptInputJPanel', 'JcJPanel', [], [f_logUtil = null, f_commonStrings = null, f_mouseActionScriptInputInterface = null, f_button1JCheckBox = null, f_button2JCheckBox = null, f_inputAutomationTypeJComboBox = null, f_inputTypeJLabel = null, f_jLabel1 = null, f_jLabel2 = null, f_jLabel3 = null, f_jLabel4 = null, f_jLabel5 = null, f_jLabel6 = null, f_mouseActionJButton = null, f_mouseActionJDialog = null, f_mouseDelayJTextField = null, f_mouseXJTextField = null, f_mouseYJTextField = null, f_okJButton = null, f_titleJLabel = null], [], 'org.allbinary.input.automation.actions.script.condition.processors.input', class).

jmethod('JcMouseActionScriptInputJPanel', s, jclinit, [],
    [nop,
        do(scall('JcJPanel', jclinit, []))]).

    
jmethod('JcMouseActionScriptInputJPanel', s, jnew, [l_mouseActionScriptInputInterface],
    [ret(alloc('JcMouseActionScriptInputJPanel', jinit_JcMouseActionScriptInputJPanel, [l_mouseActionScriptInputInterface], false))]).

jmethod('JcMouseActionScriptInputJPanel', i, jinit_JcMouseActionScriptInputJPanel, [l_mouseActionScriptInputInterface],
    [nop,
        do(nv(this, 'JcJPanel', jinit_JcJPanel, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str(fld(scall('JcCommonLabels', jm_getInstance, []), f_START)), str(l_mouseActionScriptInputInterface)), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
        do(send(this, jm_initComponents, [])),
        set(fld(this, f_mouseActionScriptInputInterface), l_mouseActionScriptInputInterface),
        local(l_defaultComboBoxModel, new('JcDefaultComboBoxModel', [])),
        do(send(l_defaultComboBoxModel, jm_addElement, [sf('JcTempInputRobotNames', 'LOW_NAME')])),
        do(send(l_defaultComboBoxModel, jm_addElement, [sf('JcTempInputRobotNames', 'SYS_NAME')])),
        do(send(l_defaultComboBoxModel, jm_addElement, [sf('JcInputRobot', 'NAME')])),
        do(send(fld(this, f_inputAutomationTypeJComboBox), jm_setModel, [l_defaultComboBoxModel])),
        do(send(this, jm_set, []))]).

    
jmethod('JcMouseActionScriptInputJPanel', i, jm_set, [],
    [nop,
        local(l_inputTypeComboBoxModel, send(fld(this, f_inputAutomationTypeJComboBox), jm_getModel, [])),
        do(send(l_inputTypeComboBoxModel, jm_setSelectedItem, [send(send(fld(this, f_mouseActionScriptInputInterface), jm_getInputRobotInterface, []), jm_getName, [])])),
        if(ne(bin(i, and, send(fld(this, f_mouseActionScriptInputInterface), jm_getButtonClicks, []), sf('JcInputEvent', 'BUTTON1_MASK')), 0), [
            do(send(fld(this, f_button1JCheckBox), jm_setSelected, [true]))], [
            do(send(fld(this, f_button1JCheckBox), jm_setSelected, [false]))]),
        if(ne(bin(i, and, send(fld(this, f_mouseActionScriptInputInterface), jm_getButtonClicks, []), sf('JcInputEvent', 'BUTTON2_MASK')), 0), [
            do(send(fld(this, f_button2JCheckBox), jm_setSelected, [true]))], [
            do(send(fld(this, f_button2JCheckBox), jm_setSelected, [false]))]),
        do(send(fld(this, f_mouseDelayJTextField), jm_setText, [str(send(fld(this, f_mouseActionScriptInputInterface), jm_getTime, []))])),
        do(send(fld(this, f_mouseXJTextField), jm_setText, [str(fld(send(fld(this, f_mouseActionScriptInputInterface), jm_getPoint, []), f_x))])),
        do(send(fld(this, f_mouseYJTextField), jm_setText, [str(fld(send(fld(this, f_mouseActionScriptInputInterface), jm_getPoint, []), f_y))])),
        do(send(fld(this, f_mouseActionScriptInputInterface), jm_log, []))]).

    
jmethod('JcMouseActionScriptInputJPanel', i, jm_updateInputType, [],
    [nop,
        local(l_comboBoxModel, send(fld(this, f_inputAutomationTypeJComboBox), jm_getModel, [])),
        local(l_selectedItem, send(l_comboBoxModel, jm_getSelectedItem, [])),
        if(not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [l_selectedItem])), [
            do(send(fld(this, f_mouseActionScriptInputInterface), jm_setInputRobotInterface, [send(scall('JcInputRobotFactory', jm_getInstance, []), jm_get, [l_selectedItem])]))], [])]).

    
jmethod('JcMouseActionScriptInputJPanel', i, jm_update, [],
    [nop,
        do(send(this, jm_updateInputType, [])),
        do(send(fld(this, f_mouseActionScriptInputInterface), jm_setTime, [scall('JcInteger', jm_valueOf, [send(fld(this, f_mouseDelayJTextField), jm_getText, [])])])),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str("Button State: "), str(send(fld(this, f_mouseActionScriptInputInterface), jm_getButtonClicks, []))), this, "update"])),
        if(send(fld(this, f_button1JCheckBox), jm_isSelected, []), [
            if(eq(bin(i, and, send(fld(this, f_mouseActionScriptInputInterface), jm_getButtonClicks, []), sf('JcInputEvent', 'BUTTON1_MASK')), 0), [
                do(send(fld(this, f_mouseActionScriptInputInterface), jm_setButtonClicks, [bin(i, or, send(fld(this, f_mouseActionScriptInputInterface), jm_getButtonClicks, []), sf('JcInputEvent', 'BUTTON1_MASK'))])),
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Button 1 Selected: "), str(send(fld(this, f_mouseActionScriptInputInterface), jm_getButtonClicks, []))), this, "update"]))], [])], [
            if(ne(bin(i, and, send(fld(this, f_mouseActionScriptInputInterface), jm_getButtonClicks, []), sf('JcInputEvent', 'BUTTON1_MASK')), 0), [
                do(send(fld(this, f_mouseActionScriptInputInterface), jm_setButtonClicks, [bin(i, xor, send(fld(this, f_mouseActionScriptInputInterface), jm_getButtonClicks, []), sf('JcInputEvent', 'BUTTON1_MASK'))])),
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Button 1 Deselected: "), str(send(fld(this, f_mouseActionScriptInputInterface), jm_getButtonClicks, []))), this, "update"]))], [])]),
        if(send(fld(this, f_button2JCheckBox), jm_isSelected, []), [
            if(eq(bin(i, and, send(fld(this, f_mouseActionScriptInputInterface), jm_getButtonClicks, []), sf('JcInputEvent', 'BUTTON2_MASK')), 0), [
                do(send(fld(this, f_mouseActionScriptInputInterface), jm_setButtonClicks, [bin(i, or, send(fld(this, f_mouseActionScriptInputInterface), jm_getButtonClicks, []), sf('JcInputEvent', 'BUTTON2_MASK'))])),
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Button 2 Selected: "), str(send(fld(this, f_mouseActionScriptInputInterface), jm_getButtonClicks, []))), this, "update"]))], [])], [
            if(ne(bin(i, and, send(fld(this, f_mouseActionScriptInputInterface), jm_getButtonClicks, []), sf('JcInputEvent', 'BUTTON2_MASK')), 0), [
                do(send(fld(this, f_mouseActionScriptInputInterface), jm_setButtonClicks, [bin(i, xor, send(fld(this, f_mouseActionScriptInputInterface), jm_getButtonClicks, []), sf('JcInputEvent', 'BUTTON2_MASK'))])),
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Button 2 Deselected: "), str(send(fld(this, f_mouseActionScriptInputInterface), jm_getButtonClicks, []))), this, "update"]))], [])]),
        local(l_mouseXString, send(fld(this, f_mouseXJTextField), jm_getText, [])),
        if(and(not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [l_mouseXString])), send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isNumber, [l_mouseXString])), [
            set(fld(send(fld(this, f_mouseActionScriptInputInterface), jm_getPoint, []), f_x), scall('JcInteger', jm_parseInt, [l_mouseXString]))], []),
        local(l_mouseYString, send(fld(this, f_mouseYJTextField), jm_getText, [])),
        if(and(not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [l_mouseYString])), send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isNumber, [l_mouseYString])), [
            set(fld(send(fld(this, f_mouseActionScriptInputInterface), jm_getPoint, []), f_y), scall('JcInteger', jm_parseInt, [l_mouseYString]))], []),
        do(send(fld(this, f_mouseActionScriptInputInterface), jm_log, []))]).

    
jmethod('JcMouseActionScriptInputJPanel', i, jm_getMouseActionJDialog, [],
    [nop,
        ret(fld(this, f_mouseActionJDialog))]).

    
jmethod('JcMouseActionScriptInputJPanel', i, jm_setMouseActionJDialog, [l_mouseActionJDialog],
    [nop,
        set(fld(this, f_mouseActionJDialog), l_mouseActionJDialog)]).

    
jmethod('JcMouseActionScriptInputJPanel', i, jm_initComponents, [],
    [nop,
        set(fld(this, f_mouseActionJDialog), new('JcJDialog', [])),
        set(fld(this, f_titleJLabel), new('JcJLabel', [])),
        set(fld(this, f_okJButton), new('JcJButton', [])),
        set(fld(this, f_jLabel2), new('JcJLabel', [])),
        set(fld(this, f_jLabel3), new('JcJLabel', [])),
        set(fld(this, f_button1JCheckBox), new('JcJCheckBox', [])),
        set(fld(this, f_button2JCheckBox), new('JcJCheckBox', [])),
        set(fld(this, f_jLabel4), new('JcJLabel', [])),
        set(fld(this, f_mouseXJTextField), new('JcJTextField', [])),
        set(fld(this, f_jLabel5), new('JcJLabel', [])),
        set(fld(this, f_mouseYJTextField), new('JcJTextField', [])),
        set(fld(this, f_inputTypeJLabel), new('JcJLabel', [])),
        set(fld(this, f_inputAutomationTypeJComboBox), new('JcJComboBox', [])),
        set(fld(this, f_jLabel6), new('JcJLabel', [])),
        set(fld(this, f_mouseDelayJTextField), new('JcJTextField', [])),
        set(fld(this, f_mouseActionJButton), new('JcJButton', [])),
        set(fld(this, f_jLabel1), new('JcJLabel', [])),
        do(send(fld(this, f_mouseActionJDialog), jm_setMinimumSize, [new('JcDimension', [275, 185])])),
        do(send(fld(this, f_titleJLabel), jm_setText, ["Mouse Input Options"])),
        do(send(fld(this, f_okJButton), jm_setText, ["OK"])),
        do(send(fld(this, f_okJButton), jm_addActionListener, [anon(1, 'JcAnon_org_allbinary_input_automation_actions_script_condition_processors_input_MouseActionScriptInputJPanel_1', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_okJButtonActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_jLabel2), jm_setText, ["Buttons:"])),
        do(send(fld(this, f_jLabel3), jm_setText, ["Move To:"])),
        do(send(fld(this, f_button1JCheckBox), jm_setText, [fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_ONE)])),
        do(send(fld(this, f_button1JCheckBox), jm_setBorder, [scall('JcBorderFactory', jm_createEmptyBorder, [0, 0, 0, 0])])),
        do(send(fld(this, f_button1JCheckBox), jm_setMargin, [new('JcInsets', [0, 0, 0, 0])])),
        do(send(fld(this, f_button2JCheckBox), jm_setText, [fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_TWO)])),
        do(send(fld(this, f_button2JCheckBox), jm_setBorder, [scall('JcBorderFactory', jm_createEmptyBorder, [0, 0, 0, 0])])),
        do(send(fld(this, f_button2JCheckBox), jm_setMargin, [new('JcInsets', [0, 0, 0, 0])])),
        do(send(fld(this, f_button2JCheckBox), jm_addActionListener, [anon(2, 'JcAnon_org_allbinary_input_automation_actions_script_condition_processors_input_MouseActionScriptInputJPanel_2', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_button2JCheckBoxActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_jLabel4), jm_setText, ["x:"])),
        do(send(fld(this, f_mouseXJTextField), jm_setText, [fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_ZERO)])),
        do(send(fld(this, f_jLabel5), jm_setText, ["y:"])),
        do(send(fld(this, f_mouseYJTextField), jm_setText, [fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_ZERO)])),
        do(send(fld(this, f_inputTypeJLabel), jm_setText, ["Input Type:"])),
        do(send(fld(this, f_jLabel6), jm_setText, ["Delay:"])),
        do(send(fld(this, f_mouseDelayJTextField), jm_setText, ["100"])),
        local(l_mouseActionJDialogLayout, new('JcGroupLayout', [send(fld(this, f_mouseActionJDialog), jm_getContentPane, [])])),
        do(send(send(fld(this, f_mouseActionJDialog), jm_getContentPane, []), jm_setLayout, [l_mouseActionJDialogLayout])),
        do(send(l_mouseActionJDialogLayout, jm_setHorizontalGroup, [send(send(l_mouseActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(send(l_mouseActionJDialogLayout, jm_createSequentialGroup, []), jm_addContainerGap, []), jm_addGroup, [send(send(send(l_mouseActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addComponent, [fld(this, f_inputTypeJLabel)]), jm_addGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_TRAILING), send(send(send(l_mouseActionJDialogLayout, jm_createSequentialGroup, []), jm_addGroup, [send(send(send(l_mouseActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_TRAILING), send(send(send(l_mouseActionJDialogLayout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_jLabel2)]), jm_addGap, [25, 25, 25])]), jm_addGroup, [send(send(send(l_mouseActionJDialogLayout, jm_createSequentialGroup, []), jm_addGroup, [send(send(send(l_mouseActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addComponent, [fld(this, f_jLabel3)]), jm_addComponent, [fld(this, f_jLabel6)])]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)])])]), jm_addGroup, [send(send(send(send(send(send(l_mouseActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addComponent, [fld(this, f_mouseDelayJTextField), fld(sf('JcGroupLayout', 'Alignment'), f_TRAILING), sf('JcGroupLayout', 'DEFAULT_SIZE'), 154, sf('JcShort', 'MAX_VALUE')]), jm_addGroup, [send(send(send(l_mouseActionJDialogLayout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_titleJLabel)]), jm_addGap, [45, 45, 45])]), jm_addGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_TRAILING), send(send(send(l_mouseActionJDialogLayout, jm_createSequentialGroup, []), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_inputAutomationTypeJComboBox), 0, 154, sf('JcShort', 'MAX_VALUE')])]), jm_addGroup, [send(send(send(send(l_mouseActionJDialogLayout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_button1JCheckBox)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_button2JCheckBox)])]), jm_addGroup, [send(send(send(send(send(send(l_mouseActionJDialogLayout, jm_createSequentialGroup, []), jm_addGroup, [send(send(send(l_mouseActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_TRAILING)]), jm_addGroup, [send(send(send(l_mouseActionJDialogLayout, jm_createSequentialGroup, []), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_okJButton)])]), jm_addGroup, [send(send(send(send(l_mouseActionJDialogLayout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_jLabel4)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED), 5, sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [fld(this, f_mouseXJTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), 59, sf('JcGroupLayout', 'PREFERRED_SIZE')])])]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_jLabel5)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_mouseYJTextField), sf('JcGroupLayout', 'DEFAULT_SIZE'), 62, sf('JcShort', 'MAX_VALUE')])])])])]), jm_addContainerGap, [])])])),
        do(send(l_mouseActionJDialogLayout, jm_setVerticalGroup, [send(send(l_mouseActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(send(send(send(send(send(send(send(send(send(send(l_mouseActionJDialogLayout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_titleJLabel)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addGroup, [send(send(send(l_mouseActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_BASELINE)]), jm_addComponent, [fld(this, f_inputTypeJLabel)]), jm_addComponent, [fld(this, f_inputAutomationTypeJComboBox), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')])]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addGroup, [send(send(send(l_mouseActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addComponent, [fld(this, f_jLabel2), sf('JcGroupLayout', 'PREFERRED_SIZE'), 15, sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addGroup, [send(send(send(l_mouseActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_BASELINE)]), jm_addComponent, [fld(this, f_button1JCheckBox)]), jm_addComponent, [fld(this, f_button2JCheckBox)])])]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addGroup, [send(send(send(l_mouseActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_BASELINE)]), jm_addComponent, [fld(this, f_jLabel6)]), jm_addComponent, [fld(this, f_mouseDelayJTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')])]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addGroup, [send(send(send(send(send(send(l_mouseActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_BASELINE)]), jm_addComponent, [fld(this, f_jLabel3)]), jm_addComponent, [fld(this, f_jLabel4)]), jm_addComponent, [fld(this, f_jLabel5)]), jm_addComponent, [fld(this, f_mouseYJTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addComponent, [fld(this, f_mouseXJTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')])]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [fld(this, f_okJButton)]), jm_addContainerGap, [])])])),
        do(send(this, jm_setMinimumSize, [new('JcDimension', [100, 0])])),
        do(send(fld(this, f_mouseActionJButton), jm_setText, ["Edit"])),
        do(send(fld(this, f_mouseActionJButton), jm_addActionListener, [anon(3, 'JcAnon_org_allbinary_input_automation_actions_script_condition_processors_input_MouseActionScriptInputJPanel_3', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_mouseActionJButtonActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_jLabel1), jm_setText, ["Mouse:"])),
        local(l_layout, new('JcGroupLayout', [this])),
        do(send(this, jm_setLayout, [l_layout])),
        do(send(l_layout, jm_setHorizontalGroup, [send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(send(l_layout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_jLabel1)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED), 36, sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [fld(this, f_mouseActionJButton)])])])),
        do(send(l_layout, jm_setVerticalGroup, [send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_BASELINE)]), jm_addComponent, [fld(this, f_jLabel1)]), jm_addComponent, [fld(this, f_mouseActionJButton)])])]))]).

    
jmethod('JcMouseActionScriptInputJPanel', i, jm_button2JCheckBoxActionPerformed, [l_evt],
    [nop]).

    
jmethod('JcMouseActionScriptInputJPanel', i, jm_okJButtonActionPerformed, [l_evt],
    [nop,
        try([
            do(send(this, jm_update, [])),
            do(send(send(this, jm_getMouseActionJDialog, []), jm_setVisible, [false]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "okButtonActionPerformed", l_e]))])], none)]).

    
jmethod('JcMouseActionScriptInputJPanel', i, jm_mouseActionJButtonActionPerformed, [l_evt],
    [nop,
        do(send(send(this, jm_getMouseActionJDialog, []), jm_setVisible, [true]))]).

jclass('JcAnon_org_allbinary_input_automation_actions_script_condition_processors_input_MouseActionScriptInputJPanel_1', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.input.automation.actions.script.condition.processors.input', anonymous).

jclass('JcAnon_org_allbinary_input_automation_actions_script_condition_processors_input_MouseActionScriptInputJPanel_2', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.input.automation.actions.script.condition.processors.input', anonymous).

jclass('JcAnon_org_allbinary_input_automation_actions_script_condition_processors_input_MouseActionScriptInputJPanel_3', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.input.automation.actions.script.condition.processors.input', anonymous).

