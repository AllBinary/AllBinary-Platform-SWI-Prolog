% Generated Code Do Not Modify

jclass('JcBasicProfileActionScriptCondition', 'JcProfileActionScriptItem', ['JcProfileActionScriptConditionInterface'], [f_logUtil_BasicProfileActionScriptCondition = null, f_profileActionProcessorInterfaceVector = null, f_profileActionConditionInterfaceVector = null], [], 'org.allbinary.input.automation.actions.script.condition', class).

jmethod('JcBasicProfileActionScriptCondition', s, jclinit, [],
    [nop,
        do(scall('JcProfileActionScriptItem', jclinit, []))]).

    
jmethod('JcBasicProfileActionScriptCondition', s, jnew, [l_label, l_node],
    [ret(alloc('JcBasicProfileActionScriptCondition', jinit_JcBasicProfileActionScriptCondition, [l_label, l_node], false))]).

jmethod('JcBasicProfileActionScriptCondition', i, jinit_JcBasicProfileActionScriptCondition, [l_label, l_node],
    [nop,
        do(nv(this, 'JcProfileActionScriptItem', jinit_JcProfileActionScriptItem, [l_label, l_node])),
        set(fld(this, f_logUtil_BasicProfileActionScriptCondition), scall('JcLogUtil', jm_getInstance, [])),
        do(send(this, jm_init, [])),
        local(l_nodeList, send(l_node, jm_getChildNodes, [])),
        for([local(l_index, 0)], cmp(lt, l_index, send(l_nodeList, jm_getLength, [])), [do(pre(l_index, i, 1))], [
            local(l_actionItemNode, send(l_nodeList, jm_item, [l_index])),
            if(eq(send(l_actionItemNode, jm_getNodeType, []), sf('JcNode', 'ELEMENT_NODE')), [
                if(eq(send(send(l_actionItemNode, jm_getNodeName, []), jm_compareTo, [sf('JcGenericProfileActionScriptConditionData', 'NAME')]), 0), [
                    do(send(this, jm_addCondition, [scall('JcProfileActionScriptConditionFactory', jm_getInstance, [l_actionItemNode])]))], [
                    if(eq(send(send(l_actionItemNode, jm_getNodeName, []), jm_compareTo, [sf('JcGenericProfileActionScriptInputData', 'NAME')]), 0), [
                    do(send(this, jm_addProcessor, [scall('JcProfileActionScriptInputFactory', jm_getInstance, [l_actionItemNode])]))], [
                    if(eq(send(send(l_actionItemNode, jm_getNodeName, []), jm_compareTo, [sf('JcGenericProfileActionScriptOutputData', 'NAME')]), 0), [
                    do(send(this, jm_addProcessor, [scall('JcProfileActionScriptOutputFactory', jm_getInstance, [l_actionItemNode])]))], [])])])], [])])]).

    
jmethod('JcBasicProfileActionScriptCondition', i, jm_addProcessorNodes, [l_node],
    [nop,
        local(l_nodeList, send(l_node, jm_getChildNodes, [])),
        for([local(l_index, 0)], cmp(lt, l_index, send(l_nodeList, jm_getLength, [])), [do(pre(l_index, i, 1))], [
            local(l_processorActionItemNode, send(l_nodeList, jm_item, [l_index])),
            if(eq(send(send(l_processorActionItemNode, jm_getNodeName, []), jm_compareTo, [sf('JcGenericProfileActionScriptInputData', 'NAME')]), 0), [
                do(send(this, jm_addProcessor, [scall('JcProfileActionScriptInputFactory', jm_getInstance, [l_processorActionItemNode])]))], [
                if(eq(send(send(l_processorActionItemNode, jm_getNodeName, []), jm_compareTo, [sf('JcGenericProfileActionScriptOutputData', 'NAME')]), 0), [
                do(send(this, jm_addProcessor, [scall('JcProfileActionScriptOutputFactory', jm_getInstance, [l_processorActionItemNode])]))], [])])])]).

    
jmethod('JcBasicProfileActionScriptCondition', s, jnew, [l_label],
    [ret(alloc('JcBasicProfileActionScriptCondition', jinit_JcBasicProfileActionScriptCondition, [l_label], false))]).

jmethod('JcBasicProfileActionScriptCondition', i, jinit_JcBasicProfileActionScriptCondition, [l_label],
    [nop,
        do(nv(this, 'JcProfileActionScriptItem', jinit_JcProfileActionScriptItem, [l_label])),
        set(fld(this, f_logUtil_BasicProfileActionScriptCondition), scall('JcLogUtil', jm_getInstance, [])),
        do(send(this, jm_init, []))]).

    
