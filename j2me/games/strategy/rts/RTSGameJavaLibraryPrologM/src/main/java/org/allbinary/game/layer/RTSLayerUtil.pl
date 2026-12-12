% Generated Code Do Not Modify

jclass('JcRTSLayerUtil', 'JObject', [], [f_logUtil = null, f_groupCommonFactory = null, f_MAX_RELOAD_TIME = 0], ['instance' = null], 'org.allbinary.game.layer', class).

jmethod('JcRTSLayerUtil', s, jclinit, [],
    [nop,
        set(sf('JcRTSLayerUtil', 'instance'), new('JcRTSLayerUtil', []))]).

jmethod('JcRTSLayerUtil', s, jnew, [],
    [ret(alloc('JcRTSLayerUtil', jinit_JcRTSLayerUtil, [], false))]).

jmethod('JcRTSLayerUtil', i, jinit_JcRTSLayerUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_groupCommonFactory), scall('JcGroupCommonFactory', jm_getInstance, [])),
        set(fld(this, f_MAX_RELOAD_TIME), bin(l, div, conv(l, sf('JcInteger', 'MAX_VALUE')), 100000))]).

    
jmethod('JcRTSLayerUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcRTSLayerUtil', 'instance'))]).

    
jmethod('JcRTSLayerUtil', i, jm_createWeaponProperties, [l_weaponProperties, l_currentLevel, l_lastLevel],
    [nop,
        local(l_reloadTime, send(l_weaponProperties, jm_getReloadTime, [])),
        if(cmp(gt, l_lastLevel, l_currentLevel), [
            set(l_reloadTime, bin(l, add, l_reloadTime, 50))], [
            if(cmp(lt, l_lastLevel, l_currentLevel), [
            set(l_reloadTime, bin(l, sub, l_reloadTime, 50))], [])]),
        local(l_newWeaponProperties, new('JcWeaponProperties', [l_reloadTime, send(l_weaponProperties, jm_getTargetingTime, []), send(send(l_weaponProperties, jm_getSpeed, []), jm_getUnscaled, []), bin(i, mul, bin(i, div, send(l_weaponProperties, jm_getDamage, []), l_lastLevel), l_currentLevel), send(l_weaponProperties, jm_getDissipation, [])])),
        ret(l_newWeaponProperties)]).

    
jmethod('JcRTSLayerUtil', i, jm_downgrade, [l_rtsLayer],
    [nop,
        do(send(l_rtsLayer, jm_setLevel, [bin(i, sub, send(l_rtsLayer, jm_getLevel, []), 1)])),
        local(l_partInterfaceArray, send(l_rtsLayer, jm_getPartInterfaceArray, [])),
        local(l_size, alen(l_partInterfaceArray)),
        local(l_partInterface, null),
        for([local(l_index, l_size)], cmp(ge, pre(l_index, i, -1), 0), [], [
            set(l_partInterface, idx(l_partInterfaceArray, l_index)),
            do(send(l_partInterface, jm_setWeaponProperties, [send(this, jm_createWeaponProperties, [send(l_partInterface, jm_getWeaponProperties, []), send(l_rtsLayer, jm_getLevel, []), bin(i, add, send(l_rtsLayer, jm_getLevel, []), 1)])]))]),
        do(send(l_rtsLayer, jm_select, []))]).

    
jmethod('JcRTSLayerUtil', i, jm_upgrade, [l_rtsLayer],
    [nop,
        do(send(l_rtsLayer, jm_setLevel, [bin(i, add, send(l_rtsLayer, jm_getLevel, []), 1)])),
        local(l_partInterfaceArray, send(l_rtsLayer, jm_getPartInterfaceArray, [])),
        local(l_size, alen(l_partInterfaceArray)),
        local(l_partInterface, null),
        for([local(l_index, l_size)], cmp(ge, pre(l_index, i, -1), 0), [], [
            set(l_partInterface, idx(l_partInterfaceArray, l_index)),
            do(send(l_partInterface, jm_setWeaponProperties, [send(this, jm_createWeaponProperties, [send(l_partInterface, jm_getWeaponProperties, []), send(l_rtsLayer, jm_getLevel, []), bin(i, sub, send(l_rtsLayer, jm_getLevel, []), 1)])]))]),
        do(send(l_rtsLayer, jm_select, []))]).

    
jmethod('JcRTSLayerUtil', i, jm_getCostExponential, [l_cost],
    [nop,
        ret(bin(l, div, bin(l, mul, bin(l, mul, l_cost, l_cost), l_cost), bin(l, mul, l_cost, 1000)))]).

    
jmethod('JcRTSLayerUtil', i, jm_getWeaponPropertiesCost, [l_weaponProperties],
    [nop,
        local(l_cost, bin(l, add, conv(l, bin(i, add, send(l_weaponProperties, jm_getDamage, []), send(l_weaponProperties, jm_getRange, []))), bin(l, shr, bin(l, div, fld(this, f_MAX_RELOAD_TIME), send(l_weaponProperties, jm_getReloadTime, [])), 1))),
        set(l_cost, send(this, jm_getCostExponential, [l_cost])),
        ret(conv(i, l_cost))]).

    
