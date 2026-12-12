% Generated Code Do Not Modify

jclass('JcColorAtActionScriptConditionJPanel', 'JcJPanel', [], [f_logUtil = null, f_commonStrings = null, f_colorAtActionScriptConditionInterface = null, f_blueJLabel = null, f_colorAtActionJButton = null, f_colorAtActionJDialog = null, f_colorAtXJTextField = null, f_colorAtYJTextField = null, f_colorRangeJLabel = null, f_greenJLabel = null, f_jLabel1 = null, f_locationJLabel = null, f_maxBlueJTextField = null, f_maxGreenJTextField = null, f_maxJLabel = null, f_maxRedJTextField = null, f_minBlueJTextField = null, f_minGreenJTextField = null, f_minJLabel = null, f_minRedJTextField = null, f_okJButton = null, f_redJLabel = null, f_titleJLabel = null, f_xJLabel = null, f_yJLabel = null], [], 'org.allbinary.input.automation.actions.script.condition', class).

jmethod('JcColorAtActionScriptConditionJPanel', s, jclinit, [],
    [nop,
        do(scall('JcJPanel', jclinit, []))]).

    
jmethod('JcColorAtActionScriptConditionJPanel', s, jnew, [l_colorAtActionScriptConditionInterface],
    [ret(alloc('JcColorAtActionScriptConditionJPanel', jinit_JcColorAtActionScriptConditionJPanel, [l_colorAtActionScriptConditionInterface], false))]).

jmethod('JcColorAtActionScriptConditionJPanel', i, jinit_JcColorAtActionScriptConditionJPanel, [l_colorAtActionScriptConditionInterface],
    [nop,
        do(nv(this, 'JcJPanel', jinit_JcJPanel, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
        do(send(this, jm_initComponents, [])),
        set(fld(this, f_colorAtActionScriptConditionInterface), l_colorAtActionScriptConditionInterface),
        do(send(this, jm_set, []))]).

    
jmethod('JcColorAtActionScriptConditionJPanel', i, jm_set, [],
    [nop,
        local(l_colorRangeInterface, send(fld(this, f_colorAtActionScriptConditionInterface), jm_getColorRangeInterface, [])),
        do(send(send(this, jm_getMinRedJTextField, []), jm_setText, [str(send(l_colorRangeInterface, jm_getMinRed, []))])),
        do(send(send(this, jm_getMaxRedJTextField, []), jm_setText, [str(send(l_colorRangeInterface, jm_getMaxRed, []))])),
        do(send(send(this, jm_getMinGreenJTextField, []), jm_setText, [str(send(l_colorRangeInterface, jm_getMinGreen, []))])),
        do(send(send(this, jm_getMaxGreenJTextField, []), jm_setText, [str(send(l_colorRangeInterface, jm_getMaxGreen, []))])),
        do(send(send(this, jm_getMinBlueJTextField, []), jm_setText, [str(send(l_colorRangeInterface, jm_getMinBlue, []))])),
        do(send(send(this, jm_getMaxBlueJTextField, []), jm_setText, [str(send(l_colorRangeInterface, jm_getMaxBlue, []))])),
        do(send(send(this, jm_getColorAtXJTextField, []), jm_setText, [str(fld(send(fld(this, f_colorAtActionScriptConditionInterface), jm_getPoint, []), f_x))])),
        do(send(send(this, jm_getColorAtYJTextField, []), jm_setText, [str(fld(send(fld(this, f_colorAtActionScriptConditionInterface), jm_getPoint, []), f_y))])),
        do(send(fld(this, f_colorAtActionScriptConditionInterface), jm_log, []))]).

    
jmethod('JcColorAtActionScriptConditionJPanel', i, jm_update, [],
    [nop,
        local(l_colorRangeInterface, send(fld(this, f_colorAtActionScriptConditionInterface), jm_getColorRangeInterface, [])),
        do(send(l_colorRangeInterface, jm_setMinRed, [send(send(send(this, jm_getMinRedJTextField, []), jm_getText, []), jm_intValue, [])])),
        do(send(l_colorRangeInterface, jm_setMaxRed, [send(send(send(this, jm_getMaxRedJTextField, []), jm_getText, []), jm_intValue, [])])),
        do(send(l_colorRangeInterface, jm_setMinGreen, [send(send(send(this, jm_getMinGreenJTextField, []), jm_getText, []), jm_intValue, [])])),
        do(send(l_colorRangeInterface, jm_setMaxGreen, [send(send(send(this, jm_getMaxGreenJTextField, []), jm_getText, []), jm_intValue, [])])),
        do(send(l_colorRangeInterface, jm_setMinBlue, [send(send(send(this, jm_getMinBlueJTextField, []), jm_getText, []), jm_intValue, [])])),
        do(send(l_colorRangeInterface, jm_setMaxBlue, [send(send(send(this, jm_getMaxBlueJTextField, []), jm_getText, []), jm_intValue, [])])),
        local(l_xString, send(send(this, jm_getColorAtXJTextField, []), jm_getText, [])),
        if(and(not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [l_xString])), send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isNumber, [l_xString])), [
            set(fld(send(fld(this, f_colorAtActionScriptConditionInterface), jm_getPoint, []), f_x), scall('JcInteger', jm_parseInt, [l_xString]))], []),
        local(l_yString, send(send(this, jm_getColorAtYJTextField, []), jm_getText, [])),
        if(and(not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [l_yString])), send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isNumber, [l_yString])), [
            set(fld(send(fld(this, f_colorAtActionScriptConditionInterface), jm_getPoint, []), f_y), scall('JcInteger', jm_parseInt, [l_xString]))], []),
        do(send(fld(this, f_colorAtActionScriptConditionInterface), jm_log, []))]).

    
