% Generated Code Do Not Modify

jclass('JcAndroidAPI1KeyFactory', 'JcAndroidKeyFactory', [], [], ['instance' = null], 'org.allbinary.game.input', class).

jmethod('JcAndroidAPI1KeyFactory', s, jclinit, [],
    [nop,
        do(scall('JcAndroidKeyFactory', jclinit, [])),
        set(sf('JcAndroidAPI1KeyFactory', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcAndroidAPI1KeyFactory', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcAndroidAPI1KeyFactory', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcAndroidAPI1KeyFactory', 'instance'), new('JcAndroidAPI1KeyFactory', []))], []),
        ret(sf('JcAndroidAPI1KeyFactory', 'instance'))]).

    
jmethod('JcAndroidAPI1KeyFactory', s, jnew, [],
    [ret(alloc('JcAndroidAPI1KeyFactory', jinit_JcAndroidAPI1KeyFactory, [], false))]).

jmethod('JcAndroidAPI1KeyFactory', i, jinit_JcAndroidAPI1KeyFactory, [],
    [nop,
        do(nv(this, 'JcAndroidKeyFactory', jinit_JcAndroidKeyFactory, []))]).

