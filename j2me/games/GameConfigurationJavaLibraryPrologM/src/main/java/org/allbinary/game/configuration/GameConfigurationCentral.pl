% Generated Code Do Not Modify

jclass('JcGameConfigurationCentral', 'JObject', [], [f_logUtil = null, f_SCALE = null, f_ORIENTATION = null, f_SENSOR_UPDATE_RATE = null, f_VIBRATION = null, f_CHALLENGE_LEVEL = null, f_COLLIDE_DAMAGE = null, f_DURABILITY_CHALLENGE_LEVEL = null, f_SPEED_CHALLENGE_LEVEL = null, f_ATTACK_CHALLENGE_LEVEL = null, f_CONTROL_LEVEL = null, f_PLAYER_INPUT_WAIT = null, f_SPEED = null, f_SOUND_VOLUME = null, f_MAX_GAME_OBJECTS = null, f_MAX_LAYERS = null, f_gameControlFidelity = 0], ['SINGLETON' = null], 'org.allbinary.game.configuration', class).

jmethod('JcGameConfigurationCentral', s, jclinit, [],
    [nop,
        set(sf('JcGameConfigurationCentral', 'SINGLETON'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcGameConfigurationCentral', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcGameConfigurationCentral', 'SINGLETON'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcGameConfigurationCentral', 'SINGLETON'), new('JcGameConfigurationCentral', []))], []),
        ret(sf('JcGameConfigurationCentral', 'SINGLETON'))]).

    
jmethod('JcGameConfigurationCentral', s, jnew, [],
    [ret(alloc('JcGameConfigurationCentral', jinit_JcGameConfigurationCentral, [], false))]).

jmethod('JcGameConfigurationCentral', i, jinit_JcGameConfigurationCentral, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_gameControlFidelity), 36),
        local(l_smallIntegerSingletonFactory, scall('JcSmallIntegerSingletonFactory', jm_getInstance, [])),
        set(fld(this, f_SCALE), new('JcGameConfiguration', ["Scale", send(l_smallIntegerSingletonFactory, jm_getAt, [2]), send(l_smallIntegerSingletonFactory, jm_getAt, [2]), send(l_smallIntegerSingletonFactory, jm_getAt, [3])])),
        set(fld(this, f_ORIENTATION), new('JcGameConfiguration', ["Orientation", send(l_smallIntegerSingletonFactory, jm_getAt, [0]), send(l_smallIntegerSingletonFactory, jm_getAt, [0]), send(l_smallIntegerSingletonFactory, jm_getAt, [8])])),
        set(fld(this, f_SENSOR_UPDATE_RATE), new('JcGameConfiguration', ["Sensor Update Rate", send(l_smallIntegerSingletonFactory, jm_getAt, [0]), send(l_smallIntegerSingletonFactory, jm_getAt, [0]), send(l_smallIntegerSingletonFactory, jm_getAt, [3])])),
        set(fld(this, f_VIBRATION), new('JcGameConfiguration', ["Vibration", send(l_smallIntegerSingletonFactory, jm_getAt, [0]), send(l_smallIntegerSingletonFactory, jm_getAt, [0]), send(l_smallIntegerSingletonFactory, jm_getAt, [3])])),
        set(fld(this, f_CHALLENGE_LEVEL), new('JcGameConfiguration', ["Global Challenge Level", send(l_smallIntegerSingletonFactory, jm_getAt, [3]), send(l_smallIntegerSingletonFactory, jm_getAt, [1]), send(l_smallIntegerSingletonFactory, jm_getAt, [10])])),
        set(fld(this, f_COLLIDE_DAMAGE), new('JcGameConfiguration', ["Collide Damage Challenge Level", send(l_smallIntegerSingletonFactory, jm_getAt, [3]), send(l_smallIntegerSingletonFactory, jm_getAt, [1]), send(l_smallIntegerSingletonFactory, jm_getAt, [10])])),
        set(fld(this, f_DURABILITY_CHALLENGE_LEVEL), new('JcGameConfiguration', ["Enemy Durability Challenge Level", send(l_smallIntegerSingletonFactory, jm_getAt, [3]), send(l_smallIntegerSingletonFactory, jm_getAt, [1]), send(l_smallIntegerSingletonFactory, jm_getAt, [10])])),
        set(fld(this, f_SPEED_CHALLENGE_LEVEL), new('JcGameConfiguration', ["Enemy Speed Challenge Level", send(l_smallIntegerSingletonFactory, jm_getAt, [3]), send(l_smallIntegerSingletonFactory, jm_getAt, [1]), send(l_smallIntegerSingletonFactory, jm_getAt, [10])])),
        set(fld(this, f_ATTACK_CHALLENGE_LEVEL), new('JcGameConfiguration', ["Enemy Attack Challenge Level", send(l_smallIntegerSingletonFactory, jm_getAt, [3]), send(l_smallIntegerSingletonFactory, jm_getAt, [1]), send(l_smallIntegerSingletonFactory, jm_getAt, [10])])),
        set(fld(this, f_CONTROL_LEVEL), new('JcGameConfiguration', ["Control Fidelity", send(l_smallIntegerSingletonFactory, jm_getAt, [5]), send(l_smallIntegerSingletonFactory, jm_getAt, [1]), send(l_smallIntegerSingletonFactory, jm_getAt, [10])])),
        set(fld(this, f_PLAYER_INPUT_WAIT), new('JcGameConfiguration', ["Input Wait", send(l_smallIntegerSingletonFactory, jm_getAt, [5]), send(l_smallIntegerSingletonFactory, jm_getAt, [1]), send(l_smallIntegerSingletonFactory, jm_getAt, [10])])),
        set(fld(this, f_SPEED), new('JcGameConfiguration', ["Game Speed (Device Specific)", send(l_smallIntegerSingletonFactory, jm_getAt, [5]), send(l_smallIntegerSingletonFactory, jm_getAt, [1]), send(l_smallIntegerSingletonFactory, jm_getAt, [10])])),
        set(fld(this, f_SOUND_VOLUME), new('JcGameConfiguration', ["Sound Volume", send(l_smallIntegerSingletonFactory, jm_getAt, [6]), send(l_smallIntegerSingletonFactory, jm_getAt, [0]), send(l_smallIntegerSingletonFactory, jm_getAt, [10])])),
        set(fld(this, f_MAX_GAME_OBJECTS), new('JcGameConfiguration', ["Max Game Objects", send(l_smallIntegerSingletonFactory, jm_getAt, [20]), send(l_smallIntegerSingletonFactory, jm_getAt, [1]), send(l_smallIntegerSingletonFactory, jm_getAt, [50])])),
        set(fld(this, f_MAX_LAYERS), new('JcGameConfiguration', ["Max Layers", send(l_smallIntegerSingletonFactory, jm_getAt, [20]), send(l_smallIntegerSingletonFactory, jm_getAt, [1]), send(l_smallIntegerSingletonFactory, jm_getAt, [50])]))]).

    
