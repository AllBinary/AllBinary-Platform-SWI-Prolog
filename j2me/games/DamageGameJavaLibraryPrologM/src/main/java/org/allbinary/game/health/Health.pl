% Generated Code Do Not Modify

jclass('JcHealth', 'JObject', ['JcHealthInterface'], [f_health = 0, f_maxHealth = 0, f_healthListenerInterface = null], ['NULL_HEALTH' = null, 'NAME' = null, 'HEALTH_LABEL' = null, 'MAX_HEALTH_LABEL' = null], 'org.allbinary.game.health', class).

jmethod('JcHealth', s, jclinit, [],
    [nop,
        set(sf('JcHealth', 'NULL_HEALTH'), new('JcHealth', [0])),
        set(sf('JcHealth', 'NAME'), "Health Resource"),
        set(sf('JcHealth', 'HEALTH_LABEL'), "Health: "),
        set(sf('JcHealth', 'MAX_HEALTH_LABEL'), " Max: ")]).

    
jmethod('JcHealth', s, jnew, [l_maxHealth],
    [ret(alloc('JcHealth', jinit_JcHealth, [l_maxHealth], false))]).

jmethod('JcHealth', i, jinit_JcHealth, [l_maxHealth],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_healthListenerInterface), sf('JcNullHealthListener', 'NULL_HEALTH_LISTENER')),
        do(send(this, jm_setMaxHealth, [l_maxHealth])),
        do(send(this, jm_setHealth, [l_maxHealth]))]).

    
jmethod('JcHealth', i, jm_heal, [l_ahealth],
    [nop,
        local(l_newHealth, bin(i, add, send(this, jm_getHealth, []), l_ahealth)),
        if(cmp(gt, l_newHealth, send(this, jm_getMaxHealth, [])), [
            do(send(this, jm_setHealth, [send(this, jm_getMaxHealth, [])]))], [
            do(send(this, jm_setHealth, [l_newHealth]))])]).

    
jmethod('JcHealth', i, jm_healMax, [],
    [nop,
        do(send(this, jm_setHealth, [send(this, jm_getMaxHealth, [])]))]).

    
jmethod('JcHealth', i, jm_isDamaged, [],
    [nop,
        if(ne(send(this, jm_getHealth, []), send(this, jm_getMaxHealth, [])), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcHealth', i, jm_damage, [l_ahealth],
    [nop,
        if(cmp(lt, l_ahealth, 0), [
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, ["******* Trying to heal when damaging. Damage: "])),
            do(send(l_stringBuffer, jm_appendint, [l_ahealth])),
            do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)])),
            do(send(l_stringBuffer, jm_append, [send(this, jm_toString, [])])),
            do(scall('JcForcedLogUtil', jm_log, [send(l_stringBuffer, jm_toString, []), this])),
            ret], []),
        local(l_health, bin(i, sub, send(this, jm_getHealth, []), l_ahealth)),
        do(send(this, jm_setHealth, [l_health]))]).

    
jmethod('JcHealth', i, jm_isAlive, [],
    [nop,
        if(cmp(le, send(this, jm_getHealth, []), 0), [
            ret(false)], [
            ret(true)])]).

    
jmethod('JcHealth', i, jm_getMaxHealth, [],
    [nop,
        ret(fld(this, f_maxHealth))]).

    
jmethod('JcHealth', i, jm_setMaxHealth, [l_maxHealth],
    [nop,
        set(fld(this, f_maxHealth), l_maxHealth)]).

    
jmethod('JcHealth', i, jm_setHealth, [l_health],
    [nop,
        if(cmp(gt, l_health, send(this, jm_getMaxHealth, [])), [
            set(fld(this, f_health), send(this, jm_getMaxHealth, []))], [
            if(cmp(lt, l_health, 0), [
            set(fld(this, f_health), 0)], [
            set(fld(this, f_health), l_health)])]),
        if(ne(fld(this, f_healthListenerInterface), null), [
            do(send(fld(this, f_healthListenerInterface), jm_onHealthChange, []))], [])]).

    
jmethod('JcHealth', i, jm_getHealth, [],
    [nop,
        ret(fld(this, f_health))]).

    
jmethod('JcHealth', i, jm_addListener, [l_healthGraphic],
    [nop,
        set(fld(this, f_healthListenerInterface), l_healthGraphic)]).

    
jmethod('JcHealth', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [sf('JcHealth', 'HEALTH_LABEL')])),
        do(send(l_stringBuffer, jm_appendint, [fld(this, f_health)])),
        do(send(l_stringBuffer, jm_append, [sf('JcHealth', 'MAX_HEALTH_LABEL')])),
        do(send(l_stringBuffer, jm_appendint, [fld(this, f_maxHealth)])),
        ret(send(l_stringBuffer, jm_toString, []))]).