jmethod('JcBasicProfileActionScriptCondition', i, jm_init, [],
    [nop,
        do(send(this, jm_setProfileActionProcessorInterfaceVector, [new('JcBasicArrayListD', [])])),
        do(send(this, jm_setProfileActionConditionInterfaceVector, [new('JcBasicArrayListD', [])])),
        do(send(send(this, jm_getJPopupMenu, []), jm_add, [send(this, jm_getConditionJPopupMenu, [])])),
        do(send(send(this, jm_getJPopupMenu, []), jm_add, [send(this, jm_getInputJPopupMenu, [])])),
        do(send(send(this, jm_getJPopupMenu, []), jm_add, [send(this, jm_getOutputJPopupMenu, [])]))]).

    
jmethod('JcBasicProfileActionScriptCondition', i, jm_getConditionJPopupMenu, [],
    [nop,
        local(l_jMenu, new('JcJMenu', [sf('JcProfileActionScriptItem', 'NEW_CONDITION')])),
        local(l_jMenuItemColorAt, new('JcJMenuItem', [sf('JcProfileActionScriptItem', 'NEW_COLOR_AT')])),
        local(l_jMenuItemAlways, new('JcJMenuItem', [sf('JcProfileActionScriptItem', 'NEW_ALWAYS')])),
        local(l_jMenuItemTimeInterval, new('JcJMenuItem', [sf('JcProfileActionScriptItem', 'NEW_TIME_INTERVAL')])),
        do(send(l_jMenuItemColorAt, jm_addActionListener, [this])),
        do(send(l_jMenuItemAlways, jm_addActionListener, [this])),
        do(send(l_jMenuItemTimeInterval, jm_addActionListener, [this])),
        do(send(l_jMenu, jm_add, [l_jMenuItemColorAt])),
        do(send(l_jMenu, jm_add, [l_jMenuItemAlways])),
        do(send(l_jMenu, jm_add, [l_jMenuItemTimeInterval])),
        ret(l_jMenu)]).

    
jmethod('JcBasicProfileActionScriptCondition', i, jm_getInputJPopupMenu, [],
    [nop,
        local(l_jMenu, new('JcJMenu', [sf('JcProfileActionScriptItem', 'NEW_INPUT')])),
        local(l_jMenuItemKey, new('JcJMenuItem', [sf('JcProfileActionScriptItem', 'NEW_KEY_INPUT')])),
        local(l_jMenuItemMouse, new('JcJMenuItem', [sf('JcProfileActionScriptItem', 'NEW_MOUSE_INPUT')])),
        local(l_jMenuItemJoystick, new('JcJMenuItem', [sf('JcProfileActionScriptItem', 'NEW_JOYSTICK_INPUT')])),
        do(send(l_jMenuItemKey, jm_addActionListener, [this])),
        do(send(l_jMenuItemMouse, jm_addActionListener, [this])),
        do(send(l_jMenuItemJoystick, jm_addActionListener, [this])),
        do(send(l_jMenu, jm_add, [l_jMenuItemKey])),
        do(send(l_jMenu, jm_add, [l_jMenuItemMouse])),
        do(send(l_jMenu, jm_add, [l_jMenuItemJoystick])),
        ret(l_jMenu)]).

    
jmethod('JcBasicProfileActionScriptCondition', i, jm_getOutputJPopupMenu, [],
    [nop,
        local(l_jMenu, new('JcJMenu', [sf('JcProfileActionScriptItem', 'NEW_OUTPUT')])),
        local(l_jMenuItemImage, new('JcJMenuItem', [sf('JcProfileActionScriptItem', 'NEW_IMAGE_OUTPUT')])),
        do(send(l_jMenuItemImage, jm_addActionListener, [this])),
        do(send(l_jMenu, jm_add, [l_jMenuItemImage])),
        ret(l_jMenu)]).

    
jmethod('JcBasicProfileActionScriptCondition', i, jm_addProcessor, [l_profileActionProcessorInterface],
    [nop,
        do(send(fld(this, f_logUtil_BasicProfileActionScriptCondition), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "addInput"])),
        do(send(send(this, jm_getProfileActionProcessorInterfaceVector, []), jm_add, [l_profileActionProcessorInterface])),
        do(send(this, jm_add, [l_profileActionProcessorInterface]))]).

    