jmethod('JcGameConfigurationCentral', i, jm_load, [l_abeClientInformation],
    [nop,
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        try([
            local(l_smallIntegerSingletonFactory, scall('JcSmallIntegerSingletonFactory', jm_getInstance, [])),
            local(l_keyValuePersistance, scall('JcGameConfigurationPersistanceSingleton', jm_getInstance, [])),
            do(send(l_keyValuePersistance, jm_clear, [])),
            do(send(l_keyValuePersistance, jm_loadAll, [l_abeClientInformation])),
            local(l_list, send(l_keyValuePersistance, jm_getIds, [])),
            if(cmp(gt, send(l_list, jm_size, []), 0), [
                local(l_hashtable, send(l_keyValuePersistance, jm_get, [0])),
                local(l_anyType, send(fld(this, f_SCALE), jm_getName, [])),
                local(l_value, send(l_hashtable, jm_get, [l_anyType])),
                do(send(fld(this, f_SCALE), jm_setValue, [send(l_smallIntegerSingletonFactory, jm_getAt, [send(scall('JcInteger', jm_valueOf, [l_value]), jm_intValue, [])])]))], [
                do(send(fld(this, f_logUtil), jm_putF, ["No Game Configuration To Load", this, fld(l_commonStrings, f_LOAD)]))])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_LOAD), l_e]))])], none)]).

    
