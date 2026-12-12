% Generated Code Do Not Modify

jclass('JcGameSkill', 'JObject', [], [f_gameSkillType = null, f_extra = null, f_time = 0, f_vector = null, f_GAME_SKILL_LABEL = null, f_EXTRA_LABEL = null, f_TIME_LABEL = null], ['hashMap' = null], 'org.allbinary.input.automation.module.game.skill', class).

jmethod('JcGameSkill', s, jclinit, [],
    [nop,
        set(sf('JcGameSkill', 'hashMap'), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, []))]).

    
jmethod('JcGameSkill', s, jnew, [l_gameSkillType, l_extra, l_time],
    [ret(alloc('JcGameSkill', jinit_JcGameSkill, [l_gameSkillType, l_extra, l_time], false))]).

jmethod('JcGameSkill', i, jinit_JcGameSkill, [l_gameSkillType, l_extra, l_time],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_GAME_SKILL_LABEL), "GameSkill: "),
        set(fld(this, f_EXTRA_LABEL), "Extra: "),
        set(fld(this, f_TIME_LABEL), "Time: "),
        do(send(this, jm_setGameSkillType, [l_gameSkillType])),
        do(send(this, jm_setExtra, [l_extra])),
        do(send(this, jm_setTime, [l_time])),
        set(fld(this, f_vector), new('JcBasicArrayListD', [])),
        do(send(sf('JcGameSkill', 'hashMap'), jm_put, [send(send(send(send(new('JcStringMaker', []), jm_append, [send(send(this, jm_getGameSkillType, []), jm_getName, [])]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)]), jm_append, [l_extra]), jm_toString, []), this]))]).

    
jmethod('JcGameSkill', i, jm_getGameSkillType, [],
    [nop,
        ret(fld(this, f_gameSkillType))]).

    
jmethod('JcGameSkill', i, jm_setGameSkillType, [l_gameSkillType],
    [nop,
        set(fld(this, f_gameSkillType), l_gameSkillType)]).

    
jmethod('JcGameSkill', i, jm_getExtra, [],
    [nop,
        ret(fld(this, f_extra))]).

    
jmethod('JcGameSkill', i, jm_setExtra, [l_extra],
    [nop,
        set(fld(this, f_extra), l_extra)]).

    
jmethod('JcGameSkill', i, jm_getTime, [],
    [nop,
        ret(fld(this, f_time))]).

    
jmethod('JcGameSkill', i, jm_setTime, [l_time],
    [nop,
        set(fld(this, f_time), l_time)]).

    
jmethod('JcGameSkill', i, jm_addProperty, [l_gameSkillPropertyInterface],
    [nop,
        do(send(fld(this, f_vector), jm_add, [l_gameSkillPropertyInterface]))]).

    
jmethod('JcGameSkill', i, jm_getProperties, [],
    [nop,
        ret(fld(this, f_vector))]).

    
jmethod('JcGameSkill', s, jm_getInstance, [l_gameSkillType, l_extra],
    [nop,
        ret(send(sf('JcGameSkill', 'hashMap'), jm_get, [send(send(send(send(new('JcStringMaker', []), jm_append, [send(l_gameSkillType, jm_getName, [])]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)]), jm_append, [l_extra]), jm_toString, [])]))]).

    
jmethod('JcGameSkill', i, jm_toString, [],
    [nop,
        local(l_commonSeps, scall('JcCommonSeps', jm_getInstance, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_GAME_SKILL_LABEL)])),
        do(send(l_stringBuffer, jm_append, [send(send(this, jm_getGameSkillType, []), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_EXTRA_LABEL)])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getExtra, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_TIME_LABEL)])),
        do(send(l_stringBuffer, jm_appendlong, [conv(l, send(this, jm_getTime, []))])),
        ret(send(l_stringBuffer, jm_toString, []))]).

