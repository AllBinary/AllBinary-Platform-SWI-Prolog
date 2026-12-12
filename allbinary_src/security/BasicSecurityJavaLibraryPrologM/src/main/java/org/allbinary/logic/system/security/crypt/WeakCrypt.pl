% Generated Code Do Not Modify

jclass('JcWeakCrypt', 'JObject', [], [f_tsUtil = null, f_abCrypt = null], ['keys' = null, 'KEYMAX' = 0], 'org.allbinary.logic.system.security.crypt', class).

jmethod('JcWeakCrypt', s, jclinit, [],
    [nop,
        set(sf('JcWeakCrypt', 'keys'), arr(["qwres6qewrupoi1132790jfahleavi89398", "143uk32lngf8675gt1tv9214uvt924ut9u9", "12kvjlvlkv11445v12951v512v9m51295v1", "gampipoiupg4g43y5u238tu2485u20u0932", "a93u5uu02s2d2g3259u4395u409u093u9vu", "nlkxzj90je3mln9l8l89qjf0j3v50j23r9j", "2lk5fn5j23nr8f0233vq35n23jn58vhy843", "9q24334m598t092tkn2iv0982456n425j9g", "5m9uvmt9436243m5v34g09d43i52ki35g99", "n123lr1iubiu2br32lv32rbu23b32ub2rlb", "va0u0iovji2ojpvj2oij22poiu4ov2uv28v", "bkk80gn2v9uc902340ut209pcup0u09utc9", "mn32m32neee23c42fn32nf3mf2n3fn2m3fm", "zcxpozo3423voizupovsijevnv3n33o33n3", "v0345324thv93h03893893vh893v8h3vhzz", "v8na898v8wyef9ty39yv98yaw39yeeyf8ye", "45zd36d34jg09434hfshp8uj9sy8s7cyr78", "b098yy0908vdvh983b2lb327980a76s5e5e", "v90y9v9p8y3r98pagsdgsagyr6y3985yhfh", "vblkzhhzp8yvzi8u4t9856456zy3rv8a388", "da7696023rgf28dssfa98asd879hg32hewe", "afo7d6ffkjb3jr3i34gb24ytuvu3jr3uryf", "4gijvqo8vq984hv984hj5j3511h832hf833"])),
        set(sf('JcWeakCrypt', 'KEYMAX'), alen(sf('JcWeakCrypt', 'keys')))]).

    
jmethod('JcWeakCrypt', s, jnew, [l_key],
    [ret(alloc('JcWeakCrypt', jinit_JcWeakCrypt, [l_key], false))]).

jmethod('JcWeakCrypt', i, jinit_JcWeakCrypt, [l_key],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_tsUtil), scall('JcTsUtil', jm_getInstance, [])),
        set(fld(this, f_abCrypt), new('JcAbCrypt', [fld(scall('JcKeySpecFactory', jm_getInstance, []), f_DES)])),
        try([
            do(send(fld(this, f_abCrypt), jm_init, [idx(sf('JcWeakCrypt', 'keys'), l_key)]))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(scall('JcPreLogUtil', jm_putOE, [fld(l_commonStrings, f_EXCEPTION), this, "SuperCrypt(key)", l_e]))])], none)]).

    
jmethod('JcWeakCrypt', i, jm_encrypt, [l_value],
    [nop,
        try([
            local(l_crypted, send(fld(this, f_abCrypt), jm_encrypt, [send(fld(this, f_tsUtil), jm_getByteArray, [l_value])])),
            ret(scall('JcDatabaseEncoder', jm_encode, [l_crypted]))], [c(['JcException'], l_e, [
            do(scall('JcPreLogUtil', jm_putOE, ["Encrypt Failed", this, "encrypt", l_e])),
            ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))])], none)]).

    
jmethod('JcWeakCrypt', i, jm_decrypt, [l_value],
    [nop,
        try([
            local(l_decrypted, send(fld(this, f_abCrypt), jm_decrypt, [scall('JcDatabaseEncoder', jm_decode, [l_value])])),
            ret(rt(newString, [l_decrypted]))], [c(['JcException'], l_e, [
            do(scall('JcPreLogUtil', jm_putOE, ["decrypt Failed", this, "decrypt", l_e])),
            ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))])], none)]).

