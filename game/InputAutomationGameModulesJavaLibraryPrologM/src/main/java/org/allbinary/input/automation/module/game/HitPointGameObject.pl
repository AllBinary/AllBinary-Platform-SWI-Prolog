% Generated Code Do Not Modify

jclass('JcHitPointGameObject', 'JcMeteredGameObject', ['JcHitPointGameObjectInterface'], [f_damaged = false, f_closeDeath = false, f_HP_LABEL = null, f_IS_DAMAGED_LABEL = null, f_IS_CLOSE_DEATH_LABEL = null], [], 'org.allbinary.input.automation.module.game', class).

jmethod('JcHitPointGameObject', s, jclinit, [],
    [nop,
        do(scall('JcMeteredGameObject', jclinit, []))]).

    
jmethod('JcHitPointGameObject', s, jnew, [l_bufferedImage, l_minX, l_maxX, l_y],
    [ret(alloc('JcHitPointGameObject', jinit_JcHitPointGameObject, [l_bufferedImage, l_minX, l_maxX, l_y], false))]).

jmethod('JcHitPointGameObject', i, jinit_JcHitPointGameObject, [l_bufferedImage, l_minX, l_maxX, l_y],
    [nop,
        do(nv(this, 'JcMeteredGameObject', jinit_JcMeteredGameObject, [l_bufferedImage, l_minX, l_maxX, l_y])),
        set(fld(this, f_damaged), false),
        set(fld(this, f_closeDeath), false),
        set(fld(this, f_HP_LABEL), "HP: "),
        set(fld(this, f_IS_DAMAGED_LABEL), "isDamaged: "),
        set(fld(this, f_IS_CLOSE_DEATH_LABEL), "isCloseDeath: "),
        if(cmp(lt, send(idx(send(this, jm_getRatios, []), bin(i, sub, alen(l_bufferedImage), 1)), jm_doubleValue, []), conv(d, 1.0)), [
            do(send(this, jm_setDamaged, [true]))], [
            do(send(this, jm_setDamaged, [false]))]),
        if(cmp(gt, send(idx(send(this, jm_getRatios, []), bin(i, sub, alen(l_bufferedImage), 1)), jm_doubleValue, []), conv(d, 0.25)), [
            set(fld(this, f_closeDeath), false)], [
            set(fld(this, f_closeDeath), true)])]).

    
jmethod('JcHitPointGameObject', i, jm_isMoreThan, [l_aFloat],
    [nop,
        if(cmp(gt, send(idx(send(this, jm_getRatios, []), bin(i, sub, alen(send(this, jm_getRatios, [])), 1)), jm_doubleValue, []), conv(d, l_aFloat)), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcHitPointGameObject', i, jm_isCloseDeath, [],
    [nop,
        ret(fld(this, f_closeDeath))]).

    
jmethod('JcHitPointGameObject', i, jm_setCloseDeath, [l_closeDeath],
    [nop,
        set(fld(this, f_closeDeath), l_closeDeath)]).

    
jmethod('JcHitPointGameObject', i, jm_isDamaged, [],
    [nop,
        ret(fld(this, f_damaged))]).

    
jmethod('JcHitPointGameObject', i, jm_setDamaged, [l_damaged],
    [nop,
        set(fld(this, f_damaged), l_damaged)]).

    
jmethod('JcHitPointGameObject', i, jm_toString, [],
    [nop,
        local(l_commonSeps, scall('JcCommonSeps', jm_getInstance, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_HP_LABEL)])),
        do(send(l_stringBuffer, jm_append, [sup(this, 'JcMeteredGameObject', jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_NEW_LINE)])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_IS_DAMAGED_LABEL)])),
        do(send(l_stringBuffer, jm_appendboolean, [send(this, jm_isDamaged, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_NEW_LINE)])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_IS_CLOSE_DEATH_LABEL)])),
        do(send(l_stringBuffer, jm_appendboolean, [send(this, jm_isCloseDeath, [])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