jmethod('JcBasicProfileActionScriptCondition', i, jm_removeProcessor, [l_profileActionProcessorInterface],
    [nop,
        do(send(fld(this, f_logUtil_BasicProfileActionScriptCondition), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "removeInput"])),
        do(send(send(this, jm_getProfileActionProcessorInterfaceVector, []), jm_remove, [l_profileActionProcessorInterface])),
        do(send(this, jm_remove, [l_profileActionProcessorInterface]))]).

    
jmethod('JcBasicProfileActionScriptCondition', i, jm_removeCondition, [l_profileActionScriptNodeInterface],
    [nop,
        do(send(fld(this, f_logUtil_BasicProfileActionScriptCondition), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "removeCondition"])),
        do(send(send(this, jm_getProfileActionConditionInterfaceVector, []), jm_remove, [l_profileActionScriptNodeInterface])),
        do(send(this, jm_remove, [l_profileActionScriptNodeInterface]))]).

    
jmethod('JcBasicProfileActionScriptCondition', i, jm_addCondition, [l_profileActionScriptNodeInterface],
    [nop,
        do(send(fld(this, f_logUtil_BasicProfileActionScriptCondition), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "addCondition"])),
        do(send(send(this, jm_getProfileActionConditionInterfaceVector, []), jm_add, [l_profileActionScriptNodeInterface])),
        do(send(this, jm_add, [l_profileActionScriptNodeInterface]))]).

    
jmethod('JcBasicProfileActionScriptCondition', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_node, send(l_document, jm_createElement, [sf('JcGenericProfileActionScriptConditionData', 'NAME')])),
        local(l_profileActionConditionInterfaceVector, send(this, jm_getProfileActionConditionInterfaceVector, [])),
        local(l_size, send(l_profileActionConditionInterfaceVector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_profileActionConditionInterface, send(l_profileActionConditionInterfaceVector, jm_get, [l_index])),
            do(send(l_node, jm_appendChild, [send(l_profileActionConditionInterface, jm_toXmlNode, [l_document])]))]),
        local(l_profileActionProcessorInterfaceVector, send(this, jm_getProfileActionProcessorInterfaceVector, [])),
        local(l_size2, send(l_profileActionProcessorInterfaceVector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size2), [do(pre(l_index, i, 1))], [
            local(l_profileActionProcessorInterface, send(l_profileActionProcessorInterfaceVector, jm_get, [l_index])),
            do(send(l_node, jm_appendChild, [send(l_profileActionProcessorInterface, jm_toXmlNode, [l_document])]))]),
        ret(l_node)]).

    
jmethod('JcBasicProfileActionScriptCondition', i, jm_getProfileActionConditionInterfaceVector, [],
    [nop,
        ret(fld(this, f_profileActionConditionInterfaceVector))]).

    
jmethod('JcBasicProfileActionScriptCondition', i, jm_setProfileActionConditionInterfaceVector, [l_profileActionConditionInterfaceVector],
    [nop,
        set(fld(this, f_profileActionConditionInterfaceVector), l_profileActionConditionInterfaceVector)]).

    
