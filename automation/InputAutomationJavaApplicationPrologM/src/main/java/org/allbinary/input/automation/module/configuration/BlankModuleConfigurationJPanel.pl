% Generated Code Do Not Modify

jclass('JcBlankModuleConfigurationJPanel', 'JcJPanel', [], [f_jLabel1 = null], [], 'org.allbinary.input.automation.module.configuration', class).

jmethod('JcBlankModuleConfigurationJPanel', s, jclinit, [],
    [nop,
        do(scall('JcJPanel', jclinit, []))]).

    
jmethod('JcBlankModuleConfigurationJPanel', s, jnew, [],
    [ret(alloc('JcBlankModuleConfigurationJPanel', jinit_JcBlankModuleConfigurationJPanel, [], false))]).

jmethod('JcBlankModuleConfigurationJPanel', i, jinit_JcBlankModuleConfigurationJPanel, [],
    [nop,
        do(nv(this, 'JcJPanel', jinit_JcJPanel, [])),
        do(send(this, jm_initComponents, []))]).

    
jmethod('JcBlankModuleConfigurationJPanel', i, jm_initComponents, [],
    [nop,
        set(fld(this, f_jLabel1), new('JcJLabel', [])),
        do(send(fld(this, f_jLabel1), jm_setText, ["No Configuration Available"])),
        local(l_layout, new('JcGroupLayout', [this])),
        do(send(this, jm_setLayout, [l_layout])),
        do(send(l_layout, jm_setHorizontalGroup, [send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_TRAILING), send(send(send(send(l_layout, jm_createSequentialGroup, []), jm_addContainerGap, [231, sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [fld(this, f_jLabel1)]), jm_addGap, [225, 225, 225])])])),
        do(send(l_layout, jm_setVerticalGroup, [send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(send(l_layout, jm_createSequentialGroup, []), jm_addContainerGap, []), jm_addComponent, [fld(this, f_jLabel1)]), jm_addContainerGap, [362, sf('JcShort', 'MAX_VALUE')])])]))]).

