% Generated Code Do Not Modify

jclass('JcInputAutomationTypeJPanel', 'JcJPanel', [], [f_inputAutomationTypeJComboBox = null, f_jLabel1 = null], [], 'org.allbinary.input.automation.actions.script.condition.processors.input', class).

jmethod('JcInputAutomationTypeJPanel', s, jclinit, [],
    [nop,
        do(scall('JcJPanel', jclinit, []))]).

    
jmethod('JcInputAutomationTypeJPanel', s, jnew, [],
    [ret(alloc('JcInputAutomationTypeJPanel', jinit_JcInputAutomationTypeJPanel, [], false))]).

jmethod('JcInputAutomationTypeJPanel', i, jinit_JcInputAutomationTypeJPanel, [],
    [nop,
        do(nv(this, 'JcJPanel', jinit_JcJPanel, [])),
        do(send(this, jm_initComponents, []))]).

    
jmethod('JcInputAutomationTypeJPanel', i, jm_getInputAutomationTypeJComboBox, [],
    [nop,
        ret(fld(this, f_inputAutomationTypeJComboBox))]).

    
jmethod('JcInputAutomationTypeJPanel', i, jm_setInputAutomationTypeJComboBox, [l_inputAutomationTypeJComboBox],
    [nop,
        set(fld(this, f_inputAutomationTypeJComboBox), l_inputAutomationTypeJComboBox)]).

    
jmethod('JcInputAutomationTypeJPanel', i, jm_initComponents, [],
    [nop,
        set(fld(this, f_inputAutomationTypeJComboBox), new('JcJComboBox', [])),
        set(fld(this, f_jLabel1), new('JcJLabel', [])),
        do(send(fld(this, f_inputAutomationTypeJComboBox), jm_setModel, [new('JcDefaultComboBoxModel', [arr(["DirectX", "DirectX 8", "Low Level", "Java Robot"])])])),
        do(send(fld(this, f_jLabel1), jm_setText, ["Input Type:"])),
        local(l_layout, new('JcGroupLayout', [this])),
        do(send(this, jm_setLayout, [l_layout])),
        do(send(l_layout, jm_setHorizontalGroup, [send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(send(l_layout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_jLabel1)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_inputAutomationTypeJComboBox), 0, 98, sf('JcShort', 'MAX_VALUE')])])])),
        do(send(l_layout, jm_setVerticalGroup, [send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_BASELINE)]), jm_addComponent, [fld(this, f_jLabel1)]), jm_addComponent, [fld(this, f_inputAutomationTypeJComboBox), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')])])]))]).

