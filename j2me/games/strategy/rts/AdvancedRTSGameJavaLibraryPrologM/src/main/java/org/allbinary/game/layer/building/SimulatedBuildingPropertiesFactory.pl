% Generated Code Do Not Modify

jclass('JcSimulatedBuildingPropertiesFactory', 'JcBuildingPropertiesFactory', [], [], ['instanceC' = null], 'org.allbinary.game.layer.building', class).

jmethod('JcSimulatedBuildingPropertiesFactory', s, jclinit, [],
    [nop,
        do(scall('JcBuildingPropertiesFactory', jclinit, [])),
        set(sf('JcSimulatedBuildingPropertiesFactory', 'instanceC'), new('JcSimulatedBuildingPropertiesFactory', []))]).

jmethod('JcSimulatedBuildingPropertiesFactory', s, jnew, [],
    [ret(alloc('JcSimulatedBuildingPropertiesFactory', jinit_JcSimulatedBuildingPropertiesFactory, [], false))]).

jmethod('JcSimulatedBuildingPropertiesFactory', i, jinit_JcSimulatedBuildingPropertiesFactory, [],
    [do(nv(this, 'JcBuildingPropertiesFactory', jinit_JcBuildingPropertiesFactory, []))]).

    
jmethod('JcSimulatedBuildingPropertiesFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcSimulatedBuildingPropertiesFactory', 'instanceC'))]).

    
jmethod('JcSimulatedBuildingPropertiesFactory', i, jm_getEfficiencyPerLevel, [l_buildingLayer],
    [nop,
        if(any([and(ne(l_buildingLayer, null), not(inst(l_buildingLayer, 'JcBuildingLayer')))]), [ret(sup(this, 'JcBuildingPropertiesFactory', jm_getEfficiencyPerLevel, [l_buildingLayer]))], []),
        ret(0)]).

    
jmethod('JcSimulatedBuildingPropertiesFactory', i, jm_getDamageFloaters, [l_buildingLayer],
    [nop,
        if(any([and(ne(l_buildingLayer, null), not(inst(l_buildingLayer, 'JcBuildingLayer')))]), [ret(sup(this, 'JcBuildingPropertiesFactory', jm_getDamageFloaters, [l_buildingLayer]))], []),
        local(l_damageFloaters, scall('JcDamageFloaters', jm_getInstance, [])),
        set(fld(this, f_damageFloatersPaintableInterface), l_damageFloaters),
        ret(l_damageFloaters)]).

    
jmethod('JcSimulatedBuildingPropertiesFactory', i, jm_getHealthBar, [l_buildingLayer],
    [nop,
        if(any([and(ne(l_buildingLayer, null), not(inst(l_buildingLayer, 'JcBuildingLayer')))]), [ret(sup(this, 'JcBuildingPropertiesFactory', jm_getHealthBar, [l_buildingLayer]))], []),
        ret(scall('JcNullPaintable', jm_getInstance, []))]).

    
jmethod('JcSimulatedBuildingPropertiesFactory', i, jm_getHashtable, [],
    [nop,
        ret(fld(scall('JcStdUtil', jm_getInstance, []), f_NULL_TABLE))]).

    
jmethod('JcSimulatedBuildingPropertiesFactory', i, jm_getTrackingEvent, [l_buildingLayer],
    [nop,
        if(any([and(ne(l_buildingLayer, null), not(inst(l_buildingLayer, 'JcBuildingLayer')))]), [ret(sup(this, 'JcBuildingPropertiesFactory', jm_getTrackingEvent, [l_buildingLayer]))], []),
        ret(new('JcTrackingEvent', [scall('JcTrackingEventHandler', jm_getInstance, [])]))]).

