% Generated Code Do Not Modify

jclass('JcAnalogLocationInput', 'JObject', [], [f_playerId = 0, f_customGPoint = null, f_rz = 0, f_rightTrigger = 0, f_leftTrigger = 0], ['NULL_ANALOG_LOCATION_INPUT' = null], 'org.allbinary.game.input.analog', class).

jmethod('JcAnalogLocationInput', s, jclinit, [],
    [nop,
        set(sf('JcAnalogLocationInput', 'NULL_ANALOG_LOCATION_INPUT'), new('JcAnalogLocationInput', [neg(i, 1)]))]).

    
jmethod('JcAnalogLocationInput', s, jnew, [l_playerId],
    [ret(alloc('JcAnalogLocationInput', jinit_JcAnalogLocationInput, [l_playerId], false))]).

jmethod('JcAnalogLocationInput', i, jinit_JcAnalogLocationInput, [l_playerId],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_playerId), l_playerId),
        set(fld(this, f_customGPoint), new('JcCustomGPoint', [0, 0, 0]))]).

    
jmethod('JcAnalogLocationInput', i, jm_getPlayerId, [],
    [nop,
        ret(fld(this, f_playerId))]).

    
jmethod('JcAnalogLocationInput', i, jm_getCustomGPoint, [],
    [nop,
        ret(fld(this, f_customGPoint))]).

    
jmethod('JcAnalogLocationInput', i, jm_getRz, [],
    [nop,
        ret(fld(this, f_rz))]).

    
jmethod('JcAnalogLocationInput', i, jm_setRz, [l_rz],
    [nop,
        set(fld(this, f_rz), l_rz)]).

    
jmethod('JcAnalogLocationInput', i, jm_getRightTrigger, [],
    [nop,
        ret(fld(this, f_rightTrigger))]).

    
jmethod('JcAnalogLocationInput', i, jm_setRightTrigger, [l_rightTrigger],
    [nop,
        set(fld(this, f_rightTrigger), l_rightTrigger)]).

    
jmethod('JcAnalogLocationInput', i, jm_getLeftTrigger, [],
    [nop,
        ret(fld(this, f_leftTrigger))]).

    
jmethod('JcAnalogLocationInput', i, jm_setLeftTrigger, [l_leftTrigger],
    [nop,
        set(fld(this, f_leftTrigger), l_leftTrigger)]).

