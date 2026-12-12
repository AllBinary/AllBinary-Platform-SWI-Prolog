% Generated Code Do Not Modify

jclass('JcGameSkillType', 'JObject', [], [f_SPELL_GAME_SKILL_TYPE = null, f_name = null], ['MANA' = null, 'REPLENISH' = null, 'TIMED' = null, 'ATTACK' = null, 'TRANSPORT' = null], 'org.allbinary.input.automation.module.game.skill', class).

jmethod('JcGameSkillType', s, jclinit, [],
    [nop,
        set(sf('JcGameSkillType', 'MANA'), new('JcGameSkillType', ["Mana"])),
        set(sf('JcGameSkillType', 'REPLENISH'), new('JcGameSkillType', ["Replenish"])),
        set(sf('JcGameSkillType', 'TIMED'), new('JcGameSkillType', ["Timed"])),
        set(sf('JcGameSkillType', 'ATTACK'), new('JcGameSkillType', ["Attack"])),
        set(sf('JcGameSkillType', 'TRANSPORT'), new('JcGameSkillType', ["Transport"]))]).

    
jmethod('JcGameSkillType', s, jnew, [l_name],
    [ret(alloc('JcGameSkillType', jinit_JcGameSkillType, [l_name], false))]).

jmethod('JcGameSkillType', i, jinit_JcGameSkillType, [l_name],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_SPELL_GAME_SKILL_TYPE), "SpellGameSkillType: "),
        do(send(this, jm_setName, [l_name]))]).

    
jmethod('JcGameSkillType', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcGameSkillType', i, jm_setName, [l_name],
    [nop,
        set(fld(this, f_name), l_name)]).

    
jmethod('JcGameSkillType', i, jm_toString, [],
    [nop,
        ret(cat(str(fld(this, f_SPELL_GAME_SKILL_TYPE)), str(send(this, jm_getName, []))))]).

