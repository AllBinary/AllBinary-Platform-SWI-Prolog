% Generated Code Do Not Modify

jclass('JcGameFeatureItemStateListener', 'JObject', ['JcItemStateListener'], [f_logUtil = null, f_gameOptionsForm = null], ['toggleList' = null], 'org.allbinary.game.configuration.feature', class).

jmethod('JcGameFeatureItemStateListener', s, jclinit, [],
    [nop,
        set(sf('JcGameFeatureItemStateListener', 'toggleList'), new('JcBasicArrayListD', []))]).

    
jmethod('JcGameFeatureItemStateListener', s, jnew, [l_gameOptionsForm],
    [ret(alloc('JcGameFeatureItemStateListener', jinit_JcGameFeatureItemStateListener, [l_gameOptionsForm], false))]).

jmethod('JcGameFeatureItemStateListener', i, jinit_JcGameFeatureItemStateListener, [l_gameOptionsForm],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_gameOptionsForm), l_gameOptionsForm),
        local(l_gameFeatureFactory, scall('JcGameFeatureFactory', jm_getInstance, [])),
        do(scall('JcGameFeatureItemStateListener', jm_add, [fld(l_gameFeatureFactory, f_ARTIFICIAL_INTELLEGENCE_PROCESSOR)])),
        do(scall('JcGameFeatureItemStateListener', jm_add, [fld(l_gameFeatureFactory, f_COLLIDABLE_INTERFACE_LAYER_PROCESSOR)])),
        do(scall('JcGameFeatureItemStateListener', jm_add, [fld(l_gameFeatureFactory, f_DAMAGE_FLOATERS)])),
        do(scall('JcGameFeatureItemStateListener', jm_add, [fld(l_gameFeatureFactory, f_DROPPED_ITEMS)])),
        do(scall('JcGameFeatureItemStateListener', jm_add, [fld(l_gameFeatureFactory, f_GAME_INPUT_LAYER_PROCESSOR)])),
        do(scall('JcGameFeatureItemStateListener', jm_add, [fld(l_gameFeatureFactory, f_HEALTH_BARS)])),
        do(scall('JcGameFeatureItemStateListener', jm_add, [fld(l_gameFeatureFactory, f_SOUND)])),
        do(scall('JcGameFeatureItemStateListener', jm_add, [fld(l_gameFeatureFactory, f_TICKABLE_LAYER_PROCESSOR)]))]).

    
jmethod('JcGameFeatureItemStateListener', s, jm_add, [l_gameFeature],
    [nop,
        if(not(send(sf('JcGameFeatureItemStateListener', 'toggleList'), jm_contains, [l_gameFeature])), [
            do(send(sf('JcGameFeatureItemStateListener', 'toggleList'), jm_add, [l_gameFeature]))], [])]).

    
jmethod('JcGameFeatureItemStateListener', i, jm_itemStateChanged, [l_item],
    [nop,
        try([
            local(l_itemLabel, send(l_item, jm_getLabel, [])),
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(scall('JcCommonLabels', jm_getInstance, []), f_ITEM_LABEL)]), jm_append, [l_itemLabel]), jm_toString, []), this, "itemStateChanged"])),
            if(inst(l_item, 'JcGameConfigurationGauge'), [
                do(send(scall('JcGameConfigurationUtil', jm_getInstance, []), jm_change, [fld(this, f_gameOptionsForm), l_item]))], [
                if(inst(l_item, 'JcChoiceGroup'), [
                local(l_gameFeatureUtil, scall('JcGameFeatureUtil', jm_getInstance, [])),
                if(send(l_gameFeatureUtil, jm_isExclusive, [l_itemLabel]), [
                    do(send(l_gameFeatureUtil, jm_updateExclusiveForChoiceGroup, [l_item]))], [
                    do(send(l_gameFeatureUtil, jm_updateMultiple, [l_item]))])], [])])], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, "itemStateChanged", l_e]))])], none)]).

