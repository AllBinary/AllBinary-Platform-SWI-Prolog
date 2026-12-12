% Generated Code Do Not Modify

jclass('JcGameDifficultyOptions', 'JcCommandForm', [], [f_meUtil = null, f_list = null], [], 'org.allbinary.game.configuration', class).

jmethod('JcGameDifficultyOptions', s, jclinit, [],
    [nop,
        do(scall('JcCommandForm', jclinit, []))]).

    
jmethod('JcGameDifficultyOptions', s, jnew, [l_commandListener, l_title, l_list, l_backgrounBasicColor, l_foregroundBasicColor],
    [ret(alloc('JcGameDifficultyOptions', jinit_JcGameDifficultyOptions, [l_commandListener, l_title, l_list, l_backgrounBasicColor, l_foregroundBasicColor], false))]).

jmethod('JcGameDifficultyOptions', i, jinit_JcGameDifficultyOptions, [l_commandListener, l_title, l_list, l_backgrounBasicColor, l_foregroundBasicColor],
    [nop,
        do(nv(this, 'JcCommandForm', jinit_JcCommandForm, [l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor])),
        set(fld(this, f_meUtil), scall('JcMIDPUtil', jm_getInstance, [])),
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
        set(fld(this, f_list), l_list),
        do(send(this, jm_update, [])),
        do(send(this, jm_initCommands, [l_commandListener])),
        local(l_gameDifficultyFactory, scall('JcGameDifficultyFactory', jm_getInstance, [])),
        do(send(this, jm_setSelectedId, [send(l_gameDifficultyFactory, jm_getLevel, [])]))]).

    
jmethod('JcGameDifficultyOptions', i, jm_open, [],
    [nop,
        do(sup(this, 'JcCommandForm', jm_open, []))]).

    
jmethod('JcGameDifficultyOptions', i, jm_close, [],
    [nop,
        do(sup(this, 'JcCommandForm', jm_close, [])),
        do(send(this, jm_save, []))]).

    
jmethod('JcGameDifficultyOptions', i, jm_save, [],
    [nop,
        local(l_gameDifficultyFactory, scall('JcGameDifficultyFactory', jm_getInstance, [])),
        do(send(l_gameDifficultyFactory, jm_setLevel, [send(this, jm_getSelectedId, [])]))]).

    
jmethod('JcGameDifficultyOptions', i, jm_initCommands, [l_cmdListener],
    [nop,
        local(l_gameCommandsFactory, scall('JcGameCommandsFactory', jm_getInstance, [])),
        do(send(this, jm_removeAllCommands, [])),
        do(send(this, jm_addCommand, [fld(l_gameCommandsFactory, f_CLOSE_AND_SHOW_GAME_CANVAS)])),
        do(send(this, jm_setCommandListener, [l_cmdListener]))]).

    
jmethod('JcGameDifficultyOptions', i, jm_update, [],
    [nop,
        do(send(this, jm_deleteAll, [])),
        do(send(this, jm_add, [fld(this, f_list), "Difficulty", sf('JcChoice', 'EXCLUSIVE')])),
        do(sup(this, 'JcCommandForm', jm_update, []))]).

    
jmethod('JcGameDifficultyOptions', i, jm_add, [l_list, l_name, l_option],
    [nop,
        local(l_choiceGroup, send(this, jm_getChoiceGroup, [l_list, l_name, l_option])),
        if(cmp(gt, send(l_list, jm_size, []), 0), [
            do(send(l_choiceGroup, jm_setSelectedIndex, [0, true]))], []),
        do(send(fld(this, f_meUtil), jm_appendItem, [this, l_choiceGroup]))]).

    
jmethod('JcGameDifficultyOptions', i, jm_getChoiceGroup, [l_list, l_name, l_option],
    [nop,
        local(l_METHOD_NAME, "addChoiceGroup"),
        local(l_NAME, "Adding Choice: "),
        local(l_choiceGroup, new('JcChoiceGroup', [l_name, l_option, send(scall('JcStringUtil', jm_getInstance, []), jm_getArrayInstance, []), sf('JcNullImage', 'NULL_IMAGE_ARRAY')])),
        local(l_size, send(l_list, jm_size, [])),
        local(l_anyType, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_anyType, idx(fld(l_list, f_objectArray), l_index)),
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [l_NAME]), jm_append, [send(l_anyType, jm_toString, [])]), jm_toString, []), this, l_METHOD_NAME])),
            do(send(l_choiceGroup, jm_append, [send(l_anyType, jm_toString, []), sf('JcNullImage', 'NULL_IMAGE')]))]),
        ret(l_choiceGroup)]).

    
jmethod('JcGameDifficultyOptions', i, jm_setSelectedId, [l_id],
    [nop,
        local(l_choiceGroup, send(this, jm_get, [0])),
        do(send(l_choiceGroup, jm_setSelectedIndex, [l_id, true]))]).

    
jmethod('JcGameDifficultyOptions', i, jm_getSelectedId, [],
    [nop,
        local(l_choiceGroup, send(this, jm_get, [0])),
        ret(send(l_choiceGroup, jm_getSelectedIndex, []))]).

    
jmethod('JcGameDifficultyOptions', i, jm_getSelectedText, [],
    [nop,
        local(l_choiceGroup, send(this, jm_get, [0])),
        local(l_value, send(scall('JcInteger', jm_valueOf, [send(l_choiceGroup, jm_getString, [send(l_choiceGroup, jm_getSelectedIndex, [])])]), jm_intValue, [])),
        ret(l_value)]).