jmethod('JcColorAtActionScriptConditionJPanel', i, jm_getColorAtXJTextField, [],
    [nop,
        ret(fld(this, f_colorAtXJTextField))]).

    
jmethod('JcColorAtActionScriptConditionJPanel', i, jm_setColorAtXJTextField, [l_colorAtXJTextField],
    [nop,
        set(fld(this, f_colorAtXJTextField), l_colorAtXJTextField)]).

    
jmethod('JcColorAtActionScriptConditionJPanel', i, jm_getColorAtYJTextField, [],
    [nop,
        ret(fld(this, f_colorAtYJTextField))]).

    
jmethod('JcColorAtActionScriptConditionJPanel', i, jm_setColorAtYJTextField, [l_colorAtYJTextField],
    [nop,
        set(fld(this, f_colorAtYJTextField), l_colorAtYJTextField)]).

    
jmethod('JcColorAtActionScriptConditionJPanel', i, jm_getMaxBlueJTextField, [],
    [nop,
        ret(fld(this, f_maxBlueJTextField))]).

    
jmethod('JcColorAtActionScriptConditionJPanel', i, jm_setMaxBlueJTextField, [l_maxBlueJTextField],
    [nop,
        set(fld(this, f_maxBlueJTextField), l_maxBlueJTextField)]).

    
jmethod('JcColorAtActionScriptConditionJPanel', i, jm_getMaxGreenJTextField, [],
    [nop,
        ret(fld(this, f_maxGreenJTextField))]).

    
jmethod('JcColorAtActionScriptConditionJPanel', i, jm_setMaxGreenJTextField, [l_maxGreenJTextField],
    [nop,
        set(fld(this, f_maxGreenJTextField), l_maxGreenJTextField)]).

    
jmethod('JcColorAtActionScriptConditionJPanel', i, jm_getMaxRedJTextField, [],
    [nop,
        ret(fld(this, f_maxRedJTextField))]).

    
jmethod('JcColorAtActionScriptConditionJPanel', i, jm_setMaxRedJTextField, [l_maxRedJTextField],
    [nop,
        set(fld(this, f_maxRedJTextField), l_maxRedJTextField)]).

    
jmethod('JcColorAtActionScriptConditionJPanel', i, jm_getMinBlueJTextField, [],
    [nop,
        ret(fld(this, f_minBlueJTextField))]).

    
jmethod('JcColorAtActionScriptConditionJPanel', i, jm_setMinBlueJTextField, [l_minBlueJTextField],
    [nop,
        set(fld(this, f_minBlueJTextField), l_minBlueJTextField)]).

    
jmethod('JcColorAtActionScriptConditionJPanel', i, jm_getMinGreenJTextField, [],
    [nop,
        ret(fld(this, f_minGreenJTextField))]).

    
