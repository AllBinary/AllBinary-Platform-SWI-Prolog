% Generated Code Do Not Modify

jclass('JcRotateJDialog', 'JcJDialog', [], [f_logUtil = null, f_hashMap = null, f_angleIncrementJTextField = null, f_jButton1 = null, f_jLabel1 = null, f_jLabel2 = null, f_jPanel1 = null, f_totalRotationJTextField = null], [], 'org.allbinary.graphics.j2me.dialog', class).

jmethod('JcRotateJDialog', s, jclinit, [],
    [nop,
        do(scall('JcJDialog', jclinit, []))]).

    
jmethod('JcRotateJDialog', s, jnew, [l_parent, l_modal],
    [ret(alloc('JcRotateJDialog', jinit_JcRotateJDialog, [l_parent, l_modal], false))]).

jmethod('JcRotateJDialog', i, jinit_JcRotateJDialog, [l_parent, l_modal],
    [nop,
        do(nv(this, 'JcJDialog', jinit_JcJDialog, [l_parent, l_modal])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_hashMap), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(this, jm_initComponents, []))]).

    
jmethod('JcRotateJDialog', i, jm_initComponents, [],
    [nop,
        set(fld(this, f_angleIncrementJTextField), new('JcJTextField', [])),
        set(fld(this, f_jLabel1), new('JcJLabel', [])),
        set(fld(this, f_totalRotationJTextField), new('JcJTextField', [])),
        set(fld(this, f_jLabel2), new('JcJLabel', [])),
        set(fld(this, f_jPanel1), new('JcJPanel', [])),
        set(fld(this, f_jButton1), new('JcJButton', [])),
        do(send(this, jm_setDefaultCloseOperation, [sf('JcWindowConstants', 'DISPOSE_ON_CLOSE')])),
        do(send(fld(this, f_angleIncrementJTextField), jm_setText, ["36"])),
        do(send(fld(this, f_jLabel1), jm_setText, ["Angle Increment:"])),
        do(send(fld(this, f_totalRotationJTextField), jm_setText, ["360"])),
        do(send(fld(this, f_jLabel2), jm_setText, ["Total Angular Rotation:"])),
        do(send(fld(this, f_jButton1), jm_setText, ["OK"])),
        do(send(fld(this, f_jButton1), jm_addActionListener, [anon(1, 'JcAnon_org_allbinary_graphics_j2me_dialog_RotateJDialog_1', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_jButton1ActionPerformed, [l_evt]))])], [])])),
        local(l_jPanel1Layout, new('JcGroupLayout', [fld(this, f_jPanel1)])),
        do(send(fld(this, f_jPanel1), jm_setLayout, [l_jPanel1Layout])),
        do(send(l_jPanel1Layout, jm_setHorizontalGroup, [send(send(l_jPanel1Layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(send(l_jPanel1Layout, jm_createSequentialGroup, []), jm_addGap, [62, 62, 62]), jm_addComponent, [fld(this, f_jButton1)]), jm_addContainerGap, [62, sf('JcShort', 'MAX_VALUE')])])])),
        do(send(l_jPanel1Layout, jm_setVerticalGroup, [send(send(l_jPanel1Layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addComponent, [fld(this, f_jButton1)])])),
        local(l_layout, new('JcGroupLayout', [send(this, jm_getContentPane, [])])),
        do(send(send(this, jm_getContentPane, []), jm_setLayout, [l_layout])),
        do(send(l_layout, jm_setHorizontalGroup, [send(send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(send(send(send(l_layout, jm_createSequentialGroup, []), jm_addContainerGap, []), jm_addGroup, [send(send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_TRAILING)]), jm_addComponent, [fld(this, f_jLabel1)]), jm_addComponent, [fld(this, f_jLabel2)])]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_UNRELATED)]), jm_addGroup, [send(send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addComponent, [fld(this, f_totalRotationJTextField), fld(sf('JcGroupLayout', 'Alignment'), f_TRAILING), sf('JcGroupLayout', 'DEFAULT_SIZE'), 31, sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [fld(this, f_angleIncrementJTextField), fld(sf('JcGroupLayout', 'Alignment'), f_TRAILING), sf('JcGroupLayout', 'PREFERRED_SIZE'), 31, sf('JcGroupLayout', 'PREFERRED_SIZE')])]), jm_addContainerGap, [])]), jm_addComponent, [fld(this, f_jPanel1), fld(sf('JcGroupLayout', 'Alignment'), f_TRAILING), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcShort', 'MAX_VALUE')])])),
        do(send(l_layout, jm_setVerticalGroup, [send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(send(send(send(send(send(l_layout, jm_createSequentialGroup, []), jm_addContainerGap, []), jm_addGroup, [send(send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_BASELINE)]), jm_addComponent, [fld(this, f_angleIncrementJTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addComponent, [fld(this, f_jLabel1)])]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addGroup, [send(send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_BASELINE)]), jm_addComponent, [fld(this, f_totalRotationJTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addComponent, [fld(this, f_jLabel2)])]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED), 16, sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [fld(this, f_jPanel1), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addContainerGap, [])])])),
        do(send(this, jm_pack, []))]).

    
jmethod('JcRotateJDialog', i, jm_jButton1ActionPerformed, [l_evt],
    [nop,
        try([
            do(send(fld(this, f_hashMap), jm_put, [0, scall('JcInteger', jm_valueOf, [send(fld(this, f_angleIncrementJTextField), jm_getText, [])])])),
            do(send(fld(this, f_hashMap), jm_put, [1, scall('JcInteger', jm_valueOf, [send(fld(this, f_totalRotationJTextField), jm_getText, [])])])),
            do(send(send(this, jm_getParent, []), jm_onHashMap, [fld(this, f_hashMap)])),
            do(send(this, jm_setVisible, [false]))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_putF, [fld(l_commonStrings, f_EXCEPTION), this, "jButton1ActionPerformed"]))])], none)]).

    
jmethod('JcRotateJDialog', s, jm_main, [l_args],
    [nop,
        do(scall('JcEventQueue', jm_invokeLater, [anon(2, 'JcAnon_org_allbinary_graphics_j2me_dialog_RotateJDialog_2', 'JcARunnable', [], [m(jm_run, [], [nop,
                local(l_dialog, new('JcRotateJDialog', [new('JcJFrame', []), true])),
                do(send(l_dialog, jm_addWindowListener, [anon(3, 'JcAnon_org_allbinary_graphics_j2me_dialog_RotateJDialog_3', 'JcWindowAdapter', [], [m(jm_windowClosing, [l_e], [nop,
                        do(scall('JcSystem', jm_exit, [0]))])], [])])),
                do(send(l_dialog, jm_setVisible, [true]))])], [])]))]).

jclass('JcAnon_org_allbinary_graphics_j2me_dialog_RotateJDialog_1', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.graphics.j2me.dialog', anonymous).

jclass('JcAnon_org_allbinary_graphics_j2me_dialog_RotateJDialog_2', 'JcARunnable', [], [jcap = []], [], 'org.allbinary.graphics.j2me.dialog', anonymous).

jclass('JcAnon_org_allbinary_graphics_j2me_dialog_RotateJDialog_3', 'JcWindowAdapter', [], [jcap = []], [], 'org.allbinary.graphics.j2me.dialog', anonymous).

