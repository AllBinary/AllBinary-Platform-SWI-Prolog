% Generated Code Do Not Modify

jclass('JcImageTypeUtil', 'JObject', [], [f_PNG = null, f_JPG = null, f_GIF = null, f_list = null], ['SINGLETON' = null], 'org.allbinary.image', class).

jmethod('JcImageTypeUtil', s, jclinit, [],
    [nop,
        set(sf('JcImageTypeUtil', 'SINGLETON'), new('JcImageTypeUtil', []))]).

    
jmethod('JcImageTypeUtil', s, jnew, [],
    [ret(alloc('JcImageTypeUtil', jinit_JcImageTypeUtil, [], false))]).

jmethod('JcImageTypeUtil', i, jinit_JcImageTypeUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_PNG), "png"),
        set(fld(this, f_JPG), "jpg"),
        set(fld(this, f_GIF), "gif"),
        set(fld(this, f_list), new('JcBasicArrayListD', [])),
        do(send(fld(this, f_list), jm_add, [fld(this, f_JPG)])),
        do(send(fld(this, f_list), jm_add, [fld(this, f_GIF)])),
        do(send(fld(this, f_list), jm_add, [fld(this, f_PNG)]))]).

    
jmethod('JcImageTypeUtil', i, jm_isSupported, [l_mediaFileType],
    [nop,
        set(l_mediaFileType, send(l_mediaFileType, jm_toLowerCase, [])),
        for([local(l_index, bin(i, sub, send(fld(this, f_list), jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            local(l_name, idx(fld(fld(this, f_list), f_objectArray), l_index)),
            if(eq(send(l_mediaFileType, jm_compareTo, [l_name]), 0), [
                ret(true)], [])]),
        ret(false)]).

    
jmethod('JcImageTypeUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcImageTypeUtil', 'SINGLETON'))]).