jmethod('JcColorAtActionScriptConditionJPanel', i, jm_setMinGreenJTextField, [l_minGreenJTextField],
    [nop,
        set(fld(this, f_minGreenJTextField), l_minGreenJTextField)]).

    
jmethod('JcColorAtActionScriptConditionJPanel', i, jm_getMinRedJTextField, [],
    [nop,
        ret(fld(this, f_minRedJTextField))]).

    
jmethod('JcColorAtActionScriptConditionJPanel', i, jm_setMinRedJTextField, [l_minRedJTextField],
    [nop,
        set(fld(this, f_minRedJTextField), l_minRedJTextField)]).

    
jmethod('JcColorAtActionScriptConditionJPanel', i, jm_getYJLabel, [],
    [nop,
        ret(fld(this, f_yJLabel))]).

    
jmethod('JcColorAtActionScriptConditionJPanel', i, jm_setYJLabel, [l_yJLabel],
    [nop,
        set(fld(this, f_yJLabel), l_yJLabel)]).

    
jmethod('JcColorAtActionScriptConditionJPanel', i, jm_getColorAtActionJDialog, [],
    [nop,
        ret(fld(this, f_colorAtActionJDialog))]).

    
jmethod('JcColorAtActionScriptConditionJPanel', i, jm_setColorAtActionJDialog, [l_colorAtActionJDialog],
    [nop,
        set(fld(this, f_colorAtActionJDialog), l_colorAtActionJDialog)]).

    
