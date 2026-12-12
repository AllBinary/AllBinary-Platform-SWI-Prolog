% Generated Code Do Not Modify

jclass('JcVehicleFrictionProperties', 'JcFrictionProperties', [], [f_TIRE_FRICTION_NOMINATOR = 0, f_BRAKE_FRICTION_NOMINATOR = 0, f_AIR_FRICTION_NOMINATOR = 0, f_CRASH_FRICTION_NOMINATOR = 0], [], 'org.allbinary.game.layer', class).

jmethod('JcVehicleFrictionProperties', s, jclinit, [],
    [nop,
        do(scall('JcFrictionProperties', jclinit, []))]).

    
jmethod('JcVehicleFrictionProperties', s, jnew, [l_tireFriction, l_brakeFriction, l_airFriction, l_crashFriction],
    [ret(alloc('JcVehicleFrictionProperties', jinit_JcVehicleFrictionProperties, [l_tireFriction, l_brakeFriction, l_airFriction, l_crashFriction], false))]).

jmethod('JcVehicleFrictionProperties', i, jinit_JcVehicleFrictionProperties, [l_tireFriction, l_brakeFriction, l_airFriction, l_crashFriction],
    [nop,
        do(nv(this, 'JcFrictionProperties', jinit_JcFrictionProperties, [])),
        set(fld(this, f_TIRE_FRICTION_NOMINATOR), bin(i, sub, scall('JcFrictionData', jm_getFrictionDenominator, []), l_tireFriction)),
        set(fld(this, f_BRAKE_FRICTION_NOMINATOR), bin(i, sub, scall('JcFrictionData', jm_getFrictionDenominator, []), l_brakeFriction)),
        set(fld(this, f_AIR_FRICTION_NOMINATOR), bin(i, sub, scall('JcFrictionData', jm_getFrictionDenominator, []), l_airFriction)),
        set(fld(this, f_CRASH_FRICTION_NOMINATOR), bin(i, sub, scall('JcFrictionData', jm_getFrictionDenominator, []), l_crashFriction))]).

    
jmethod('JcVehicleFrictionProperties', i, jm_getTireFrictionNominator, [],
    [nop,
        ret(fld(this, f_TIRE_FRICTION_NOMINATOR))]).

    
jmethod('JcVehicleFrictionProperties', i, jm_getBrakeFrictionNominator, [],
    [nop,
        ret(fld(this, f_BRAKE_FRICTION_NOMINATOR))]).

    
jmethod('JcVehicleFrictionProperties', i, jm_getAirFrictionNominator, [],
    [nop,
        ret(fld(this, f_AIR_FRICTION_NOMINATOR))]).

    
jmethod('JcVehicleFrictionProperties', i, jm_getCrashFrictionNominator, [],
    [nop,
        ret(fld(this, f_CRASH_FRICTION_NOMINATOR))]).

