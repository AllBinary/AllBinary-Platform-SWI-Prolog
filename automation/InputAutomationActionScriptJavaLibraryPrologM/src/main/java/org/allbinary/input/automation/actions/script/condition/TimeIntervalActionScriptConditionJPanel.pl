% Generated Code Do Not Modify

jclass('JcTimeIntervalActionScriptConditionJPanel', 'JcJPanel', [], [f_logUtil = null, f_commonStrings = null, f_timeIntervalActionScriptConditionInterface = null, f_jLabel1 = null, f_jLabel2 = null, f_okJButton = null, f_timeIntervalActionJButton = null, f_timeIntervalActionJDialog = null, f_timeIntervalJTextField = null, f_titleJLabel = null], [], 'org.allbinary.input.automation.actions.script.condition', class).

jmethod('JcTimeIntervalActionScriptConditionJPanel', s, jclinit, [],
    [nop,
        do(scall('JcJPanel', jclinit, []))]).

    
jmethod('JcTimeIntervalActionScriptConditionJPanel', s, jnew, [l_timeIntervalActionScriptConditionInterface],
    [ret(alloc('JcTimeIntervalActionScriptConditionJPanel', jinit_JcTimeIntervalActionScriptConditionJPanel, [l_timeIntervalActionScriptConditionInterface], false))]).