jmethod('JcGameConfigurationCentral', i, jm_setGameControlFidelity, [l_gameControlFidelity],
    [nop,
        set(fld(this, f_gameControlFidelity), l_gameControlFidelity)]).

    
jmethod('JcGameConfigurationCentral', i, jm_getGameControlFidelity, [],
    [nop,
        ret(fld(this, f_gameControlFidelity))]).

    
jmethod('JcGameConfigurationCentral', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_commonStrings, scall('JcCommonSeps', jm_getInstance, [])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonStrings, f_COMMA_SEP)])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_SCALE), jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonStrings, f_EQUALS)])),
        do(send(l_stringBuffer, jm_appendint, [send(send(fld(this, f_SCALE), jm_getValue, []), jm_intValue, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonStrings, f_COMMA_SEP)])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_ORIENTATION), jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonStrings, f_EQUALS)])),
        do(send(l_stringBuffer, jm_appendint, [send(send(fld(this, f_ORIENTATION), jm_getValue, []), jm_intValue, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonStrings, f_COMMA_SEP)])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_SENSOR_UPDATE_RATE), jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonStrings, f_EQUALS)])),
        do(send(l_stringBuffer, jm_appendint, [send(send(fld(this, f_SENSOR_UPDATE_RATE), jm_getValue, []), jm_intValue, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonStrings, f_COMMA_SEP)])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_VIBRATION), jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonStrings, f_EQUALS)])),
        do(send(l_stringBuffer, jm_appendint, [send(send(fld(this, f_VIBRATION), jm_getValue, []), jm_intValue, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonStrings, f_COMMA_SEP)])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_CHALLENGE_LEVEL), jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonStrings, f_EQUALS)])),
        do(send(l_stringBuffer, jm_appendint, [send(send(fld(this, f_CHALLENGE_LEVEL), jm_getValue, []), jm_intValue, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonStrings, f_COMMA_SEP)])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_COLLIDE_DAMAGE), jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonStrings, f_EQUALS)])),
        do(send(l_stringBuffer, jm_appendint, [send(send(fld(this, f_COLLIDE_DAMAGE), jm_getValue, []), jm_intValue, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonStrings, f_COMMA_SEP)])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_DURABILITY_CHALLENGE_LEVEL), jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonStrings, f_EQUALS)])),
        do(send(l_stringBuffer, jm_appendint, [send(send(fld(this, f_DURABILITY_CHALLENGE_LEVEL), jm_getValue, []), jm_intValue, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonStrings, f_COMMA_SEP)])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_SPEED_CHALLENGE_LEVEL), jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonStrings, f_EQUALS)])),
        do(send(l_stringBuffer, jm_appendint, [send(send(fld(this, f_SPEED_CHALLENGE_LEVEL), jm_getValue, []), jm_intValue, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonStrings, f_COMMA_SEP)])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_ATTACK_CHALLENGE_LEVEL), jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonStrings, f_EQUALS)])),
        do(send(l_stringBuffer, jm_appendint, [send(send(fld(this, f_ATTACK_CHALLENGE_LEVEL), jm_getValue, []), jm_intValue, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonStrings, f_COMMA_SEP)])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_CONTROL_LEVEL), jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonStrings, f_EQUALS)])),
        do(send(l_stringBuffer, jm_appendint, [send(send(fld(this, f_CONTROL_LEVEL), jm_getValue, []), jm_intValue, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonStrings, f_COMMA_SEP)])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_SPEED), jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonStrings, f_EQUALS)])),
        do(send(l_stringBuffer, jm_appendint, [send(send(fld(this, f_SPEED), jm_getValue, []), jm_intValue, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonStrings, f_COMMA_SEP)])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_MAX_GAME_OBJECTS), jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonStrings, f_EQUALS)])),
        do(send(l_stringBuffer, jm_appendint, [send(send(fld(this, f_MAX_GAME_OBJECTS), jm_getValue, []), jm_intValue, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonStrings, f_COMMA_SEP)])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_MAX_LAYERS), jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonStrings, f_EQUALS)])),
        do(send(l_stringBuffer, jm_appendint, [send(send(fld(this, f_MAX_LAYERS), jm_getValue, []), jm_intValue, [])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

