% Generated Code Do Not Modify

jclass('JcLife', 'JObject', ['JcLifeInterface'], [f_lives = 0, f_startLives = 0, f_maxlives = 0], ['NO_LIFE' = null], 'org.allbinary.game.ag.life', class).

jmethod('JcLife', s, jclinit, [],
    [nop,
        set(sf('JcLife', 'NO_LIFE'), scall('JcLife', jm_createLife, []))]).

    
jmethod('JcLife', s, jm_createLife, [],
    [nop,
        try([
            ret(new('JcLife', [conv(s, 0), conv(s, 0)]))], [c(['JcException'], l_e, [
            throw(new('JcRuntimeException', []))])], none)]).

    
jmethod('JcLife', s, jnew, [l_lives, l_maxlives],
    [ret(alloc('JcLife', jinit_JcLife, [l_lives, l_maxlives], false))]).

jmethod('JcLife', i, jinit_JcLife, [l_lives, l_maxlives],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_maxlives), l_maxlives),
        if(cmp(gt, l_lives, fld(this, f_maxlives)), [
            throw(new('JcException', ["To Many Lives"]))], []),
        set(fld(this, f_lives), l_lives),
        set(fld(this, f_startLives), l_lives)]).

    
jmethod('JcLife', i, jm_get, [],
    [nop,
        ret(fld(this, f_lives))]).

    
jmethod('JcLife', i, jm_set, [l_lives],
    [nop,
        set(fld(this, f_lives), l_lives)]).

    
jmethod('JcLife', i, jm_reset, [],
    [nop,
        set(fld(this, f_lives), fld(this, f_startLives))]).

    
jmethod('JcLife', i, jm_add, [l_lives],
    [nop,
        if(not(send(this, jm_reachedLimit, [])), [
            if(cmp(le, bin(i, add, fld(this, f_lives), l_lives), conv(i, send(this, jm_getMaxlives, []))), [
                set(fld(this, f_lives), conv(s, bin(i, add, fld(this, f_lives), l_lives)))], [
                set(fld(this, f_lives), send(this, jm_getMaxlives, []))])], [])]).

    
jmethod('JcLife', i, jm_isAlive, [],
    [nop,
        if(cmp(le, conv(i, fld(this, f_lives)), 0), [
            ret(false)], [
            ret(true)])]).

    
jmethod('JcLife', i, jm_getMaxlives, [],
    [nop,
        ret(fld(this, f_maxlives))]).

    
jmethod('JcLife', i, jm_reachedLimit, [],
    [nop,
        if(or(cmp(gt, fld(this, f_lives), fld(this, f_maxlives)), cmp(lt, conv(i, fld(this, f_lives)), 0)), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcLife', i, jm_deaths, [l_lives],
    [nop,
        if(not(send(this, jm_reachedLimit, [])), [
            if(cmp(ge, bin(i, sub, fld(this, f_lives), l_lives), 0), [
                set(fld(this, f_lives), conv(s, bin(i, sub, fld(this, f_lives), l_lives)))], [
                set(fld(this, f_lives), 0)])], [])]).

    
jmethod('JcLife', i, jm_getStartLives, [],
    [nop,
        ret(fld(this, f_startLives))]).

    
jmethod('JcLife', i, jm_setStartLives, [l_startLives],
    [nop,
        set(fld(this, f_startLives), l_startLives)]).

