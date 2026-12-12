% Generated Code Do Not Modify

jclass('JcProfileActionScriptItem', 'JcDefaultMutableTreeNode', ['JcProfileActionScriptItemInterface', 'JcActionListener'], [f_logUtil = null, f_commonStrings = null, f_jPopupMenu = null], ['EDIT' = null, 'DELETE' = null, 'NEW_CONDITION' = null, 'NEW_INPUT' = null, 'NEW_OUTPUT' = null, 'NEW_COLOR_AT' = null, 'NEW_TIME_INTERVAL' = null, 'NEW_ALWAYS' = null, 'NEW_KEY_INPUT' = null, 'NEW_MOUSE_INPUT' = null, 'NEW_JOYSTICK_INPUT' = null, 'NEW_IMAGE_OUTPUT' = null], 'org.allbinary.input.automation.actions.script', class).

jmethod('JcProfileActionScriptItem', s, jclinit, [],
    [nop,
        do(scall('JcDefaultMutableTreeNode', jclinit, [])),
        set(sf('JcProfileActionScriptItem', 'EDIT'), "Edit"),
        set(sf('JcProfileActionScriptItem', 'DELETE'), "Delete"),
        set(sf('JcProfileActionScriptItem', 'NEW_CONDITION'), "New Condition"),
        set(sf('JcProfileActionScriptItem', 'NEW_INPUT'), "New Input"),
        set(sf('JcProfileActionScriptItem', 'NEW_OUTPUT'), "New Output"),
        set(sf('JcProfileActionScriptItem', 'NEW_COLOR_AT'), "Color At"),
        set(sf('JcProfileActionScriptItem', 'NEW_TIME_INTERVAL'), "Time Interval"),
        set(sf('JcProfileActionScriptItem', 'NEW_ALWAYS'), "Always On/Off"),
        set(sf('JcProfileActionScriptItem', 'NEW_KEY_INPUT'), "Key"),
        set(sf('JcProfileActionScriptItem', 'NEW_MOUSE_INPUT'), "Mouse"),
        set(sf('JcProfileActionScriptItem', 'NEW_JOYSTICK_INPUT'), "Joystick"),
        set(sf('JcProfileActionScriptItem', 'NEW_IMAGE_OUTPUT'), "Image")]).

    
jmethod('JcProfileActionScriptItem', s, jnew, [l_label, l_node],
    [ret(alloc('JcProfileActionScriptItem', jinit_JcProfileActionScriptItem, [l_label, l_node], false))]).

jmethod('JcProfileActionScriptItem', i, jinit_JcProfileActionScriptItem, [l_label, l_node],
    [nop,
        do(nv(this, 'JcDefaultMutableTreeNode', jinit_JcDefaultMutableTreeNode, [l_label])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        do(send(this, jm_init, [])),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str("Label: "), str(l_label)), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))]).

    
jmethod('JcProfileActionScriptItem', s, jnew, [l_label],
    [ret(alloc('JcProfileActionScriptItem', jinit_JcProfileActionScriptItem, [l_label], false))]).

jmethod('JcProfileActionScriptItem', i, jinit_JcProfileActionScriptItem, [l_label],
    [nop,
        do(nv(this, 'JcDefaultMutableTreeNode', jinit_JcDefaultMutableTreeNode, [l_label])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        do(send(this, jm_init, [])),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str("Label: "), str(l_label)), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))]).

    
jmethod('JcProfileActionScriptItem', i, jm_init, [],
    [nop,
        do(send(this, jm_setJPopupMenu, [new('JcJPopupMenu', [])])),
        local(l_jMenuItemEdit, new('JcJMenuItem', [sf('JcProfileActionScriptItem', 'EDIT')])),
        local(l_jMenuItemDelete, new('JcJMenuItem', [sf('JcProfileActionScriptItem', 'DELETE')])),
        do(send(l_jMenuItemEdit, jm_addActionListener, [this])),
        do(send(l_jMenuItemDelete, jm_addActionListener, [this])),
        do(send(send(this, jm_getJPopupMenu, []), jm_add, [l_jMenuItemEdit])),
        do(send(send(this, jm_getJPopupMenu, []), jm_add, [l_jMenuItemDelete]))]).

    
jmethod('JcProfileActionScriptItem', i, jm_process, [l_frame],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcProfileActionScriptItem', i, jm_getJPopupMenu, [],
    [nop,
        ret(fld(this, f_jPopupMenu))]).

    
jmethod('JcProfileActionScriptItem', i, jm_showDialog, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcProfileActionScriptItem', i, jm_actionPerformed, [l_actionEvent],
    [nop,
        if(eq(send(send(l_actionEvent, jm_getActionCommand, []), jm_compareTo, [sf('JcProfileActionScriptItem', 'EDIT')]), 0), [
            do(send(this, jm_showDialog, []))], [])]).

    
jmethod('JcProfileActionScriptItem', i, jm_setJPopupMenu, [l_jPopupMenu],
    [nop,
        set(fld(this, f_jPopupMenu), l_jPopupMenu)]).

