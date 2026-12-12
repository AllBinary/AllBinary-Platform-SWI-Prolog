% Generated Code Do Not Modify

jclass('JcGenericProfileActionJPanel', 'JcJPanel', [], [f_logUtil = null, f_genericProfileAction = null, f_genericProfileActionScriptJPanel = null, f_blankProfileActionScriptJPanel = null, f_genericProfileActionScriptJScrollPane = null, f_ifJLabel = null, f_newAlwaysJButton = null, f_newColorAtJButton = null, f_newTimeIntervalJButton = null], [], 'org.allbinary.input.automation.module.generic.configuration.profile.actions', class).

jmethod('JcGenericProfileActionJPanel', s, jclinit, [],
    [nop,
        do(scall('JcJPanel', jclinit, []))]).

    
jmethod('JcGenericProfileActionJPanel', s, jnew, [],
    [ret(alloc('JcGenericProfileActionJPanel', jinit_JcGenericProfileActionJPanel, [], false))]).

jmethod('JcGenericProfileActionJPanel', i, jinit_JcGenericProfileActionJPanel, [],
    [nop,
        do(nv(this, 'JcJPanel', jinit_JcJPanel, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        do(send(this, jm_initComponents, []))]).

    
jmethod('JcGenericProfileActionJPanel', i, jm_updateProfileActionUI, [],
    [nop,
        do(send(fld(this, f_blankProfileActionScriptJPanel), jm_removeAll, [])),
        local(l_genericProfileActionScriptJPanel, new('JcGenericProfileActionScriptJPanel', [])),
        do(send(scall('JcJTreeInterfaceFactory', jm_getInstance, []), jm_set, [l_genericProfileActionScriptJPanel])),
        do(send(this, jm_setGenericProfileActionScriptJPanel, [l_genericProfileActionScriptJPanel])),
        do(send(send(this, jm_getGenericProfileActionScriptJPanel, []), jm_setGenericProfileActionScript, [send(send(this, jm_getGenericProfileAction, []), jm_getGenericProfileActionScript, [])])),
        do(send(send(this, jm_getGenericProfileActionScriptJPanel, []), jm_updateJTree, [])),
        local(l_layout, send(fld(this, f_blankProfileActionScriptJPanel), jm_getLayout, [])),
        do(send(l_layout, jm_setHorizontalGroup, [send(send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGap, [0, 395, sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [send(this, jm_getGenericProfileActionScriptJPanel, []), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')])])),
        do(send(l_layout, jm_setVerticalGroup, [send(send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGap, [0, 256, sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [send(this, jm_getGenericProfileActionScriptJPanel, []), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')])])),
        do(send(fld(this, f_logUtil), jm_putF, ["Updated UI", this, "updateUI"]))]).

    
jmethod('JcGenericProfileActionJPanel', i, jm_getGenericProfileAction, [],
    [nop,
        ret(fld(this, f_genericProfileAction))]).

    
jmethod('JcGenericProfileActionJPanel', i, jm_setGenericProfileAction, [l_genericProfileAction],
    [nop,
        set(fld(this, f_genericProfileAction), l_genericProfileAction)]).

    
jmethod('JcGenericProfileActionJPanel', i, jm_getGenericProfileActionScriptJPanel, [],
    [nop,
        ret(fld(this, f_genericProfileActionScriptJPanel))]).

    
jmethod('JcGenericProfileActionJPanel', i, jm_setGenericProfileActionScriptJPanel, [l_genericProfileActionScriptJPanel],
    [nop,
        set(fld(this, f_genericProfileActionScriptJPanel), l_genericProfileActionScriptJPanel)]).

    
jmethod('JcGenericProfileActionJPanel', i, jm_initComponents, [],
    [nop,
        set(fld(this, f_genericProfileActionScriptJScrollPane), new('JcJScrollPane', [])),
        set(fld(this, f_blankProfileActionScriptJPanel), new('JcJPanel', [])),
        set(fld(this, f_ifJLabel), new('JcJLabel', [])),
        set(fld(this, f_newColorAtJButton), new('JcJButton', [])),
        set(fld(this, f_newTimeIntervalJButton), new('JcJButton', [])),
        set(fld(this, f_newAlwaysJButton), new('JcJButton', [])),
        do(send(this, jm_setMinimumSize, [new('JcDimension', [440, 275])])),
        do(send(this, jm_setPreferredSize, [new('JcDimension', [440, 275])])),
        do(send(fld(this, f_genericProfileActionScriptJScrollPane), jm_setPreferredSize, [new('JcDimension', [474, 270])])),
        do(send(fld(this, f_blankProfileActionScriptJPanel), jm_setMinimumSize, [new('JcDimension', [400, 200])])),
        local(l_blankProfileActionScriptJPanelLayout, new('JcGroupLayout', [fld(this, f_blankProfileActionScriptJPanel)])),
        do(send(fld(this, f_blankProfileActionScriptJPanel), jm_setLayout, [l_blankProfileActionScriptJPanelLayout])),
        do(send(l_blankProfileActionScriptJPanelLayout, jm_setHorizontalGroup, [send(send(l_blankProfileActionScriptJPanelLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGap, [0, 9996, sf('JcShort', 'MAX_VALUE')])])),
        do(send(l_blankProfileActionScriptJPanelLayout, jm_setVerticalGroup, [send(send(l_blankProfileActionScriptJPanelLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGap, [0, 9967, sf('JcShort', 'MAX_VALUE')])])),
        do(send(fld(this, f_genericProfileActionScriptJScrollPane), jm_setViewportView, [fld(this, f_blankProfileActionScriptJPanel)])),
        do(send(fld(this, f_ifJLabel), jm_setText, ["Conditions:"])),
        do(send(fld(this, f_newColorAtJButton), jm_setText, ["Color Range At"])),
        do(send(fld(this, f_newColorAtJButton), jm_addActionListener, [anon(1, 'JcAnon_org_allbinary_input_automation_module_generic_configuration_profile_actions_GenericProfileActionJPanel_1', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_newColorAtJButtonActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_newTimeIntervalJButton), jm_setText, ["Time Interval"])),
        do(send(fld(this, f_newTimeIntervalJButton), jm_addActionListener, [anon(2, 'JcAnon_org_allbinary_input_automation_module_generic_configuration_profile_actions_GenericProfileActionJPanel_2', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_newTimeIntervalJButtonActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_newAlwaysJButton), jm_setText, ["Always On/Off"])),
        do(send(fld(this, f_newAlwaysJButton), jm_addActionListener, [anon(3, 'JcAnon_org_allbinary_input_automation_module_generic_configuration_profile_actions_GenericProfileActionJPanel_3', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_newAlwaysJButtonActionPerformed, [l_evt]))])], [])])),
        local(l_layout, new('JcGroupLayout', [this])),
        do(send(this, jm_setLayout, [l_layout])),
        do(send(l_layout, jm_setHorizontalGroup, [send(send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(send(send(send(send(send(send(l_layout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_ifJLabel)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_newColorAtJButton)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_newTimeIntervalJButton)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_newAlwaysJButton)]), jm_addContainerGap, [61, sf('JcShort', 'MAX_VALUE')])]), jm_addComponent, [fld(this, f_genericProfileActionScriptJScrollPane), sf('JcGroupLayout', 'DEFAULT_SIZE'), 440, sf('JcShort', 'MAX_VALUE')])])),
        do(send(l_layout, jm_setVerticalGroup, [send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(send(l_layout, jm_createSequentialGroup, []), jm_addGroup, [send(send(send(send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_BASELINE)]), jm_addComponent, [fld(this, f_ifJLabel), sf('JcGroupLayout', 'PREFERRED_SIZE'), 14, sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addComponent, [fld(this, f_newColorAtJButton)]), jm_addComponent, [fld(this, f_newTimeIntervalJButton)]), jm_addComponent, [fld(this, f_newAlwaysJButton)])]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_genericProfileActionScriptJScrollPane), sf('JcGroupLayout', 'DEFAULT_SIZE'), 246, sf('JcShort', 'MAX_VALUE')])])]))]).

    
jmethod('JcGenericProfileActionJPanel', i, jm_newTimeIntervalJButtonActionPerformed, [l_evt],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, ["New Time Interval Action Condition", this, "newTimeIntervalJButtonActionPerformed"])),
        do(send(send(send(this, jm_getGenericProfileAction, []), jm_getGenericProfileActionScript, []), jm_addCondition, [new('JcTimeIntervalActionScriptCondition', [])])),
        do(send(this, jm_updateProfileActionUI, []))]).

    
jmethod('JcGenericProfileActionJPanel', i, jm_newAlwaysJButtonActionPerformed, [l_evt],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, ["New EveryTime Action Condition", this, "newEveryTimeJButtonActionPerformed"])),
        do(send(send(send(this, jm_getGenericProfileAction, []), jm_getGenericProfileActionScript, []), jm_addCondition, [new('JcAlwaysActionScriptCondition', [])])),
        do(send(this, jm_updateProfileActionUI, []))]).

    
jmethod('JcGenericProfileActionJPanel', i, jm_newColorAtJButtonActionPerformed, [l_evt],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, ["New Color At Action Condition", this, "newColorAtJButtonActionPerformed"])),
        do(send(send(send(this, jm_getGenericProfileAction, []), jm_getGenericProfileActionScript, []), jm_addCondition, [new('JcColorAtActionScriptCondition', [])])),
        do(send(this, jm_updateProfileActionUI, []))]).

jclass('JcAnon_org_allbinary_input_automation_module_generic_configuration_profile_actions_GenericProfileActionJPanel_1', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.input.automation.module.generic.configuration.profile.actions', anonymous).

jclass('JcAnon_org_allbinary_input_automation_module_generic_configuration_profile_actions_GenericProfileActionJPanel_2', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.input.automation.module.generic.configuration.profile.actions', anonymous).

jclass('JcAnon_org_allbinary_input_automation_module_generic_configuration_profile_actions_GenericProfileActionJPanel_3', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.input.automation.module.generic.configuration.profile.actions', anonymous).