jmethod('JcRTSLayerUtil', i, jm_getCost, [l_rtsLayer],
    [nop,
        local(l_total, 0),
        local(l_partInterfaceArray, send(l_rtsLayer, jm_getPartInterfaceArray, [])),
        local(l_size, alen(l_partInterfaceArray)),
        local(l_partInterface, null),
        local(l_weaponProperties, null),
        for([local(l_index, bin(i, sub, l_size, 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            set(l_partInterface, idx(l_partInterfaceArray, l_index)),
            set(l_weaponProperties, send(l_partInterface, jm_getWeaponProperties, [])),
            set(l_total, bin(i, add, l_total, send(this, jm_getWeaponPropertiesCost, [l_weaponProperties])))]),
        ret(l_total)]).

    
jmethod('JcRTSLayerUtil', i, jm_getDowngradeCost, [l_rtsLayer],
    [nop,
        local(l_partInterfaceArray, send(l_rtsLayer, jm_getPartInterfaceArray, [])),
        local(l_size, alen(l_partInterfaceArray)),
        local(l_downgradeCost, 0),
        local(l_partInterface, null),
        local(l_weaponProperties, null),
        local(l_downgradeWeaponCost, 0),
        local(l_currentWeaponCost, 0),
        for([local(l_index, bin(i, sub, l_size, 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            set(l_partInterface, idx(l_partInterfaceArray, l_index)),
            set(l_weaponProperties, send(l_partInterface, jm_getWeaponProperties, [])),
            set(l_downgradeWeaponCost, send(this, jm_getWeaponPropertiesCost, [send(this, jm_createWeaponProperties, [l_weaponProperties, bin(i, sub, send(l_rtsLayer, jm_getLevel, []), 1), send(l_rtsLayer, jm_getLevel, [])])])),
            set(l_currentWeaponCost, send(this, jm_getWeaponPropertiesCost, [l_weaponProperties])),
            set(l_downgradeCost, bin(i, add, l_downgradeCost, bin(i, sub, l_currentWeaponCost, l_downgradeWeaponCost)))]),
        set(l_downgradeCost, bin(i, div, bin(i, mul, l_downgradeCost, 9), 10)),
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["Total Cost: "]), jm_appendint, [l_downgradeCost]), jm_toString, []), this, "getDowngradeCost"])),
        ret(l_downgradeCost)]).

    
jmethod('JcRTSLayerUtil', i, jm_getUpgradeCost, [l_rtsLayer],
    [nop,
        local(l_upgradeCost, 0),
        local(l_partInterfaceArray, send(l_rtsLayer, jm_getPartInterfaceArray, [])),
        local(l_size, alen(l_partInterfaceArray)),
        local(l_partInterface, null),
        local(l_weaponProperties, null),
        local(l_upgradedWeaponCost, 0),
        local(l_currentWeaponCost, 0),
        for([local(l_index, bin(i, sub, l_size, 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            set(l_partInterface, idx(l_partInterfaceArray, l_index)),
            set(l_weaponProperties, send(l_partInterface, jm_getWeaponProperties, [])),
            set(l_upgradedWeaponCost, send(this, jm_getWeaponPropertiesCost, [send(this, jm_createWeaponProperties, [l_weaponProperties, bin(i, add, send(l_rtsLayer, jm_getLevel, []), 1), send(l_rtsLayer, jm_getLevel, [])])])),
            set(l_currentWeaponCost, send(this, jm_getWeaponPropertiesCost, [l_weaponProperties])),
            set(l_upgradeCost, bin(i, add, l_upgradeCost, bin(i, sub, l_upgradedWeaponCost, l_currentWeaponCost)))]),
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["Total Cost: "]), jm_appendint, [l_upgradeCost]), jm_toString, []), this, "getUpgradeCost"])),
        ret(l_upgradeCost)]).

    
jmethod('JcRTSLayerUtil', i, jm_destroyAndClear, [l_list],
    [nop,
        local(l_rtsLayer, null),
        for([local(l_index, bin(i, sub, send(l_list, jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            set(l_rtsLayer, send(l_list, jm_get, [l_index])),
            do(send(l_rtsLayer, jm_setDestroyed, [true]))]),
        do(send(l_list, jm_clear, []))]).

    
jmethod('JcRTSLayerUtil', i, jm_createFakeRTSLayerHashtable, [l_baseRaceTrackGeographicMap],
    [nop,
        local(l_hashtable, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashtable, [])),
        local(l_layerManager, new('JcFakeLayerManager', [sf('JcGameInfo', 'NONE')])),
        do(send(l_layerManager, jm_setGeographicMapInterface, [arr([l_baseRaceTrackGeographicMap])])),
        do(send(l_hashtable, jm_put, [sf('JcAllBinaryGameLayerManager', 'ID'), l_layerManager])),
        do(send(l_hashtable, jm_put, [fld(scall('JcDirectionFactory', jm_getInstance, []), f_NAME), fld(scall('JcDirectionFactory', jm_getInstance, []), f_LEFT)])),
        do(send(l_hashtable, jm_put, [fld(fld(this, f_groupCommonFactory), f_ID), fld(scall('JcBasicGroupFactory', jm_getInstance, []), f_NONE_ARRAY)])),
        ret(l_hashtable)]).

