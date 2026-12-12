% Generated Code Do Not Modify

jclass('JcGameFeatureItemCommandListener', 'JObject', ['JcItemCommandListener'], [f_logUtil = null, f_gameOptionsForm = null], [], 'org.allbinary.game.configuration.feature', class).

jmethod('JcGameFeatureItemCommandListener', s, jclinit, [],
    [nop]).

    
jmethod('JcGameFeatureItemCommandListener', s, jnew, [l_gameOptionsForm],
    [ret(alloc('JcGameFeatureItemCommandListener', jinit_JcGameFeatureItemCommandListener, [l_gameOptionsForm], false))]).

jmethod('JcGameFeatureItemCommandListener', i, jinit_JcGameFeatureItemCommandListener, [l_gameOptionsForm],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_gameOptionsForm), l_gameOptionsForm)]).

    
jmethod('JcGameFeatureItemCommandListener', i, jm_commandAction, [l_command, l_item],
    [nop,
        try([
            local(l_itemLabel, send(l_item, jm_getLabel, [])),
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(scall('JcCommonLabels', jm_getInstance, []), f_ITEM_LABEL)]), jm_append, [l_itemLabel]), jm_toString, []), this, fld(scall('JcMidletStrings', jm_getInstance, []), f_COMMAND_ACTION)])),
            if(inst(l_item, 'JcGameConfigurationGauge'), [
                do(send(scall('JcGameConfigurationUtil', jm_getInstance, []), jm_change, [fld(this, f_gameOptionsForm), l_item]))], [])], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(scall('JcMidletStrings', jm_getInstance, []), f_COMMAND_ACTION), l_e]))])], none)]).

