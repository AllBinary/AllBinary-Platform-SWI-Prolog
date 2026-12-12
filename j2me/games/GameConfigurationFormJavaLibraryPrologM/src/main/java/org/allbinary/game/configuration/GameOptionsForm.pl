% Generated Code Do Not Modify

jclass('JcGameOptionsForm', 'JcCommandForm', [], [f_meUtil = null], [], 'org.allbinary.game.configuration', class).

jmethod('JcGameOptionsForm', s, jclinit, [],
    [nop,
        do(scall('JcCommandForm', jclinit, []))]).

    
jmethod('JcGameOptionsForm', s, jnew, [l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor],
    [ret(alloc('JcGameOptionsForm', jinit_JcGameOptionsForm, [l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor], false))]).

jmethod('JcGameOptionsForm', i, jinit_JcGameOptionsForm, [l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor],
    [nop,
        do(nv(this, 'JcCommandForm', jinit_JcCommandForm, [l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor])),
        set(fld(this, f_meUtil), scall('JcMIDPUtil', jm_getInstance, [])),
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
        do(send(this, jm_addConfiguration, [])),
        local(l_gameFeatureFormUtil, scall('JcGameFeatureFormUtil', jm_getInstance, [])),
        do(send(l_gameFeatureFormUtil, jm_addChoiceGroup, [this, send(scall('JcGameFeatureChoiceGroups', jm_getExclusiveInstance, []), jm_get, []), sf('JcChoice', 'EXCLUSIVE')])),
        do(send(l_gameFeatureFormUtil, jm_addChoiceGroup, [this, send(scall('JcGameFeatureChoiceGroups', jm_getMultipleInstance, []), jm_get, []), sf('JcChoice', 'MULTIPLE')])),
        do(send(this, jm_initCommands, [l_commandListener])),
        do(send(this, jm_setItemStateListener, [new('JcGameFeatureItemStateListener', [this])])),
        do(send(this, jm_addTextFieldsIfSimulated, []))]).

    
jmethod('JcGameOptionsForm', i, jm_closeClientInformation, [l_abeClientInformation],
    [nop,
        do(sup(this, 'JcCommandForm', jm_close, [])),
        do(send(this, jm_save, [l_abeClientInformation]))]).

    
jmethod('JcGameOptionsForm', i, jm_addTextFieldsIfSimulated, [],
    [nop,
        local(l_key, fld(scall('JcOrientationData', jm_getInstance, []), f_ORIENTATION_SENSOR_INPUT)),
        local(l_hashtable, send(scall('JcGameFeatureChoiceGroups', jm_getExclusiveInstance, []), jm_get, [])),
        if(ne(l_hashtable, null), [
            local(l_listCanBeNull, send(l_hashtable, jm_get, [l_key])),
            if(ne(l_listCanBeNull, null), [
                local(l_list, l_listCanBeNull),
                if(send(l_list, jm_contains, [fld(scall('JcSensorFeatureFactory', jm_getInstance, []), f_SIMULATED_ORIENTATION_SENSORS)]), [
                    do(send(this, jm_addTextFields, []))], [])], [])], [])]).

    
jmethod('JcGameOptionsForm', i, jm_addTextFields, [],
    [nop,
        local(l_hashtable, scall('JcGameConfigurationTextInput', jm_getHashtable, [])),
        local(l_size, send(l_hashtable, jm_size, [])),
        local(l_objectArray, send(scall('JcHashtableUtil', jm_getInstance, []), jm_getKeysAsArray, [l_hashtable])),
        local(l_gameConfigurationTextInput, null),
        local(l_textField, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_gameConfigurationTextInput, send(l_hashtable, jm_get, [idx(l_objectArray, l_index)])),
            set(l_textField, new('JcTextField', [send(l_gameConfigurationTextInput, jm_getLabel, []), send(l_gameConfigurationTextInput, jm_getText, []), 30, sf('JcTextField', 'ANY')])),
            do(send(fld(this, f_meUtil), jm_appendItem, [this, l_textField]))])]).

    