jmethod('JcTimeIntervalActionScriptConditionJPanel', i, jinit_JcTimeIntervalActionScriptConditionJPanel, [l_timeIntervalActionScriptConditionInterface],
    [nop,
        do(nv(this, 'JcJPanel', jinit_JcJPanel, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
        do(send(this, jm_initComponents, [])),
        set(fld(this, f_timeIntervalActionScriptConditionInterface), l_timeIntervalActionScriptConditionInterface),
        do(send(this, jm_set, []))]).

    
jmethod('JcTimeIntervalActionScriptConditionJPanel', i, jm_set, [],
    [nop,
        do(send(send(this, jm_getTimeIntervalJTextField, []), jm_setText, [str(fld(send(fld(this, f_timeIntervalActionScriptConditionInterface), jm_getTimeDelayHelper, []), f_delay))])),
        do(send(fld(this, f_timeIntervalActionScriptConditionInterface), jm_log, []))]).

    
jmethod('JcTimeIntervalActionScriptConditionJPanel', i, jm_update, [],
    [nop,
        set(fld(send(fld(this, f_timeIntervalActionScriptConditionInterface), jm_getTimeDelayHelper, []), f_delay), send(send(this, jm_getTimeIntervalJTextField, []), jm_getText, [])),
        do(send(fld(this, f_timeIntervalActionScriptConditionInterface), jm_log, []))]).

    
jmethod('JcTimeIntervalActionScriptConditionJPanel', i, jm_getTimeIntervalJTextField, [],
    [nop,
        ret(fld(this, f_timeIntervalJTextField))]).

    
jmethod('JcTimeIntervalActionScriptConditionJPanel', i, jm_setTimeIntervalJTextField, [l_timeIntervalJTextField],
    [nop,
        set(fld(this, f_timeIntervalJTextField), l_timeIntervalJTextField)]).

    
jmethod('JcTimeIntervalActionScriptConditionJPanel', i, jm_getTimeIntervalActionJDialog, [],
    [nop,
        ret(fld(this, f_timeIntervalActionJDialog))]).

    
jmethod('JcTimeIntervalActionScriptConditionJPanel', i, jm_setTimeIntervalActionJDialog, [l_timeIntervalActionJDialog],
    [nop,
        set(fld(this, f_timeIntervalActionJDialog), l_timeIntervalActionJDialog)]).

    
jmethod('JcTimeIntervalActionScriptConditionJPanel', i, jm_initComponents, [],
    [nop,
        set(fld(this, f_timeIntervalActionJDialog), new('JcJDialog', [])),
        set(fld(this, f_titleJLabel), new('JcJLabel', [])),
        set(fld(this, f_okJButton), new('JcJButton', [])),
        set(fld(this, f_jLabel2), new('JcJLabel', [])),
        set(fld(this, f_timeIntervalJTextField), new('JcJTextField', [])),
        set(fld(this, f_timeIntervalActionJButton), new('JcJButton', [])),
        set(fld(this, f_jLabel1), new('JcJLabel', [])),
        do(send(fld(this, f_timeIntervalActionJDialog), jm_setMinimumSize, [new('JcDimension', [250, 150])])),
        do(send(fld(this, f_titleJLabel), jm_setText, ["Time Interval Condition Options"])),
        do(send(fld(this, f_okJButton), jm_setText, ["OK"])),
        do(send(fld(this, f_okJButton), jm_addActionListener, [anon(1, 'JcAnon_org_allbinary_input_automation_actions_script_condition_TimeIntervalActionScriptConditionJPanel_1', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_okJButtonActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_jLabel2), jm_setText, ["Time (ms):"])),
        local(l_timeIntervalActionJDialogLayout, new('JcGroupLayout', [send(fld(this, f_timeIntervalActionJDialog), jm_getContentPane, [])])),
        do(send(send(fld(this, f_timeIntervalActionJDialog), jm_getContentPane, []), jm_setLayout, [l_timeIntervalActionJDialogLayout])),
        do(send(l_timeIntervalActionJDialogLayout, jm_setHorizontalGroup, [send(send(l_timeIntervalActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(l_timeIntervalActionJDialogLayout, jm_createSequentialGroup, []), jm_addGroup, [send(send(send(l_timeIntervalActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_TRAILING)]), jm_addGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING), send(send(send(l_timeIntervalActionJDialogLayout, jm_createSequentialGroup, []), jm_addGap, [82, 82, 82]), jm_addComponent, [fld(this, f_okJButton)])]), jm_addGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING), send(send(send(l_timeIntervalActionJDialogLayout, jm_createSequentialGroup, []), jm_addGap, [32, 32, 32]), jm_addGroup, [send(send(send(l_timeIntervalActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(send(l_timeIntervalActionJDialogLayout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_jLabel2)]), jm_addGap, [16, 16, 16]), jm_addComponent, [fld(this, f_timeIntervalJTextField), sf('JcGroupLayout', 'DEFAULT_SIZE'), 85, sf('JcShort', 'MAX_VALUE')])]), jm_addComponent, [fld(this, f_titleJLabel)])])])]), jm_addContainerGap, [36, sf('JcShort', 'MAX_VALUE')])])])),
        do(send(l_timeIntervalActionJDialogLayout, jm_setVerticalGroup, [send(send(l_timeIntervalActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(send(send(send(send(send(l_timeIntervalActionJDialogLayout, jm_createSequentialGroup, []), jm_addContainerGap, []), jm_addComponent, [fld(this, f_titleJLabel)]), jm_addGap, [20, 20, 20]), jm_addGroup, [send(send(send(l_timeIntervalActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_BASELINE)]), jm_addComponent, [fld(this, f_jLabel2)]), jm_addComponent, [fld(this, f_timeIntervalJTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')])]), jm_addGap, [15, 15, 15]), jm_addComponent, [fld(this, f_okJButton)]), jm_addContainerGap, [])])])),
        do(send(this, jm_setMinimumSize, [new('JcDimension', [100, 0])])),
        do(send(fld(this, f_timeIntervalActionJButton), jm_setText, ["Edit"])),
        do(send(fld(this, f_timeIntervalActionJButton), jm_addActionListener, [anon(2, 'JcAnon_org_allbinary_input_automation_actions_script_condition_TimeIntervalActionScriptConditionJPanel_2', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_timeIntervalActionJButtonActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_jLabel1), jm_setText, ["Time Interval:"])),
        local(l_layout, new('JcGroupLayout', [this])),
        do(send(this, jm_setLayout, [l_layout])),
        do(send(l_layout, jm_setHorizontalGroup, [send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(send(l_layout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_jLabel1)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [fld(this, f_timeIntervalActionJButton)])])])),
        do(send(l_layout, jm_setVerticalGroup, [send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_BASELINE)]), jm_addComponent, [fld(this, f_jLabel1)]), jm_addComponent, [fld(this, f_timeIntervalActionJButton)])])]))]).

    
jmethod('JcTimeIntervalActionScriptConditionJPanel', i, jm_okJButtonActionPerformed, [l_evt],
    [nop,
        do(send(this, jm_update, [])),
        do(send(send(this, jm_getTimeIntervalActionJDialog, []), jm_setVisible, [false]))]).

    
jmethod('JcTimeIntervalActionScriptConditionJPanel', i, jm_timeIntervalActionJButtonActionPerformed, [l_evt],
    [nop,
        do(send(send(this, jm_getTimeIntervalActionJDialog, []), jm_setVisible, [true]))]).

jclass('JcAnon_org_allbinary_input_automation_actions_script_condition_TimeIntervalActionScriptConditionJPanel_1', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.input.automation.actions.script.condition', anonymous).

jclass('JcAnon_org_allbinary_input_automation_actions_script_condition_TimeIntervalActionScriptConditionJPanel_2', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.input.automation.actions.script.condition', anonymous).

