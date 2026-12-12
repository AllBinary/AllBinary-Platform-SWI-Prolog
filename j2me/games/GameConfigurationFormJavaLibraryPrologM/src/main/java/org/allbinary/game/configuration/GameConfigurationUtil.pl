% Generated Code Do Not Modify

jclass('JcGameConfigurationUtil', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_GAUGE_UPDATE = null, f_FROM = null, f_TO = null, f_COMPETITION_VALUE = 0], ['instance' = null], 'org.allbinary.game.configuration', class).

jmethod('JcGameConfigurationUtil', s, jclinit, [],
    [nop,
        set(sf('JcGameConfigurationUtil', 'instance'), new('JcGameConfigurationUtil', []))]).

jmethod('JcGameConfigurationUtil', s, jnew, [],
    [ret(alloc('JcGameConfigurationUtil', jinit_JcGameConfigurationUtil, [], false))]).

jmethod('JcGameConfigurationUtil', i, jinit_JcGameConfigurationUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_GAUGE_UPDATE), "Gauge Update: "),
        set(fld(this, f_FROM), " from: "),
        set(fld(this, f_TO), " to: "),
        set(fld(this, f_COMPETITION_VALUE), 1)]).

    
jmethod('JcGameConfigurationUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGameConfigurationUtil', 'instance'))]).

    
jmethod('JcGameConfigurationUtil', i, jm_change, [l_gameOptionsForm, l_gauge],
    [nop,
        do(send(this, jm_update, [l_gauge])),
        local(l_gameConfigurationSingleton, scall('JcGameConfigurationSingleton', jm_getInstance, [])),
        local(l_gameConfiguration, send(l_gameConfigurationSingleton, jm_getInstanceByName, [send(l_gauge, jm_getLabel, [])])),
        do(send(this, jm_updateChallange, [l_gameOptionsForm, l_gameConfiguration]))]).

    
jmethod('JcGameConfigurationUtil', i, jm_update, [l_gauge],
    [nop,
        local(l_gameConfigurationSingleton, scall('JcGameConfigurationSingleton', jm_getInstance, [])),
        local(l_gameConfiguration, send(l_gameConfigurationSingleton, jm_getInstanceByName, [send(l_gauge, jm_getLabel, [])])),
        local(l_smallIntegerSingletonFactory, scall('JcSmallIntegerSingletonFactory', jm_getInstance, [])),
        local(l_value, send(l_smallIntegerSingletonFactory, jm_getAt, [bin(i, add, send(l_gauge, jm_getValue, []), send(send(l_gameConfiguration, jm_getMinValue, []), jm_intValue, []))])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_GAUGE_UPDATE)])),
        do(send(l_stringBuffer, jm_append, [send(l_gameConfiguration, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_FROM)])),
        do(send(l_stringBuffer, jm_appendint, [send(send(l_gameConfiguration, jm_getValue, []), jm_intValue, [])])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_TO)])),
        do(send(l_stringBuffer, jm_appendint, [send(l_value, jm_intValue, [])])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(fld(this, f_commonStrings), f_UPDATE)])),
        do(send(l_gameConfiguration, jm_setValue, [l_value]))]).

    
jmethod('JcGameConfigurationUtil', i, jm_setDefault, [l_gauge],
    [nop,
        local(l_gameConfigurationSingleton, scall('JcGameConfigurationSingleton', jm_getInstance, [])),
        local(l_gameConfiguration, send(l_gameConfigurationSingleton, jm_getInstanceByName, [send(l_gauge, jm_getLabel, [])])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["Gauge Default: "])),
        do(send(l_stringBuffer, jm_append, [send(l_gameConfiguration, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_TO)])),
        do(send(l_stringBuffer, jm_appendint, [send(send(l_gameConfiguration, jm_getDefaultValue, []), jm_intValue, [])])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "setDefault"])),
        do(send(l_gauge, jm_setValue, [bin(i, sub, send(send(l_gameConfiguration, jm_getDefaultValue, []), jm_intValue, []), send(send(l_gameConfiguration, jm_getMinValue, []), jm_intValue, []))])),
        do(send(l_gameConfiguration, jm_setValue, [send(l_gameConfiguration, jm_getDefaultValue, [])]))]).

    
