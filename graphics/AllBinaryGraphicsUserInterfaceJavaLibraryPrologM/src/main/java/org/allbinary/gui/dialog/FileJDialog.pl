% Generated Code Do Not Modify

jclass('JcFileJDialog', 'JcJDialog', [], [f_logUtil = null, f_finishedListenerInterface = null, f_jFileChooser1 = null], [], 'org.allbinary.gui.dialog', class).

jmethod('JcFileJDialog', s, jclinit, [],
    [nop,
        do(scall('JcJDialog', jclinit, []))]).

    
jmethod('JcFileJDialog', s, jnew, [],
    [ret(alloc('JcFileJDialog', jinit_JcFileJDialog, [], false))]).

jmethod('JcFileJDialog', i, jinit_JcFileJDialog, [],
    [nop,
        do(nv(this, 'JcJDialog', jinit_JcJDialog, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        do(send(this, jm_initComponents, [])),
        do(send(send(this, jm_getJFileChooser1, []), jm_setMultiSelectionEnabled, [true]))]).

    
jmethod('JcFileJDialog', s, jnew, [l_parent, l_modal],
    [ret(alloc('JcFileJDialog', jinit_JcFileJDialog, [l_parent, l_modal], false))]).

jmethod('JcFileJDialog', i, jinit_JcFileJDialog, [l_parent, l_modal],
    [nop,
        do(nv(this, 'JcJDialog', jinit_JcJDialog, [l_parent, l_modal])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        do(send(this, jm_initComponents, [])),
        do(send(send(this, jm_getJFileChooser1, []), jm_setMultiSelectionEnabled, [true]))]).

    
jmethod('JcFileJDialog', i, jm_addFinishedListener, [l_finishedListenerInterface],
    [nop,
        set(fld(this, f_finishedListenerInterface), l_finishedListenerInterface)]).

    
jmethod('JcFileJDialog', i, jm_initComponents, [],
    [nop,
        set(fld(this, f_jFileChooser1), new('JcJFileChooser', [])),
        do(send(this, jm_setDefaultCloseOperation, [sf('JcWindowConstants', 'DISPOSE_ON_CLOSE')])),
        do(send(fld(this, f_jFileChooser1), jm_addActionListener, [anon(1, 'JcAnon_org_allbinary_gui_dialog_FileJDialog_1', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_jFileChooser1ActionPerformed, [l_evt]))])], [])])),
        local(l_layout, new('JcGroupLayout', [send(this, jm_getContentPane, [])])),
        do(send(send(this, jm_getContentPane, []), jm_setLayout, [l_layout])),
        do(send(l_layout, jm_setHorizontalGroup, [send(send(l_layout, jm_createParallelGroup, [sf('JcGroupLayout', 'LEADING')]), jm_add, [sf('JcGroupLayout', 'TRAILING'), send(send(send(send(l_layout, jm_createSequentialGroup, []), jm_addContainerGap, [sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcShort', 'MAX_VALUE')]), jm_add, [fld(this, f_jFileChooser1), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addContainerGap, [])])])),
        do(send(l_layout, jm_setVerticalGroup, [send(send(l_layout, jm_createParallelGroup, [sf('JcGroupLayout', 'LEADING')]), jm_add, [send(send(send(send(l_layout, jm_createSequentialGroup, []), jm_addContainerGap, []), jm_add, [fld(this, f_jFileChooser1), sf('JcGroupLayout', 'PREFERRED_SIZE'), 357, sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addContainerGap, [sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcShort', 'MAX_VALUE')])])])),
        do(send(this, jm_pack, []))]).

    
jmethod('JcFileJDialog', i, jm_jFileChooser1ActionPerformed, [l_evt],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [cat(str("Starting Action Command: "), str(send(l_evt, jm_getActionCommand, []))), this, "ActionPerformed"])),
        local(l_files, send(send(this, jm_getJFileChooser1, []), jm_getSelectedFiles, [])),
        if(eq(send(l_evt, jm_getActionCommand, []), fld(send(this, jm_getJFileChooser1, []), f_CANCEL_SELECTION)), [
            do(send(this, jm_setVisible, [false]))], []),
        if(eq(send(l_evt, jm_getActionCommand, []), fld(send(this, jm_getJFileChooser1, []), f_APPROVE_SELECTION)), [
            if(and(ne(l_files, null), cmp(gt, alen(l_files), 0)), [
                do(send(fld(this, f_finishedListenerInterface), jm_onFiles, [l_files]))], [])], [])]).

    
jmethod('JcFileJDialog', s, jm_main, [l_args],
    [nop,
        do(scall('JcEventQueue', jm_invokeLater, [anon(2, 'JcAnon_org_allbinary_gui_dialog_FileJDialog_2', 'JcARunnable', [], [m(jm_run, [], [nop,
                do(send(new('JcFileJDialog', [new('JcJFrame', []), true]), jm_setVisible, [true]))])], [])]))]).

    
jmethod('JcFileJDialog', i, jm_getJFileChooser1, [],
    [nop,
        ret(fld(this, f_jFileChooser1))]).

    
jmethod('JcFileJDialog', i, jm_setJFileChooser1, [l_jFileChooser1],
    [nop,
        set(fld(this, f_jFileChooser1), l_jFileChooser1)]).

jclass('JcAnon_org_allbinary_gui_dialog_FileJDialog_1', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.gui.dialog', anonymous).

jclass('JcAnon_org_allbinary_gui_dialog_FileJDialog_2', 'JcARunnable', [], [jcap = []], [], 'org.allbinary.gui.dialog', anonymous).

