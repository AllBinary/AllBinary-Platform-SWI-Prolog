% Generated Code Do Not Modify

jclass('JcVehicleProperties', 'JObject', [], [f_velocityProperties = null, f_vehicleFrictionProperties = null], [], 'org.allbinary.game.layer', class).

jmethod('JcVehicleProperties', s, jclinit, [],
    [nop]).

    
jmethod('JcVehicleProperties', s, jnew, [l_velocityProperties, l_vehicleFrictionProperties],
    [ret(alloc('JcVehicleProperties', jinit_JcVehicleProperties, [l_velocityProperties, l_vehicleFrictionProperties], false))]).

jmethod('JcVehicleProperties', i, jinit_JcVehicleProperties, [l_velocityProperties, l_vehicleFrictionProperties],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_velocityProperties), l_velocityProperties),
        set(fld(this, f_vehicleFrictionProperties), l_vehicleFrictionProperties)]).

    
jmethod('JcVehicleProperties', i, jm_getVehicleFrictionProperties, [],
    [nop,
        ret(fld(this, f_vehicleFrictionProperties))]).

    
jmethod('JcVehicleProperties', i, jm_setVehicleFrictionProperties, [l_vehicleFrictionProperties],
    [nop,
        set(fld(this, f_vehicleFrictionProperties), l_vehicleFrictionProperties)]).

    
jmethod('JcVehicleProperties', i, jm_getVelocityProperties, [],
    [nop,
        ret(fld(this, f_velocityProperties))]).

