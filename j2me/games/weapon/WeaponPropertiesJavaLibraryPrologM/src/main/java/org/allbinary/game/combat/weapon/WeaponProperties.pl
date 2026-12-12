% Generated Code Do Not Modify

jclass('JcWeaponProperties', 'JcSimpleWeaponProperties', [], [f_reloadTime = 0, f_targetingTime = 0, f_speed = null, f_MAX = 0, f_ZERO = 0], ['NULL_WEAPON_PROPERTIES' = null, 'messageSent' = false, 'DAMAGE' = null, 'RANGE' = null, 'RELOAD' = null], 'org.allbinary.game.combat.weapon', class).

jmethod('JcWeaponProperties', s, jclinit, [],
    [nop,
        do(scall('JcSimpleWeaponProperties', jclinit, [])),
        set(sf('JcWeaponProperties', 'NULL_WEAPON_PROPERTIES'), new('JcWeaponProperties', [0, 0, 0, 0, conv(s, 0)])),
        set(sf('JcWeaponProperties', 'messageSent'), false),
        set(sf('JcWeaponProperties', 'DAMAGE'), "Damage: "),
        set(sf('JcWeaponProperties', 'RANGE'), "Range: "),
        set(sf('JcWeaponProperties', 'RELOAD'), "Reload: ")]).

    
jmethod('JcWeaponProperties', s, jnew, [l_reloadTime, l_targetingTime, l_speed, l_damage, l_dissipation],
    [ret(alloc('JcWeaponProperties', jinit_JcWeaponProperties, [l_reloadTime, l_targetingTime, l_speed, l_damage, l_dissipation], false))]).

jmethod('JcWeaponProperties', i, jinit_JcWeaponProperties, [l_reloadTime, l_targetingTime, l_speed, l_damage, l_dissipation],
    [nop,
        do(nv(this, 'JcSimpleWeaponProperties', jinit_JcSimpleWeaponProperties, [])),
        set(fld(this, f_speed), sf('JcBasicDecimal', 'ZERO_BIGDECIMAL')),
        set(fld(this, f_MAX), 10240),
        set(fld(this, f_ZERO), 0),
        if(and(and(cmp(lt, l_speed, fld(this, f_MAX)), ne(l_speed, 0)), not(sf('JcWeaponProperties', 'messageSent'))), [
            local(l_MESSAGE, "Danger Danger Danger: Speed probably to slow if using 1 degree calculations as velocity for a single axis could be below 1024: "),
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(scall('JcPreLogUtil', jm_put, [send(send(send(new('JcStringMaker', []), jm_append, [l_MESSAGE]), jm_appendlong, [l_speed]), jm_toString, []), this, fld(l_commonStrings, f_CONSTRUCTOR)])),
            set(sf('JcWeaponProperties', 'messageSent'), true)], []),
        do(send(this, jm_setReloadTime, [l_reloadTime])),
        do(send(this, jm_setTargetingTime, [l_targetingTime])),
        do(send(this, jm_setDamage, [l_damage])),
        do(send(this, jm_setDissipation, [l_dissipation])),
        do(send(this, jm_setSpeed, [new('JcBasicDecimal', [l_speed])])),
        if(ne(l_dissipation, fld(this, f_ZERO)), [
            local(l_unscaledDamage, bin(l, mul, send(fld(this, f_speed), jm_getUnscaled, []), conv(l, l_damage))),
            local(l_scaledDissipation, bin(i, mul, conv(i, l_dissipation), send(fld(this, f_speed), jm_getScaledFactorValue, []))),
            local(l_value, bin(l, div, l_unscaledDamage, conv(l, l_scaledDissipation))),
            do(send(this, jm_setRange, [bin(i, div, conv(i, bin(l, mul, l_value, 9)), 10)]))], [])]).

    
jmethod('JcWeaponProperties', i, jm_setReloadTime, [l_reloadTime],
    [nop,
        set(fld(this, f_reloadTime), l_reloadTime)]).

    
jmethod('JcWeaponProperties', i, jm_getReloadTime, [],
    [nop,
        ret(fld(this, f_reloadTime))]).

    
jmethod('JcWeaponProperties', i, jm_setTargetingTime, [l_targetingTime],
    [nop,
        set(fld(this, f_targetingTime), l_targetingTime)]).

    
jmethod('JcWeaponProperties', i, jm_getTargetingTime, [],
    [nop,
        ret(fld(this, f_targetingTime))]).

    
jmethod('JcWeaponProperties', i, jm_getSpeed, [],
    [nop,
        ret(fld(this, f_speed))]).

    
jmethod('JcWeaponProperties', i, jm_setSpeed, [l_speed],
    [nop,
        set(fld(this, f_speed), l_speed)]).

    
jmethod('JcWeaponProperties', i, jm_getDamageI, [l_range],
    [nop,
        ret(bin(i, sub, send(this, jm_getDamage, []), bin(i, div, bin(i, mul, conv(i, send(this, jm_getDissipation, [])), l_range), send(fld(this, f_speed), jm_getScaled, []))))]).

    
jmethod('JcWeaponProperties', i, jm_toStringArray, [],
    [nop,
        local(l_index, 0),
        local(l_stringArray, newarr([3], null)),
        local(l_stringBuffer, new('JcStringMaker', [])),
        set(idx(l_stringArray, post(l_index, i, 1)), send(send(send(l_stringBuffer, jm_append, [sf('JcWeaponProperties', 'DAMAGE')]), jm_appendint, [send(this, jm_getDamage, [])]), jm_toString, [])),
        do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
        set(idx(l_stringArray, post(l_index, i, 1)), send(send(send(l_stringBuffer, jm_append, [sf('JcWeaponProperties', 'RANGE')]), jm_appendint, [send(this, jm_getRange, [])]), jm_toString, [])),
        do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
        set(idx(l_stringArray, post(l_index, i, 1)), send(send(send(l_stringBuffer, jm_append, [sf('JcWeaponProperties', 'RELOAD')]), jm_appendlong, [send(this, jm_getReloadTime, [])]), jm_toString, [])),
        ret(l_stringArray)]).

    
jmethod('JcWeaponProperties', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(send(l_stringBuffer, jm_append, [sf('JcWeaponProperties', 'DAMAGE')]), jm_appendint, [send(this, jm_getDamage, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)])),
        do(send(send(l_stringBuffer, jm_append, [sf('JcWeaponProperties', 'RANGE')]), jm_appendint, [send(this, jm_getRange, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)])),
        do(send(send(l_stringBuffer, jm_append, [sf('JcWeaponProperties', 'RELOAD')]), jm_appendlong, [send(this, jm_getReloadTime, [])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