jmethod('JcColorAtActionScriptConditionJPanel', i, jm_initComponents, [],
    [nop,
        set(fld(this, f_colorAtActionJDialog), new('JcJDialog', [])),
        set(fld(this, f_titleJLabel), new('JcJLabel', [])),
        set(fld(this, f_locationJLabel), new('JcJLabel', [])),
        set(fld(this, f_colorAtXJTextField), new('JcJTextField', [])),
        set(fld(this, f_xJLabel), new('JcJLabel', [])),
        set(fld(this, f_yJLabel), new('JcJLabel', [])),
        set(fld(this, f_colorAtYJTextField), new('JcJTextField', [])),
        set(fld(this, f_colorRangeJLabel), new('JcJLabel', [])),
        set(fld(this, f_redJLabel), new('JcJLabel', [])),
        set(fld(this, f_minJLabel), new('JcJLabel', [])),
        set(fld(this, f_maxJLabel), new('JcJLabel', [])),
        set(fld(this, f_greenJLabel), new('JcJLabel', [])),
        set(fld(this, f_blueJLabel), new('JcJLabel', [])),
        set(fld(this, f_minRedJTextField), new('JcJTextField', [])),
        set(fld(this, f_maxRedJTextField), new('JcJTextField', [])),
        set(fld(this, f_maxGreenJTextField), new('JcJTextField', [])),
        set(fld(this, f_minBlueJTextField), new('JcJTextField', [])),
        set(fld(this, f_maxBlueJTextField), new('JcJTextField', [])),
        set(fld(this, f_okJButton), new('JcJButton', [])),
        set(fld(this, f_minGreenJTextField), new('JcJTextField', [])),
        set(fld(this, f_colorAtActionJButton), new('JcJButton', [])),
        set(fld(this, f_jLabel1), new('JcJLabel', [])),
        do(send(fld(this, f_colorAtActionJDialog), jm_setMinimumSize, [new('JcDimension', [350, 250])])),
        do(send(fld(this, f_titleJLabel), jm_setText, ["              Color At Action Options            "])),
        do(send(fld(this, f_locationJLabel), jm_setText, ["Location:"])),
        do(send(fld(this, f_xJLabel), jm_setText, ["X:"])),
        do(send(fld(this, f_yJLabel), jm_setText, ["Y:"])),
        do(send(fld(this, f_colorRangeJLabel), jm_setText, ["Color Range"])),
        do(send(fld(this, f_redJLabel), jm_setText, ["Red:"])),
        do(send(fld(this, f_minJLabel), jm_setText, ["Minimum"])),
        do(send(fld(this, f_maxJLabel), jm_setText, ["Maximum"])),
        do(send(fld(this, f_greenJLabel), jm_setText, ["Green:"])),
        do(send(fld(this, f_blueJLabel), jm_setText, ["Blue:"])),
        do(send(fld(this, f_okJButton), jm_setText, ["OK"])),
        do(send(fld(this, f_okJButton), jm_addActionListener, [anon(1, 'JcAnon_org_allbinary_input_automation_actions_script_condition_ColorAtActionScriptConditionJPanel_1', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_okJButtonActionPerformed, [l_evt]))])], [])])),
        local(l_colorAtActionJDialogLayout, new('JcGroupLayout', [send(fld(this, f_colorAtActionJDialog), jm_getContentPane, [])])),
        do(send(send(fld(this, f_colorAtActionJDialog), jm_getContentPane, []), jm_setLayout, [l_colorAtActionJDialogLayout])),
        do(send(l_colorAtActionJDialogLayout, jm_setHorizontalGroup, [send(send(l_colorAtActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(l_colorAtActionJDialogLayout, jm_createSequentialGroup, []), jm_addContainerGap, []), jm_addGroup, [send(send(send(l_colorAtActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(send(send(send(send(l_colorAtActionJDialogLayout, jm_createSequentialGroup, []), jm_addGroup, [send(send(send(l_colorAtActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_TRAILING)]), jm_addComponent, [fld(this, f_okJButton)]), jm_addGroup, [send(send(send(send(l_colorAtActionJDialogLayout, jm_createSequentialGroup, []), jm_addGroup, [send(send(send(l_colorAtActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING), false]), jm_addGroup, [send(send(send(l_colorAtActionJDialogLayout, jm_createSequentialGroup, []), jm_addGroup, [send(send(send(send(send(l_colorAtActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addComponent, [fld(this, f_blueJLabel)]), jm_addComponent, [fld(this, f_greenJLabel)]), jm_addComponent, [fld(this, f_redJLabel)]), jm_addComponent, [fld(this, f_colorRangeJLabel)])]), jm_addGap, [29, 29, 29])]), jm_addGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_TRAILING), send(send(send(send(send(l_colorAtActionJDialogLayout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_locationJLabel)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [fld(this, f_xJLabel)]), jm_addGap, [18, 18, 18])])]), jm_addGroup, [send(send(send(send(send(send(l_colorAtActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addComponent, [fld(this, f_minBlueJTextField), sf('JcGroupLayout', 'DEFAULT_SIZE'), 40, sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [fld(this, f_minGreenJTextField), sf('JcGroupLayout', 'DEFAULT_SIZE'), 40, sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [fld(this, f_minJLabel), fld(sf('JcGroupLayout', 'Alignment'), f_TRAILING), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [fld(this, f_minRedJTextField), sf('JcGroupLayout', 'DEFAULT_SIZE'), 40, sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [fld(this, f_colorAtXJTextField), sf('JcGroupLayout', 'DEFAULT_SIZE'), 40, sf('JcShort', 'MAX_VALUE')])]), jm_addGap, [16, 16, 16])])]), jm_addGap, [6, 6, 6]), jm_addComponent, [fld(this, f_yJLabel)]), jm_addGap, [24, 24, 24]), jm_addGroup, [send(send(send(send(l_colorAtActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_TRAILING)]), jm_addComponent, [fld(this, f_maxJLabel), fld(sf('JcGroupLayout', 'Alignment'), f_LEADING), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcShort', 'MAX_VALUE')]), jm_addGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING), send(send(send(l_colorAtActionJDialogLayout, jm_createSequentialGroup, []), jm_addGap, [1, 1, 1]), jm_addGroup, [send(send(send(send(l_colorAtActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING), false]), jm_addComponent, [fld(this, f_maxBlueJTextField), fld(sf('JcGroupLayout', 'Alignment'), f_TRAILING)]), jm_addComponent, [fld(this, f_maxRedJTextField), fld(sf('JcGroupLayout', 'Alignment'), f_TRAILING), sf('JcGroupLayout', 'DEFAULT_SIZE'), 43, sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [fld(this, f_maxGreenJTextField), fld(sf('JcGroupLayout', 'Alignment'), f_TRAILING), sf('JcGroupLayout', 'PREFERRED_SIZE'), 43, sf('JcGroupLayout', 'PREFERRED_SIZE')])])]), jm_addComponent, [fld(this, f_colorAtYJTextField), fld(sf('JcGroupLayout', 'Alignment'), f_LEADING), sf('JcGroupLayout', 'DEFAULT_SIZE'), 44, sf('JcShort', 'MAX_VALUE')])]), jm_addGap, [22, 22, 22])]), jm_addGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_TRAILING), send(send(send(l_colorAtActionJDialogLayout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_titleJLabel)]), jm_addGap, [33, 33, 33])])])])])),
        do(send(l_colorAtActionJDialogLayout, jm_setVerticalGroup, [send(send(l_colorAtActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(send(send(send(l_colorAtActionJDialogLayout, jm_createSequentialGroup, []), jm_addContainerGap, []), jm_addComponent, [fld(this, f_titleJLabel)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addGroup, [send(send(send(l_colorAtActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(send(send(send(send(send(send(send(send(send(send(l_colorAtActionJDialogLayout, jm_createSequentialGroup, []), jm_addGap, [15, 15, 15]), jm_addGroup, [send(send(send(send(send(l_colorAtActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_BASELINE)]), jm_addComponent, [fld(this, f_xJLabel)]), jm_addComponent, [fld(this, f_locationJLabel)]), jm_addComponent, [fld(this, f_colorAtXJTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addComponent, [fld(this, f_yJLabel)])]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addGroup, [send(send(send(l_colorAtActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_BASELINE)]), jm_addComponent, [fld(this, f_minJLabel)]), jm_addComponent, [fld(this, f_colorRangeJLabel)])]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addGroup, [send(send(send(l_colorAtActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_BASELINE)]), jm_addComponent, [fld(this, f_minRedJTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addComponent, [fld(this, f_redJLabel)])]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addGroup, [send(send(send(l_colorAtActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_BASELINE)]), jm_addComponent, [fld(this, f_greenJLabel)]), jm_addComponent, [fld(this, f_minGreenJTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')])]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addGroup, [send(send(send(l_colorAtActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_BASELINE)]), jm_addComponent, [fld(this, f_blueJLabel)]), jm_addComponent, [fld(this, f_minBlueJTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')])]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED), 17, sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [fld(this, f_okJButton)])]), jm_addGroup, [send(send(send(send(send(send(send(send(send(send(send(l_colorAtActionJDialogLayout, jm_createSequentialGroup, []), jm_addGap, [14, 14, 14]), jm_addComponent, [fld(this, f_colorAtYJTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_maxJLabel)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_maxRedJTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_maxGreenJTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_maxBlueJTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')])])]), jm_addContainerGap, [])])])),
        do(send(this, jm_setPreferredSize, [new('JcDimension', [100, 0])])),
        do(send(fld(this, f_colorAtActionJButton), jm_setText, ["Edit"])),
        do(send(fld(this, f_colorAtActionJButton), jm_addActionListener, [anon(2, 'JcAnon_org_allbinary_input_automation_actions_script_condition_ColorAtActionScriptConditionJPanel_2', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_colorAtActionJButtonActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_jLabel1), jm_setText, ["Color At:"])),
        local(l_layout, new('JcGroupLayout', [this])),
        do(send(this, jm_setLayout, [l_layout])),
        do(send(l_layout, jm_setHorizontalGroup, [send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(send(l_layout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_jLabel1)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED), 15, sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [fld(this, f_colorAtActionJButton)])])])),
        do(send(l_layout, jm_setVerticalGroup, [send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_BASELINE)]), jm_addComponent, [fld(this, f_jLabel1)]), jm_addComponent, [fld(this, f_colorAtActionJButton)])])]))]).

    
jmethod('JcColorAtActionScriptConditionJPanel', i, jm_okJButtonActionPerformed, [l_evt],
    [nop,
        do(send(this, jm_update, [])),
        do(send(send(this, jm_getColorAtActionJDialog, []), jm_setVisible, [false]))]).

    
jmethod('JcColorAtActionScriptConditionJPanel', i, jm_colorAtActionJButtonActionPerformed, [l_evt],
    [nop,
        do(send(send(this, jm_getColorAtActionJDialog, []), jm_setVisible, [true]))]).

jclass('JcAnon_org_allbinary_input_automation_actions_script_condition_ColorAtActionScriptConditionJPanel_1', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.input.automation.actions.script.condition', anonymous).

jclass('JcAnon_org_allbinary_input_automation_actions_script_condition_ColorAtActionScriptConditionJPanel_2', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.input.automation.actions.script.condition', anonymous).

