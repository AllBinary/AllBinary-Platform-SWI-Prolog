% Generated Code Do Not Modify

jclass('JcIdGeneratorEntityFactory', 'JObject', [], [], [], 'org.allbinary.data.tables.generator', class).

jmethod('JcIdGeneratorEntityFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcIdGeneratorEntityFactory', s, jnew, [],
    [ret(alloc('JcIdGeneratorEntityFactory', jinit_JcIdGeneratorEntityFactory, [], false))]).

jmethod('JcIdGeneratorEntityFactory', i, jinit_JcIdGeneratorEntityFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcIdGeneratorEntityFactory', s, jm_getInstance, [],
    [nop,
        try([
            ret(new('JcIdGeneratorEntity', []))], [c(['JcException'], l_e, [
            local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), "ServerLicenseRequestEntityFactory", fld(l_commonStrings, f_GET_INSTANCE), l_e])),
            ret(null)])], none)]).

