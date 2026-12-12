% Generated Code Do Not Modify

jclass('JcAlwaysActionScriptConditionJPanel', 'JcJPanel', [], [f_logUtil = null, f_commonStrings = null, f_alwaysActionScriptConditionInterface = null, f_alwaysActionJButton = null, f_alwaysActionJDialog = null, f_alwaysJComboBox = null, f_jLabel1 = null, f_jLabel2 = null, f_okJButton = null, f_titleJLabel = null], [], 'org.allbinary.input.automation.actions.script.condition', class).

jmethod('JcAlwaysActionScriptConditionJPanel', s, jclinit, [],
    [nop,
        do(scall('JcJPanel', jclinit, []))]).

    
jmethod('JcAlwaysActionScriptConditionJPanel', s, jnew, [l_alwaysActionScriptConditionInterface],
    [ret(alloc('JcAlwaysActionScriptConditionJPanel', jinit_JcAlwaysActionScriptConditionJPanel, [l_alwaysActionScriptConditionInterface], false))]).

jmethod('JcAlwaysActionScriptConditionJPanel', i, jinit_JcAlwaysActionScriptConditionJPanel, [l_alwaysActionScriptConditionInterface],
    [nop,
        do(nv(this, 'JcJPanel', jinit_JcJPanel, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
        do(send(this, jm_initComponents, [])),
        set(fld(this, f_alwaysActionScriptConditionInterface), l_alwaysActionScriptConditionInterface),
        do(send(this, jm_set, []))]).

    
jmethod('JcAlwaysActionScriptConditionJPanel', i, jm_set, [],
    [nop,
        if(send(fld(this, f_alwaysActionScriptConditionInterface), jm_isIsOn, []), [
            do(send(fld(this, f_alwaysJComboBox), jm_setSelectedIndex, [0]))], [
            do(send(fld(this, f_alwaysJComboBox), jm_setSelectedIndex, [1]))]),
        do(send(fld(this, f_alwaysActionScriptConditionInterface), jm_log, []))]).

    
jmethod('JcAlwaysActionScriptConditionJPanel', i, jm_update, [],
    [nop,
        if(eq(send(fld(this, f_alwaysJComboBox), jm_getSelectedIndex, []), 0), [
            do(send(fld(this, f_alwaysActionScriptConditionInterface), jm_setIsOn, [true]))], [
            do(send(fld(this, f_alwaysActionScriptConditionInterface), jm_setIsOn, [false]))]),
        do(send(fld(this, f_alwaysActionScriptConditionInterface), jm_log, []))]).

    
jmethod('JcAlwaysActionScriptConditionJPanel', i, jm_getAlwaysActionJDialog, [],
    [nop,
        ret(fld(this, f_alwaysActionJDialog))]).

    
jmethod('JcAlwaysActionScriptConditionJPanel', i, jm_setAlwaysActionJDialog, [l_alwaysActionJDialog],
    [nop,
        set(fld(this, f_alwaysActionJDialog), l_alwaysActionJDialog)]).

    
jmethod('JcAlwaysActionScriptConditionJPanel', i, jm_initComponents, [],
    [nop,
        set(fld(this, f_alwaysActionJDialog), new('JcJDialog', [])),
        set(fld(this, f_titleJLabel), new('JcJLabel', [])),
        set(fld(this, f_okJButton), new('JcJButton', [])),
        set(fld(this, f_jLabel2), new('JcJLabel', [])),
        set(fld(this, f_alwaysJComboBox), new('JcJComboBox', [])),
        set(fld(this, f_alwaysActionJButton), new('JcJButton', [])),
        set(fld(this, f_jLabel1), new('JcJLabel', [])),
        do(send(fld(this, f_alwaysActionJDialog), jm_setMinimumSize, [new('JcDimension', [250, 150])])),
        do(send(fld(this, f_titleJLabel), jm_setText, ["Always Condition Options"])),
        do(send(fld(this, f_okJButton), jm_setText, ["OK"])),
        do(send(fld(this, f_okJButton), jm_addActionListener, [anon(1, 'JcAnon_org_allbinary_input_automation_actions_script_condition_AlwaysActionScriptConditionJPanel_1', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_okJButtonActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_jLabel2), jm_setText, ["On:"])),
        do(send(fld(this, f_alwaysJComboBox), jm_setModel, [new('JcDefaultComboBoxModel', [arr(["true", "false"])])])),
        local(l_alwaysActionJDialogLayout, new('JcGroupLayout', [send(fld(this, f_alwaysActionJDialog), jm_getContentPane, [])])),
        do(send(send(fld(this, f_alwaysActionJDialog), jm_getContentPane, []), jm_setLayout, [l_alwaysActionJDialogLayout])),
        do(send(l_alwaysActionJDialogLayout, jm_setHorizontalGroup, [send(send(l_alwaysActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(l_alwaysActionJDialogLayout, jm_createSequentialGroup, []), jm_addGroup, [send(send(send(l_alwaysActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(l_alwaysActionJDialogLayout, jm_createSequentialGroup, []), jm_addGap, [47, 47, 47]), jm_addGroup, [send(send(send(l_alwaysActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING), false]), jm_addGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_TRAILING), send(send(send(send(l_alwaysActionJDialogLayout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_jLabel2)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [fld(this, f_alwaysJComboBox), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')])]), jm_addComponent, [fld(this, f_titleJLabel)])])]), jm_addGroup, [send(send(send(l_alwaysActionJDialogLayout, jm_createSequentialGroup, []), jm_addGap, [79, 79, 79]), jm_addComponent, [fld(this, f_okJButton)])])]), jm_addContainerGap, [45, sf('JcShort', 'MAX_VALUE')])])])),
        do(send(l_alwaysActionJDialogLayout, jm_setVerticalGroup, [send(send(l_alwaysActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(send(send(send(send(send(l_alwaysActionJDialogLayout, jm_createSequentialGroup, []), jm_addContainerGap, []), jm_addComponent, [fld(this, f_titleJLabel)]), jm_addGap, [20, 20, 20]), jm_addGroup, [send(send(send(l_alwaysActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_BASELINE)]), jm_addComponent, [fld(this, f_alwaysJComboBox), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addComponent, [fld(this, f_jLabel2)])]), jm_addGap, [15, 15, 15]), jm_addComponent, [fld(this, f_okJButton)]), jm_addContainerGap, [])])])),
        do(send(this, jm_setMinimumSize, [new('JcDimension', [100, 0])])),
        do(send(fld(this, f_alwaysActionJButton), jm_setText, ["Edit"])),
        do(send(fld(this, f_alwaysActionJButton), jm_addActionListener, [anon(2, 'JcAnon_org_allbinary_input_automation_actions_script_condition_AlwaysActionScriptConditionJPanel_2', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_alwaysActionJButtonActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_jLabel1), jm_setText, ["Always:"])),
        local(l_layout, new('JcGroupLayout', [this])),
        do(send(this, jm_setLayout, [l_layout])),
        do(send(l_layout, jm_setHorizontalGroup, [send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(send(l_layout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_jLabel1)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED), 33, sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [fld(this, f_alwaysActionJButton)])])])),
        do(send(l_layout, jm_setVerticalGroup, [send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_BASELINE)]), jm_addComponent, [fld(this, f_jLabel1)]), jm_addComponent, [fld(this, f_alwaysActionJButton)])])]))]).

    
jmethod('JcAlwaysActionScriptConditionJPanel', i, jm_okJButtonActionPerformed, [l_evt],
    [nop,
        do(send(this, jm_update, [])),
        do(send(send(this, jm_getAlwaysActionJDialog, []), jm_setVisible, [false]))]).

    
jmethod('JcAlwaysActionScriptConditionJPanel', i, jm_alwaysActionJButtonActionPerformed, [l_evt],
    [nop,
        do(send(send(this, jm_getAlwaysActionJDialog, []), jm_setVisible, [true]))]).

jclass('JcAnon_org_allbinary_input_automation_actions_script_condition_AlwaysActionScriptConditionJPanel_1', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.input.automation.actions.script.condition', anonymous).

jclass('JcAnon_org_allbinary_input_automation_actions_script_condition_AlwaysActionScriptConditionJPanel_2', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.input.automation.actions.script.condition', anonymous).

