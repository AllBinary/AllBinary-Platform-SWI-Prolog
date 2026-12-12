% Generated Code Do Not Modify

jclass('JcPoints', 'JObject', ['JcPointsInterface'], [f_pointVector = null], [], 'org.allbinary.graphics.j2me.workarea.tools', class).

jmethod('JcPoints', s, jclinit, [],
    [nop]).

    
jmethod('JcPoints', s, jnew, [],
    [ret(alloc('JcPoints', jinit_JcPoints, [], false))]).

jmethod('JcPoints', i, jinit_JcPoints, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_pointVector), new('JcBasicArrayListD', []))]).

    
jmethod('JcPoints', i, jm_init, [],
    [nop,
        do(send(fld(this, f_pointVector), jm_clear, []))]).

    
jmethod('JcPoints', i, jm_getPoints, [],
    [nop,
        ret(fld(this, f_pointVector))]).

    
jmethod('JcPoints', i, jm_addPoints, [l_vector],
    [nop,
        do(send(fld(this, f_pointVector), jm_addAll2, [l_vector]))]).

    
jmethod('JcPoints', i, jm_isValid, [],
    [nop,
        if(cmp(gt, send(fld(this, f_pointVector), jm_size, []), 1), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcPoints', i, jm_getSize, [],
    [nop,
        ret(send(fld(this, f_pointVector), jm_size, []))]).

