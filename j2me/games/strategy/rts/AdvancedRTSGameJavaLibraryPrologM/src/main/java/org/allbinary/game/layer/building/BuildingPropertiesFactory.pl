% Generated Code Do Not Modify

jclass('JcBuildingPropertiesFactory', 'JObject', [], [f_damageFloatersPaintableInterface = null], ['instance' = null], 'org.allbinary.game.layer.building', class).

jmethod('JcBuildingPropertiesFactory', s, jclinit, [],
    [nop,
        set(sf('JcBuildingPropertiesFactory', 'instance'), new('JcBuildingPropertiesFactory', []))]).

jmethod('JcBuildingPropertiesFactory', s, jnew, [],
    [ret(alloc('JcBuildingPropertiesFactory', jinit_JcBuildingPropertiesFactory, [], false))]).

jmethod('JcBuildingPropertiesFactory', i, jinit_JcBuildingPropertiesFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_damageFloatersPaintableInterface), scall('JcNullPaintable', jm_getInstance, []))]).

    
jmethod('JcBuildingPropertiesFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcBuildingPropertiesFactory', 'instance'))]).

    
jmethod('JcBuildingPropertiesFactory', i, jm_getEfficiencyPerLevel, [l_buildingLayer],
    [nop,
        ret(bin(i, add, bin(i, div, 10000, send(l_buildingLayer, jm_getMaxLevel, [])), bin(i, rem, 10000, send(l_buildingLayer, jm_getMaxLevel, []))))]).

    
jmethod('JcBuildingPropertiesFactory', i, jm_getDamageFloaters, [l_buildingLayer],
    [nop,
        local(l_damageFloaters, scall('JcDamageFloaters', jm_getInstance, [])),
        if(send(scall('JcFeatures', jm_getInstance, []), jm_isFeature, [fld(scall('JcGameFeatureFactory', jm_getInstance, []), f_DAMAGE_FLOATERS)]), [
            set(l_damageFloaters, new('JcPtsDamageFloaters', [l_buildingLayer])),
            set(fld(this, f_damageFloatersPaintableInterface), l_damageFloaters)], [
            set(l_damageFloaters, new('JcDamageFloaters', []))]),
        ret(l_damageFloaters)]).

    
jmethod('JcBuildingPropertiesFactory', i, jm_getHealthBar, [l_buildingLayer],
    [nop,
        local(l_healthBar, scall('JcNullPaintable', jm_getInstance, [])),
        if(send(scall('JcFeatures', jm_getInstance, []), jm_isFeature, [fld(scall('JcGameFeatureFactory', jm_getInstance, []), f_HEALTH_BARS)]), [
            set(l_healthBar, new('JcHealthBar', [l_buildingLayer, send(l_buildingLayer, jm_getHealthInterface, []), new('JcHealthBarTwodAnimation', [l_buildingLayer, fld(scall('JcBasicHudFactory', jm_getInstance, []), f_BOTTOMLEFT)]), neg(i, 1)]))], []),
        ret(l_healthBar)]).

    
jmethod('JcBuildingPropertiesFactory', i, jm_getHashtable, [],
    [nop,
        ret(send(scall('JcStdUtil', jm_getInstance, []), jm_createHashtable, []))]).

    
jmethod('JcBuildingPropertiesFactory', i, jm_getTrackingEvent, [l_buildingLayer],
    [nop,
        ret(new('JcTrackingEvent', [l_buildingLayer]))]).