jmethod('JcGameOptionsForm', i, jm_addConfiguration, [],
    [nop,
        local(l_METHOD_NAME, "addConfiguration"),
        local(l_NAME, "Name: "),
        local(l_list, send(scall('JcGameConfigurationSingleton', jm_getInstance, []), jm_getOptionsBasicArrayList, [])),
        local(l_GAUGE_CHANGE, fld(scall('JcMyCommandsFactory', jm_getInstance, []), f_GAUGE_CHANGE)),
        local(l_stringMaker, new('JcStringMaker', [])),
        local(l_size, send(l_list, jm_size, [])),
        local(l_gameConfiguration, null),
        local(l_gauge, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_gameConfiguration, idx(fld(l_list, f_objectArray), l_index)),
            do(send(l_stringMaker, jm_delete, [0, send(l_stringMaker, jm_length, [])])),
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(l_stringMaker, jm_append, [l_NAME]), jm_append, [send(l_gameConfiguration, jm_toString, [])]), jm_toString, []), this, l_METHOD_NAME])),
            set(l_gauge, new('JcGameConfigurationGauge', [l_gameConfiguration])),
            do(send(l_gauge, jm_setDefaultCommand, [l_GAUGE_CHANGE])),
            do(send(l_gauge, jm_setItemCommandListener, [new('JcGameFeatureItemCommandListener', [this])])),
            do(send(fld(this, f_meUtil), jm_appendItem, [this, l_gauge]))])]).

    
jmethod('JcGameOptionsForm', i, jm_initCommands, [l_cmdListener],
    [nop,
        local(l_gameCommandsFactory, scall('JcGameCommandsFactory', jm_getInstance, [])),
        do(send(this, jm_removeAllCommands, [])),
        do(send(this, jm_addCommand, [fld(l_gameCommandsFactory, f_CLOSE_OPTIONS)])),
        do(send(this, jm_addCommand, [fld(l_gameCommandsFactory, f_DEFAULT_OPTIONS)])),
        do(send(this, jm_setCommandListener, [l_cmdListener]))]).

    
jmethod('JcGameOptionsForm', i, jm_save, [l_abeClientInformation],
    [nop,
        local(l_size, send(this, jm_size, [])),
        local(l_item, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_item, send(this, jm_get, [l_index])),
            if(inst(l_item, 'JcGameConfigurationGauge'), [
                do(send(scall('JcGameConfigurationUtil', jm_getInstance, []), jm_update, [l_item]))], [
                if(inst(l_item, 'JcTextField'), [
                do(scall('JcGameConfigurationTextInput', jm_update, [l_item]))], [])])]),
        do(send(scall('JcGameConfigurationUtil', jm_getInstance, []), jm_updateCompetitionValue, [])),
        local(l_hashtable, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashtable, [])),
        local(l_SCALE, fld(scall('JcGameConfigurationCentral', jm_getInstance, []), f_SCALE)),
        do(send(l_hashtable, jm_put, [send(l_SCALE, jm_getName, []), str(send(send(l_SCALE, jm_getValue, []), jm_intValue, []))])),
        local(l_keyValuePersistance, scall('JcGameConfigurationPersistanceSingleton', jm_getInstance, [])),
        do(send(l_keyValuePersistance, jm_clear, [])),
        do(send(l_keyValuePersistance, jm_loadAll, [l_abeClientInformation])),
        local(l_list, send(l_keyValuePersistance, jm_getIds, [])),
        do(send(l_keyValuePersistance, jm_save, [l_abeClientInformation, l_hashtable])),
        local(l_size2, send(l_list, jm_size, [])),
        local(l_integer, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size2), [do(pre(l_index, i, 1))], [
            set(l_integer, idx(fld(l_list, f_objectArray), l_index)),
            do(send(l_keyValuePersistance, jm_delete, [l_abeClientInformation, send(l_integer, jm_intValue, [])]))])]).

