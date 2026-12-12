% Generated Code Do Not Modify

jclass('JcAbKeys', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.logic.system.security', class).

jmethod('JcAbKeys', s, jclinit, [],
    [nop,
        set(sf('JcAbKeys', 'instance'), new('JcAbKeys', []))]).

    
jmethod('JcAbKeys', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAbKeys', 'instance'))]).

    
jmethod('JcAbKeys', s, jnew, [],
    [ret(alloc('JcAbKeys', jinit_JcAbKeys, [], false))]).

jmethod('JcAbKeys', i, jinit_JcAbKeys, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcAbKeys', i, jm_getKey, [l_abeClientInformation, l_keyName],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Getting Key: "), str(l_keyName)), this, "getKey"])),
            if(or(or(or(eq(send(l_keyName, jm_compareTo, ["DirectX 8"]), 0), eq(send(l_keyName, jm_compareTo, ["DirectX"]), 0)), eq(send(l_keyName, jm_compareTo, ["Low Level"]), 0)), eq(send(l_keyName, jm_compareTo, ["System Drivers"]), 0)), [
                ret("Temp For Input Library")], []),
            ret(send(send(scall('JcAbeLicenseInterfaceFactory', jm_getInstance, []), jm_getLicenseInstance, [l_abeClientInformation]), jm_getKey, [l_keyName]))], [c(['JcLicensingException'], l_e, [
            throw(l_e)]), c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, ["Licensing Failure", this, "getKey()", l_e])),
            throw(new('JcLicensingException', ["Unknown License Failure"]))])], none)]).