jmethod('JcBasicProfileActionScriptCondition', i, jm_actionPerformed, [l_actionEvent],
    [nop,
        try([
            do(sup(this, 'JcProfileActionScriptItem', jm_actionPerformed, [l_actionEvent])),
            if(eq(send(send(l_actionEvent, jm_getActionCommand, []), jm_compareTo, [sf('JcProfileActionScriptItem', 'DELETE')]), 0), [
                if(inst(send(this, jm_getParent, []), 'JcProfileActionScriptNodeInterface'), [
                    local(l_profileActionScriptNodeInterface, send(this, jm_getParent, [])),
                    do(send(l_profileActionScriptNodeInterface, jm_removeCondition, [this])),
                    do(send(send(scall('JcJTreeInterfaceFactory', jm_getInstance, []), jm_getJTreeInterface, []), jm_updateJTree, []))], [])], [
                if(eq(send(send(l_actionEvent, jm_getActionCommand, []), jm_compareTo, [sf('JcProfileActionScriptItem', 'NEW_COLOR_AT')]), 0), [
                do(send(this, jm_addCondition, [new('JcColorAtActionScriptCondition', [])])),
                do(send(this, jm_updateTree, []))], [
                if(eq(send(send(l_actionEvent, jm_getActionCommand, []), jm_compareTo, [sf('JcProfileActionScriptItem', 'NEW_ALWAYS')]), 0), [
                do(send(this, jm_addCondition, [new('JcAlwaysActionScriptCondition', [])])),
                do(send(this, jm_updateTree, []))], [
                if(eq(send(send(l_actionEvent, jm_getActionCommand, []), jm_compareTo, [sf('JcProfileActionScriptItem', 'NEW_TIME_INTERVAL')]), 0), [
                do(send(this, jm_addCondition, [new('JcTimeIntervalActionScriptCondition', [])])),
                do(send(this, jm_updateTree, []))], [
                if(eq(send(send(l_actionEvent, jm_getActionCommand, []), jm_compareTo, [sf('JcProfileActionScriptItem', 'NEW_KEY_INPUT')]), 0), [
                do(send(this, jm_addProcessor, [new('JcKeyboardActionScriptInput', [])])),
                do(send(this, jm_updateTree, []))], [
                if(eq(send(send(l_actionEvent, jm_getActionCommand, []), jm_compareTo, [sf('JcProfileActionScriptItem', 'NEW_MOUSE_INPUT')]), 0), [
                do(send(this, jm_addProcessor, [new('JcMouseActionScriptInput', [])])),
                do(send(this, jm_updateTree, []))], [
                if(eq(send(send(l_actionEvent, jm_getActionCommand, []), jm_compareTo, [sf('JcProfileActionScriptItem', 'NEW_IMAGE_OUTPUT')]), 0), [
                do(send(this, jm_addProcessor, [new('JcImageActionScriptOutput', [])])),
                do(send(this, jm_updateTree, []))], [])])])])])])])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil_BasicProfileActionScriptCondition), jm_put, ["Error", this, "actionPerformed", l_e]))])], none)]).

    
jmethod('JcBasicProfileActionScriptCondition', i, jm_getProfileActionProcessorInterfaceVector, [],
    [nop,
        ret(fld(this, f_profileActionProcessorInterfaceVector))]).

    
jmethod('JcBasicProfileActionScriptCondition', i, jm_setProfileActionProcessorInterfaceVector, [l_profileActionProcessorInterfaceVector],
    [nop,
        set(fld(this, f_profileActionProcessorInterfaceVector), l_profileActionProcessorInterfaceVector)]).

    
jmethod('JcBasicProfileActionScriptCondition', i, jm_updateTree, [],
    [nop,
        do(send(send(scall('JcJTreeInterfaceFactory', jm_getInstance, []), jm_getJTreeInterface, []), jm_updateJTree, [])),
        local(l_treePath, new('JcTreePath', [this])),
        do(send(send(send(scall('JcJTreeInterfaceFactory', jm_getInstance, []), jm_getJTreeInterface, []), jm_getActionScriptJTree, []), jm_expandPath, [l_treePath]))]).

    
jmethod('JcBasicProfileActionScriptCondition', i, jm_shouldProcess, [l_frame],
    [nop,
        local(l_profileActionConditionInterfaceVector, send(this, jm_getProfileActionConditionInterfaceVector, [])),
        local(l_size, send(l_profileActionConditionInterfaceVector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_profileActionScriptConditionInterface, send(l_profileActionConditionInterfaceVector, jm_get, [l_index])),
            if(not(send(l_profileActionScriptConditionInterface, jm_shouldProcess, [l_frame])), [
                ret(false)], [])]),
        ret(true)]).

    
jmethod('JcBasicProfileActionScriptCondition', i, jm_process, [l_frame],
    [nop,
        if(any([and(ne(l_frame, null), not(inst(l_frame, 'JcLong')))]), [ret(sup(this, 'JcProfileActionScriptItem', jm_process, [l_frame]))], []),
        do(send(fld(this, f_logUtil_BasicProfileActionScriptCondition), jm_putF, [send(send(send(send(new('JcStringMaker', []), jm_append, ["Start - Processing "]), jm_appendint, [send(send(this, jm_getProfileActionProcessorInterfaceVector, []), jm_size, [])]), jm_append, [" inputs"]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_PROCESS)])),
        local(l_profileActionProcessorInterfaceVector, send(this, jm_getProfileActionProcessorInterfaceVector, [])),
        local(l_size, send(l_profileActionProcessorInterfaceVector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_profileActionScriptProcessorInterface, send(l_profileActionProcessorInterfaceVector, jm_get, [l_index])),
            do(send(l_profileActionScriptProcessorInterface, jm_process, [l_frame]))])]).

