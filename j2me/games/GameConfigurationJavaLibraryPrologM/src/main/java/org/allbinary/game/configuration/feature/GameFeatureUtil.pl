% Generated Code Do Not Modify

jclass('JcGameFeatureUtil', 'JObject', [], [f_logUtil = null, f_tsUtil = null, f_enumerationUtil = null, f_ON_GAME_FEATURE_CHANGE = null, f_GAME_FEATURE_CHANGED = null], ['instance' = null], 'org.allbinary.game.configuration.feature', class).

jmethod('JcGameFeatureUtil', s, jclinit, [],
    [nop,
        set(sf('JcGameFeatureUtil', 'instance'), new('JcGameFeatureUtil', []))]).

jmethod('JcGameFeatureUtil', s, jnew, [],
    [ret(alloc('JcGameFeatureUtil', jinit_JcGameFeatureUtil, [], false))]).

jmethod('JcGameFeatureUtil', i, jinit_JcGameFeatureUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_tsUtil), scall('JcTsUtil', jm_getInstance, [])),
        set(fld(this, f_enumerationUtil), scall('JcEnumerationUtil', jm_getInstance, [])),
        set(fld(this, f_ON_GAME_FEATURE_CHANGE), "onGameFeatureChange"),
        set(fld(this, f_GAME_FEATURE_CHANGED), "Game Feature Changed: ")]).

    
jmethod('JcGameFeatureUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGameFeatureUtil', 'instance'))]).

    
jmethod('JcGameFeatureUtil', i, jm_setDefault, [l_choiceGroup],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_METHOD_NAME, "setDefault"),
        local(l_SELECTED_ARRAY_RETURN, "selectedArray_return["),
        local(l_SELECTED_SEP, "] = "),
        local(l_selectedArray_return, newarr([send(l_choiceGroup, jm_size, [])], false)),
        local(l_total, send(l_choiceGroup, jm_getSelectedFlags, [l_selectedArray_return])),
        do(send(l_stringBuffer, jm_append, ["Multiple Total Choices: "])),
        do(send(l_stringBuffer, jm_appendint, [l_total])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, l_METHOD_NAME])),
        local(l_features, scall('JcFeatures', jm_getInstance, [])),
        for([local(l_index, 0)], cmp(lt, l_index, alen(l_selectedArray_return)), [do(pre(l_index, i, 1))], [
            local(l_isSelected, idx(l_selectedArray_return, l_index)),
            do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
            do(send(l_stringBuffer, jm_append, [l_SELECTED_ARRAY_RETURN])),
            do(send(l_stringBuffer, jm_appendint, [l_index])),
            do(send(l_stringBuffer, jm_append, [l_SELECTED_SEP])),
            do(send(l_stringBuffer, jm_appendboolean, [l_isSelected])),
            do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, l_METHOD_NAME])),
            local(l_selectedChoiceLabel, send(l_choiceGroup, jm_getString, [l_index])),
            local(l_gameFeature, scall('JcFeature', jm_getInstance, [l_selectedChoiceLabel])),
            if(send(l_features, jm_isDefault, [l_gameFeature]), [
                do(send(l_features, jm_add, [l_gameFeature])),
                do(send(l_choiceGroup, jm_setSelectedIndex, [l_index, true]))], [
                do(send(l_features, jm_remove, [l_gameFeature])),
                do(send(l_choiceGroup, jm_setSelectedIndex, [l_index, false]))])])]).

    
jmethod('JcGameFeatureUtil', i, jm_updateMultiple, [l_choiceGroup],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_METHOD_NAME, "updateMultiple"),
        local(l_SELECTED_ARRAY_RETURN, "selectedArray_return["),
        local(l_SELECTED_SEP, "] = "),
        local(l_selectedArray_return, newarr([send(l_choiceGroup, jm_size, [])], false)),
        local(l_total, send(l_choiceGroup, jm_getSelectedFlags, [l_selectedArray_return])),
        do(send(l_stringBuffer, jm_append, ["Multiple Total Choices: "])),
        do(send(l_stringBuffer, jm_appendint, [l_total])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, l_METHOD_NAME])),
        local(l_features, scall('JcFeatures', jm_getInstance, [])),
        for([local(l_index, 0)], cmp(lt, l_index, alen(l_selectedArray_return)), [do(pre(l_index, i, 1))], [
            local(l_isSelected, idx(l_selectedArray_return, l_index)),
            do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
            do(send(l_stringBuffer, jm_append, [l_SELECTED_ARRAY_RETURN])),
            do(send(l_stringBuffer, jm_appendint, [l_index])),
            do(send(l_stringBuffer, jm_append, [l_SELECTED_SEP])),
            do(send(l_stringBuffer, jm_appendboolean, [l_isSelected])),
            do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, l_METHOD_NAME])),
            local(l_selectedChoiceLabel, send(l_choiceGroup, jm_getString, [l_index])),
            local(l_gameFeature, scall('JcFeature', jm_getInstance, [l_selectedChoiceLabel])),
            if(and(not(l_isSelected), send(l_features, jm_isFeature, [l_gameFeature])), [
                do(send(l_features, jm_remove, [l_gameFeature]))], [
                if(and(l_isSelected, not(send(l_features, jm_isFeature, [l_gameFeature]))), [
                do(send(l_features, jm_add, [l_gameFeature]))], [])])])]).

    