jmethod('JcGameConfigurationUtil', i, jm_updateChallange, [l_gameOptionsForm, l_gameConfiguration],
    [nop,
        local(l_gameConfigurationSingleton, scall('JcGameConfigurationSingleton', jm_getInstance, [])),
        local(l_gameConfigurationCentral, scall('JcGameConfigurationCentral', jm_getInstance, [])),
        if(eq(l_gameConfiguration, fld(l_gameConfigurationCentral, f_CHALLENGE_LEVEL)), [
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "updateChallange"])),
            do(send(fld(l_gameConfigurationCentral, f_COLLIDE_DAMAGE), jm_setValue, [send(l_gameConfiguration, jm_getValue, [])])),
            do(send(fld(l_gameConfigurationCentral, f_ATTACK_CHALLENGE_LEVEL), jm_setValue, [send(l_gameConfiguration, jm_getValue, [])])),
            do(send(fld(l_gameConfigurationCentral, f_DURABILITY_CHALLENGE_LEVEL), jm_setValue, [send(l_gameConfiguration, jm_getValue, [])])),
            do(send(fld(l_gameConfigurationCentral, f_SPEED_CHALLENGE_LEVEL), jm_setValue, [send(l_gameConfiguration, jm_getValue, [])])),
            local(l_size, send(l_gameOptionsForm, jm_size, [])),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_item, send(l_gameOptionsForm, jm_get, [l_index])),
                if(inst(l_item, 'JcGameConfigurationGauge'), [
                    local(l_gauge, l_item),
                    local(l_name, send(l_item, jm_getLabel, [])),
                    local(l_nextGameConfiguration, send(l_gameConfigurationSingleton, jm_getInstanceByName, [l_name])),
                    if(eq(l_nextGameConfiguration, fld(l_gameConfigurationCentral, f_COLLIDE_DAMAGE)), [
                        do(send(l_gauge, jm_setValue, [bin(i, sub, send(send(fld(l_gameConfigurationCentral, f_COLLIDE_DAMAGE), jm_getValue, []), jm_intValue, []), send(send(l_gameConfiguration, jm_getMinValue, []), jm_intValue, []))]))], [
                        if(eq(l_nextGameConfiguration, fld(l_gameConfigurationCentral, f_DURABILITY_CHALLENGE_LEVEL)), [
                        do(send(l_gauge, jm_setValue, [bin(i, sub, send(send(fld(l_gameConfigurationCentral, f_DURABILITY_CHALLENGE_LEVEL), jm_getValue, []), jm_intValue, []), send(send(l_gameConfiguration, jm_getMinValue, []), jm_intValue, []))]))], [
                        if(eq(l_nextGameConfiguration, fld(l_gameConfigurationCentral, f_ATTACK_CHALLENGE_LEVEL)), [
                        do(send(l_gauge, jm_setValue, [bin(i, sub, send(send(fld(l_gameConfigurationCentral, f_ATTACK_CHALLENGE_LEVEL), jm_getValue, []), jm_intValue, []), send(send(l_gameConfiguration, jm_getMinValue, []), jm_intValue, []))]))], [
                        if(eq(l_nextGameConfiguration, fld(l_gameConfigurationCentral, f_SPEED_CHALLENGE_LEVEL)), [
                        do(send(l_gauge, jm_setValue, [bin(i, sub, send(send(fld(l_gameConfigurationCentral, f_SPEED_CHALLENGE_LEVEL), jm_getValue, []), jm_intValue, []), send(send(l_gameConfiguration, jm_getMinValue, []), jm_intValue, []))]))], [])])])])], [])])], [])]).

    
jmethod('JcGameConfigurationUtil', i, jm_updateCompetitionValue, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "updateCompetitionValue"])),
        local(l_gameConfigurationCentral, scall('JcGameConfigurationCentral', jm_getInstance, [])),
        set(fld(this, f_COMPETITION_VALUE), bin(i, add, bin(i, add, bin(i, add, send(send(fld(l_gameConfigurationCentral, f_COLLIDE_DAMAGE), jm_getValue, []), jm_intValue, []), send(send(fld(l_gameConfigurationCentral, f_ATTACK_CHALLENGE_LEVEL), jm_getValue, []), jm_intValue, [])), send(send(fld(l_gameConfigurationCentral, f_DURABILITY_CHALLENGE_LEVEL), jm_getValue, []), jm_intValue, [])), send(send(fld(l_gameConfigurationCentral, f_SPEED_CHALLENGE_LEVEL), jm_getValue, []), jm_intValue, []))),
        set(fld(this, f_COMPETITION_VALUE), bin(i, shr, fld(this, f_COMPETITION_VALUE), 2))]).

    
jmethod('JcGameConfigurationUtil', i, jm_getCompetitionValue, [],
    [nop,
        ret(fld(this, f_COMPETITION_VALUE))]).

