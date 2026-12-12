% Generated Code Do Not Modify

jclass('JcBasicTextJDialog', 'JcJDialog', [], [f_closeListenerInterface = null, f_jButton1 = null, f_textJLabel = null], [], 'org.allbinary.gui.dialog', class).

jmethod('JcBasicTextJDialog', s, jclinit, [],
    [nop,
        do(scall('JcJDialog', jclinit, []))]).

    
jmethod('JcBasicTextJDialog', s, jnew, [l_parent, l_modal, l_text],
    [ret(alloc('JcBasicTextJDialog', jinit_JcBasicTextJDialog, [l_parent, l_modal, l_text], false))]).

jmethod('JcBasicTextJDialog', i, jinit_JcBasicTextJDialog, [l_parent, l_modal, l_text],
    [nop,
        do(nv(this, 'JcJDialog', jinit_JcJDialog, [l_parent, l_modal])),
        do(send(this, jm_initComponents, [])),
        do(send(this, jm_setText, [l_text]))]).

    
jmethod('JcBasicTextJDialog', i, jm_setText, [l_text],
    [nop,
        do(send(fld(this, f_textJLabel), jm_setText, [l_text]))]).

    
jmethod('JcBasicTextJDialog', i, jm_addCloseListener, [l_closeListenerInterface],
    [nop,
        set(fld(this, f_closeListenerInterface), l_closeListenerInterface)]).

    
jmethod('JcBasicTextJDialog', s, jnew, [l_text],
    [ret(alloc('JcBasicTextJDialog', jinit_JcBasicTextJDialog, [l_text], false))]).

jmethod('JcBasicTextJDialog', i, jinit_JcBasicTextJDialog, [l_text],
    [nop,
        do(nv(this, 'JcJDialog', jinit_JcJDialog, [])),
        do(send(this, jm_initComponents, [])),
        do(send(fld(this, f_textJLabel), jm_setText, [l_text]))]).

    
jmethod('JcBasicTextJDialog', i, jm_initComponents, [],
    [nop,
        set(fld(this, f_jButton1), new('JcJButton', [])),
        set(fld(this, f_textJLabel), new('JcJLabel', [])),
        do(send(this, jm_setDefaultCloseOperation, [sf('JcWindowConstants', 'DISPOSE_ON_CLOSE')])),
        do(send(fld(this, f_jButton1), jm_setText, ["OK"])),
        do(send(fld(this, f_jButton1), jm_addActionListener, [anon(1, 'JcAnon_org_allbinary_gui_dialog_BasicTextJDialog_1', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_jButton1ActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_textJLabel), jm_setText, ["No Text Set"])),
        local(l_layout, new('JcGroupLayout', [send(this, jm_getContentPane, [])])),
        do(send(send(this, jm_getContentPane, []), jm_setLayout, [l_layout])),
        do(send(l_layout, jm_setHorizontalGroup, [send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(l_layout, jm_createSequentialGroup, []), jm_addGroup, [send(send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(l_layout, jm_createSequentialGroup, []), jm_addGap, [80, 80, 80]), jm_addComponent, [fld(this, f_jButton1)])]), jm_addGroup, [send(send(send(l_layout, jm_createSequentialGroup, []), jm_addContainerGap, []), jm_addComponent, [fld(this, f_textJLabel), sf('JcGroupLayout', 'DEFAULT_SIZE'), 184, sf('JcShort', 'MAX_VALUE')])])]), jm_addContainerGap, [])])])),
        do(send(l_layout, jm_setVerticalGroup, [send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(send(send(l_layout, jm_createSequentialGroup, []), jm_addGap, [20, 20, 20]), jm_addComponent, [fld(this, f_textJLabel), sf('JcGroupLayout', 'PREFERRED_SIZE'), 20, sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addGap, [30, 30, 30]), jm_addComponent, [fld(this, f_jButton1)])])])),
        do(send(this, jm_pack, []))]).

    
jmethod('JcBasicTextJDialog', i, jm_jButton1ActionPerformed, [l_evt],
    [nop,
        do(send(this, jm_setVisible, [false])),
        if(ne(fld(this, f_closeListenerInterface), null), [
            do(send(fld(this, f_closeListenerInterface), jm_onClose, []))], [])]).

    
jmethod('JcBasicTextJDialog', s, jm_main, [l_args],
    [nop,
        do(scall('JcEventQueue', jm_invokeLater, [anon(2, 'JcAnon_org_allbinary_gui_dialog_BasicTextJDialog_2', 'JcARunnable', [], [m(jm_run, [], [nop,
                do(send(new('JcBasicTextJDialog', [new('JcJFrame', []), true, "Test"]), jm_setVisible, [true]))])], [])]))]).

jclass('JcAnon_org_allbinary_gui_dialog_BasicTextJDialog_1', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.gui.dialog', anonymous).

jclass('JcAnon_org_allbinary_gui_dialog_BasicTextJDialog_2', 'JcARunnable', [], [jcap = []], [], 'org.allbinary.gui.dialog', anonymous).

