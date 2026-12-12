% Generated Code Do Not Modify

jclass('JcKeySpecFactory', 'JObject', [], [f_DES = null, f_DESEDE = null, f_BLOWFISH = null], ['instance' = null], 'org.allbinary.logic.system.security.crypt.jcehelper', class).

jmethod('JcKeySpecFactory', s, jclinit, [],
    [nop,
        set(sf('JcKeySpecFactory', 'instance'), new('JcKeySpecFactory', []))]).

    
jmethod('JcKeySpecFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcKeySpecFactory', 'instance'))]).

    
jmethod('JcKeySpecFactory', s, jnew, [],
    [ret(alloc('JcKeySpecFactory', jinit_JcKeySpecFactory, [], false))]).

jmethod('JcKeySpecFactory', i, jinit_JcKeySpecFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_DES), "DES"),
        set(fld(this, f_DESEDE), "DESede"),
        set(fld(this, f_BLOWFISH), "Blowfish")]).

    
jmethod('JcKeySpecFactory', i, jm_getInstance, [l_algorithm, l_keyData],
    [nop,
        try([
            local(l_tsUtil, scall('JcTsUtil', jm_getInstance, [])),
            if(eq(send(l_tsUtil, jm_compareTo, [l_algorithm, fld(this, f_DES)]), 0), [
                ret(new('JcDESKeySpec', [l_keyData]))], [
                if(eq(send(l_tsUtil, jm_compareTo, [l_algorithm, fld(this, f_DESEDE)]), 0), [
                ret(new('JcDESedeKeySpec', [l_keyData]))], [
                throw(new('JcRuntimeException', []))])])], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(scall('JcPreLogUtil', jm_putOE, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_GET_INSTANCE), l_e])),
            throw(new('JcRuntimeException', []))])], none)]).

