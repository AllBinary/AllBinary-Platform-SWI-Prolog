% Generated Code Do Not Modify

jclass('JcLoadGameForm', 'JcCommandForm', [], [f_meUtil = null, f_areChoices = false], [], 'org.allbinary.game.configuration', class).

jmethod('JcLoadGameForm', s, jclinit, [],
    [nop,
        do(scall('JcCommandForm', jclinit, []))]).

    
jmethod('JcLoadGameForm', s, jnew, [l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor],
    [ret(alloc('JcLoadGameForm', jinit_JcLoadGameForm, [l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor], false))]).

jmethod('JcLoadGameForm', i, jinit_JcLoadGameForm, [l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor],
    [nop,
        do(nv(this, 'JcCommandForm', jinit_JcCommandForm, [l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor])),
        set(fld(this, f_meUtil), scall('JcMIDPUtil', jm_getInstance, [])),
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
        do(send(this, jm_update, [])),
        do(send(this, jm_initCommands, [l_commandListener]))]).

    
jmethod('JcLoadGameForm', i, jm_initCommands, [l_cmdListener],
    [nop,
        local(l_gameCommandsFactory, scall('JcGameCommandsFactory', jm_getInstance, [])),
        do(send(this, jm_removeAllCommands, [])),
        do(send(this, jm_addCommand, [fld(l_gameCommandsFactory, f_LOAD_FILE)])),
        do(send(this, jm_addCommand, [fld(l_gameCommandsFactory, f_DELETE_FILE)])),
        do(send(this, jm_addCommand, [fld(l_gameCommandsFactory, f_CLOSE_AND_SHOW_GAME_CANVAS)])),
        do(send(this, jm_setCommandListener, [l_cmdListener]))]).

    
jmethod('JcLoadGameForm', i, jm_update, [],
    [nop,
        local(l_list, send(scall('JcGamePersistanceSingleton', jm_getInstance, []), jm_getIds, [])),
        do(send(this, jm_deleteAll, [])),
        if(cmp(gt, send(l_list, jm_size, []), 0), [
            do(send(this, jm_add, [l_list, "Select A Saved Game", sf('JcChoice', 'EXCLUSIVE')])),
            set(fld(this, f_areChoices), true)], [
            do(send(fld(this, f_meUtil), jm_appendItem, [this, new('JcStringItem', ["No Saved Games", fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcLcduiItem', 'PLAIN')])])),
            set(fld(this, f_areChoices), false)]),
        do(sup(this, 'JcCommandForm', jm_update, []))]).

    
jmethod('JcLoadGameForm', i, jm_add, [l_list, l_name, l_option],
    [nop,
        local(l_choiceGroup, send(this, jm_getChoiceGroup, [l_list, l_name, l_option])),
        if(cmp(gt, send(l_list, jm_size, []), 0), [
            do(send(l_choiceGroup, jm_setSelectedIndex, [0, true]))], []),
        do(send(fld(this, f_meUtil), jm_appendItem, [this, l_choiceGroup]))]).

    
jmethod('JcLoadGameForm', i, jm_getChoiceGroup, [l_list, l_name, l_option],
    [nop,
        local(l_METHOD_NAME, "getChoiceGroup"),
        local(l_ADDING_CHOICE, "Adding Choice: "),
        local(l_choiceGroup, new('JcChoiceGroup', [l_name, l_option, send(scall('JcStringUtil', jm_getInstance, []), jm_getArrayInstance, []), sf('JcNullImage', 'NULL_IMAGE_ARRAY')])),
        local(l_size, send(l_list, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_anyType, idx(fld(l_list, f_objectArray), l_index)),
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [l_ADDING_CHOICE]), jm_append, [send(l_anyType, jm_toString, [])]), jm_toString, []), this, l_METHOD_NAME])),
            do(send(l_choiceGroup, jm_append, [send(l_anyType, jm_toString, []), sf('JcNullImage', 'NULL_IMAGE')]))]),
        ret(l_choiceGroup)]).

    
jmethod('JcLoadGameForm', i, jm_getSelectedId, [],
    [nop,
        if(fld(this, f_areChoices), [
            local(l_choiceGroup, send(this, jm_get, [0])),
            ret(send(l_choiceGroup, jm_getSelectedIndex, []))], [
            ret(neg(i, 1))])]).

    
jmethod('JcLoadGameForm', i, jm_getSelectedText, [],
    [nop,
        if(fld(this, f_areChoices), [
            local(l_choiceGroup, send(this, jm_get, [0])),
            local(l_value, send(scall('JcInteger', jm_valueOf, [send(l_choiceGroup, jm_getString, [send(l_choiceGroup, jm_getSelectedIndex, [])])]), jm_intValue, [])),
            ret(l_value)], [
            ret(neg(i, 1))])]).