jmethod('JcGameFeatureUtil', i, jm_updateExclusiveForChoiceGroup, [l_choiceGroup],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_METHOD_NAME, "updateExclusive"),
        local(l_SELECTED_ARRAY_RETURN, "selectedArray_return["),
        local(l_SELECTED_SEP, "] = "),
        local(l_selectedArray_return, newarr([send(l_choiceGroup, jm_size, [])], false)),
        local(l_total, send(l_choiceGroup, jm_getSelectedFlags, [l_selectedArray_return])),
        do(send(l_stringBuffer, jm_append, ["Exclusive Total Choices: 1=="])),
        do(send(l_stringBuffer, jm_appendint, [l_total])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, l_METHOD_NAME])),
        for([local(l_index, 0)], cmp(lt, l_index, alen(l_selectedArray_return)), [do(pre(l_index, i, 1))], [
            local(l_isSelected, idx(l_selectedArray_return, l_index)),
            do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
            do(send(l_stringBuffer, jm_append, [l_SELECTED_ARRAY_RETURN])),
            do(send(l_stringBuffer, jm_appendint, [l_index])),
            do(send(l_stringBuffer, jm_append, [l_SELECTED_SEP])),
            do(send(l_stringBuffer, jm_appendboolean, [l_isSelected])),
            do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, l_METHOD_NAME])),
            if(l_isSelected, [
                local(l_selectedChoiceLabel, send(l_choiceGroup, jm_getString, [l_index])),
                do(send(this, jm_updateExclusive, [l_selectedChoiceLabel]))], [])])]).

    
jmethod('JcGameFeatureUtil', i, jm_isExclusive, [l_itemLabel],
    [nop,
        local(l_enumeration, send(send(scall('JcGameFeatureChoiceGroups', jm_getExclusiveInstance, []), jm_get, []), jm_keys, [])),
        local(l_name, null),
        while(send(fld(this, f_enumerationUtil), jm_hasMoreElements, [l_enumeration]), [
            set(l_name, send(fld(this, f_enumerationUtil), jm_nextElement, [l_enumeration])),
            if(eq(send(fld(this, f_tsUtil), jm_compareTo, [l_itemLabel, l_name]), 0), [
                ret(true)], [])]),
        ret(false)]).

    
jmethod('JcGameFeatureUtil', i, jm_updateExclusive, [l_selectedChoiceLabel],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(scall('JcCommonLabels', jm_getInstance, []), f_ITEM_LABEL)]), jm_append, [l_selectedChoiceLabel]), jm_toString, []), this, "updateExclusive"])),
        local(l_gameFeature, scall('JcFeature', jm_getInstance, [l_selectedChoiceLabel])),
        local(l_hashtable, send(scall('JcGameFeatureChoiceGroups', jm_getExclusiveInstance, []), jm_get, [])),
        local(l_objectArray, send(scall('JcHashtableUtil', jm_getInstance, []), jm_getKeysAsArray, [l_hashtable])),
        local(l_basicArrayList, null),
        local(l_anyType, null),
        local(l_size, alen(l_objectArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_anyType, idx(l_objectArray, l_index)),
            set(l_basicArrayList, send(l_hashtable, jm_get, [l_anyType])),
            do(send(this, jm_updateExclusiveList, [l_gameFeature, l_basicArrayList]))])]).

    
jmethod('JcGameFeatureUtil', i, jm_updateExclusiveList, [l_gameFeature, l_list],
    [nop,
        if(send(l_list, jm_contains, [l_gameFeature]), [
            local(l_features, scall('JcFeatures', jm_getInstance, [])),
            local(l_addIndex, send(l_list, jm_indexOf, [l_gameFeature])),
            local(l_size, send(l_list, jm_size, [])),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                if(ne(l_addIndex, l_index), [
                    do(send(l_features, jm_remove, [idx(fld(l_list, f_objectArray), l_index)]))], [
                    do(send(l_features, jm_add, [idx(fld(l_list, f_objectArray), l_index)]))])])], [])]).

