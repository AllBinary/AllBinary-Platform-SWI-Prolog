% Generated Code Do Not Modify

jclass('JcGameFeatureFormUtil', 'JObject', [], [f_logUtil = null, f_meUtil = null], ['instance' = null], 'org.allbinary.game.configuration.feature', class).

jmethod('JcGameFeatureFormUtil', s, jclinit, [],
    [nop,
        set(sf('JcGameFeatureFormUtil', 'instance'), new('JcGameFeatureFormUtil', []))]).

jmethod('JcGameFeatureFormUtil', s, jnew, [],
    [ret(alloc('JcGameFeatureFormUtil', jinit_JcGameFeatureFormUtil, [], false))]).

jmethod('JcGameFeatureFormUtil', i, jinit_JcGameFeatureFormUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_meUtil), scall('JcMIDPUtil', jm_getInstance, []))]).

    
jmethod('JcGameFeatureFormUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGameFeatureFormUtil', 'instance'))]).

    
jmethod('JcGameFeatureFormUtil', i, jm_getChoiceGroup, [l_hashtable, l_name, l_option],
    [nop,
        local(l_stringMaker, new('JcStringMaker', [])),
        local(l_choiceGroup, new('JcChoiceGroup', [l_name, l_option, send(scall('JcStringUtil', jm_getInstance, []), jm_getArrayInstance, []), sf('JcNullImage', 'NULL_IMAGE_ARRAY')])),
        local(l_list, send(l_hashtable, jm_get, [l_name])),
        local(l_features, scall('JcFeatures', jm_getInstance, [])),
        local(l_ADD_CHOICE, ": Adding Choice: "),
        local(l_GET_CHOICE_GROUP, "getChoiceGroup"),
        local(l_size, send(l_list, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_gameFeature, idx(fld(l_list, f_objectArray), l_index)),
            do(send(l_stringMaker, jm_delete, [0, send(l_stringMaker, jm_length, [])])),
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(l_stringMaker, jm_append, [l_name]), jm_append, [l_ADD_CHOICE]), jm_append, [send(l_gameFeature, jm_toString, [])]), jm_toString, []), this, l_GET_CHOICE_GROUP])),
            do(send(l_choiceGroup, jm_append, [send(l_gameFeature, jm_toString, []), sf('JcNullImage', 'NULL_IMAGE')])),
            if(send(l_features, jm_isFeature, [l_gameFeature]), [
                do(send(l_choiceGroup, jm_setSelectedIndex, [l_index, true]))], [])]),
        ret(l_choiceGroup)]).

    
jmethod('JcGameFeatureFormUtil', i, jm_addChoiceGroup, [l_form, l_hashtable, l_option],
    [nop,
        local(l_stringMaker, new('JcStringMaker', [])),
        local(l_ADDING_CHOICE_GROUP, "Adding Choice Group: "),
        local(l_ADD_CHOICE_GROUP, "addChoiceGroup"),
        local(l_size, send(l_hashtable, jm_size, [])),
        local(l_objectArray, send(scall('JcHashtableUtil', jm_getInstance, []), jm_getKeysAsArray, [l_hashtable])),
        local(l_name, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_name, idx(l_objectArray, l_index)),
            do(send(l_stringMaker, jm_delete, [0, send(l_stringMaker, jm_length, [])])),
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(l_stringMaker, jm_append, [l_ADDING_CHOICE_GROUP]), jm_append, [l_name]), jm_toString, []), this, l_ADD_CHOICE_GROUP])),
            do(send(fld(this, f_meUtil), jm_appendItem, [l_form, send(this, jm_getChoiceGroup, [l_hashtable, l_name, l_option])]))])]).

    
jmethod('JcGameFeatureFormUtil', i, jm_setDefault, [l_form],
    [nop,
        local(l_size, send(l_form, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_item, send(l_form, jm_get, [l_index])),
            if(inst(l_item, 'JcGameConfigurationGauge'), [
                do(send(scall('JcGameConfigurationUtil', jm_getInstance, []), jm_setDefault, [l_item]))], [
                if(inst(l_item, 'JcChoiceGroup'), [
                do(send(scall('JcGameFeatureUtil', jm_getInstance, []), jm_setDefault, [l_item]))], [])])])]).

