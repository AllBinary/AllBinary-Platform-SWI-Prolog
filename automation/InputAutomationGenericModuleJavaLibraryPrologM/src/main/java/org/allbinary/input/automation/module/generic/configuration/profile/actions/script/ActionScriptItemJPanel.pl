% Generated Code Do Not Modify

jclass('JcActionScriptItemJPanel', 'JcJPanel', [], [f_childActionScriptConditionJPanel = null, f_newActionScriptConditionJPanel = null, f_newActionScriptInputJPanel = null, f_removeJPanel = null, f_scriptItemJPanel = null], [], 'org.allbinary.input.automation.module.generic.configuration.profile.actions.script', class).

jmethod('JcActionScriptItemJPanel', s, jclinit, [],
    [nop,
        do(scall('JcJPanel', jclinit, []))]).

    
jmethod('JcActionScriptItemJPanel', s, jnew, [],
    [ret(alloc('JcActionScriptItemJPanel', jinit_JcActionScriptItemJPanel, [], false))]).

jmethod('JcActionScriptItemJPanel', i, jinit_JcActionScriptItemJPanel, [],
    [nop,
        do(nv(this, 'JcJPanel', jinit_JcJPanel, [])),
        do(send(this, jm_initComponents, []))]).

    
jmethod('JcActionScriptItemJPanel', i, jm_getNewActionScriptInputJPanel, [],
    [nop,
        ret(fld(this, f_newActionScriptInputJPanel))]).

    
jmethod('JcActionScriptItemJPanel', i, jm_setNewActionScriptInputJPanel, [l_newActionScriptInputJPanel],
    [nop,
        set(fld(this, f_newActionScriptInputJPanel), l_newActionScriptInputJPanel)]).

    
jmethod('JcActionScriptItemJPanel', i, jm_getRemoveJPanel, [],
    [nop,
        ret(fld(this, f_removeJPanel))]).

    
jmethod('JcActionScriptItemJPanel', i, jm_setRemoveJPanel, [l_removeJPanel],
    [nop,
        set(fld(this, f_removeJPanel), l_removeJPanel)]).

    
jmethod('JcActionScriptItemJPanel', i, jm_getScriptItemJPanel, [],
    [nop,
        ret(fld(this, f_scriptItemJPanel))]).

    
jmethod('JcActionScriptItemJPanel', i, jm_setScriptItemJPanel, [l_scriptItemJPanel],
    [nop,
        set(fld(this, f_scriptItemJPanel), l_scriptItemJPanel)]).

    
jmethod('JcActionScriptItemJPanel', i, jm_getNewActionScriptConditionJPanel, [],
    [nop,
        ret(fld(this, f_newActionScriptConditionJPanel))]).

    
jmethod('JcActionScriptItemJPanel', i, jm_setNewActionScriptConditionJPanel, [l_newActionScriptConditionJPanel],
    [nop,
        set(fld(this, f_newActionScriptConditionJPanel), l_newActionScriptConditionJPanel)]).

    
jmethod('JcActionScriptItemJPanel', i, jm_getChildActionScriptConditionJPanel, [],
    [nop,
        ret(fld(this, f_childActionScriptConditionJPanel))]).

    
jmethod('JcActionScriptItemJPanel', i, jm_setChildActionScriptConditionJPanel, [l_childActionScriptConditionJPanel],
    [nop,
        set(fld(this, f_childActionScriptConditionJPanel), l_childActionScriptConditionJPanel)]).

    
jmethod('JcActionScriptItemJPanel', i, jm_initComponents, [],
    [nop,
        set(fld(this, f_newActionScriptInputJPanel), new('JcJPanel', [])),
        set(fld(this, f_childActionScriptConditionJPanel), new('JcJPanel', [])),
        set(fld(this, f_newActionScriptConditionJPanel), new('JcJPanel', [])),
        set(fld(this, f_scriptItemJPanel), new('JcJPanel', [])),
        set(fld(this, f_removeJPanel), new('JcJPanel', [])),
        do(send(fld(this, f_newActionScriptInputJPanel), jm_setLayout, [new('JcGridLayout', [1, 0])])),
        local(l_childActionScriptConditionJPanelLayout, new('JcGroupLayout', [fld(this, f_childActionScriptConditionJPanel)])),
        do(send(fld(this, f_childActionScriptConditionJPanel), jm_setLayout, [l_childActionScriptConditionJPanelLayout])),
        do(send(l_childActionScriptConditionJPanelLayout, jm_setHorizontalGroup, [send(send(l_childActionScriptConditionJPanelLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGap, [0, 229, sf('JcShort', 'MAX_VALUE')])])),
        do(send(l_childActionScriptConditionJPanelLayout, jm_setVerticalGroup, [send(send(l_childActionScriptConditionJPanelLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGap, [0, 8, sf('JcShort', 'MAX_VALUE')])])),
        do(send(fld(this, f_newActionScriptConditionJPanel), jm_setLayout, [new('JcGridLayout', [1, 0])])),
        do(send(fld(this, f_scriptItemJPanel), jm_setLayout, [new('JcGridLayout', [1, 1])])),
        do(send(fld(this, f_removeJPanel), jm_setLayout, [new('JcGridLayout', [1, 1])])),
        do(send(fld(this, f_removeJPanel), jm_setMinimumSize, [new('JcDimension', [30, 20])])),
        local(l_layout, new('JcGroupLayout', [this])),
        do(send(this, jm_setLayout, [l_layout])),
        do(send(l_layout, jm_setHorizontalGroup, [send(send(send(send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(send(l_layout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_scriptItemJPanel), sf('JcGroupLayout', 'PREFERRED_SIZE'), 167, sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_removeJPanel), sf('JcGroupLayout', 'DEFAULT_SIZE'), 56, sf('JcShort', 'MAX_VALUE')])]), jm_addComponent, [fld(this, f_newActionScriptInputJPanel), sf('JcGroupLayout', 'DEFAULT_SIZE'), 229, sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [fld(this, f_newActionScriptConditionJPanel), sf('JcGroupLayout', 'DEFAULT_SIZE'), 229, sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [fld(this, f_childActionScriptConditionJPanel), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcShort', 'MAX_VALUE')])])),
        do(send(l_layout, jm_setVerticalGroup, [send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(send(send(send(send(send(l_layout, jm_createSequentialGroup, []), jm_addGroup, [send(send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addComponent, [fld(this, f_scriptItemJPanel), sf('JcGroupLayout', 'DEFAULT_SIZE'), 31, sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [fld(this, f_removeJPanel), fld(sf('JcGroupLayout', 'Alignment'), f_TRAILING), sf('JcGroupLayout', 'DEFAULT_SIZE'), 31, sf('JcShort', 'MAX_VALUE')])]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_childActionScriptConditionJPanel), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_newActionScriptConditionJPanel), sf('JcGroupLayout', 'PREFERRED_SIZE'), 28, sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_newActionScriptInputJPanel), sf('JcGroupLayout', 'PREFERRED_SIZE'), 30, sf('JcGroupLayout', 'PREFERRED_SIZE')])])]))]).

