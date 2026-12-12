% Generated Code Do Not Modify

jclass('JcAbeFactory', 'JObject', [], [f_logUtil = null, f_useCustomLoader = false], ['instance' = null], 'org.allbinary.logic.system.loader', class).

jmethod('JcAbeFactory', s, jclinit, [],
    [nop,
        set(sf('JcAbeFactory', 'instance'), new('JcAbeFactory', []))]).

    
jmethod('JcAbeFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAbeFactory', 'instance'))]).

    
jmethod('JcAbeFactory', s, jnew, [],
    [ret(alloc('JcAbeFactory', jinit_JcAbeFactory, [], false))]).

jmethod('JcAbeFactory', i, jinit_JcAbeFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_useCustomLoader), false)]).

    
jmethod('JcAbeFactory', i, jm_getInstance, [l_abeClientInformation, l_className],
    [nop,
        try([
            ret(send(send(this, jm_getClass, [l_abeClientInformation, l_className]), jm_newInstance, []))], [c(['JcLicensingException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_LOADERERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [cat(str("Failure for: "), str(l_className)), this, "getInstance(classname)", l_e]))], []),
            throw(l_e)]), c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_LOADERERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [cat(str("Failure for: "), str(l_className)), this, "getInstance(classname)", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcAbeFactory', i, jm_getInstance, [l_abeClientInformation, l_className, l_classes, l_params],
    [nop,
        local(l_constructor, null),
        try([
            local(l_parent, scall('JcWebappClassLoaderInfo', jm_getLoader, [])),
            if(fld(this, f_useCustomLoader), [
                local(l_loader, new('JcAbeClassLoader', [l_parent, send(scall('JcAbKeys', jm_getInstance, []), jm_getKey, [l_abeClientInformation, l_className])])),
                local(l_myClass, send(l_loader, jm_loadClass, [l_className])),
                set(l_constructor, send(l_myClass, jm_getConstructor, [l_classes])),
                ret(send(l_constructor, jm_newInstance, [l_params]))], [
                local(l_myClass, send(l_parent, jm_loadClass, [l_className])),
                set(l_constructor, send(l_myClass, jm_getConstructor, [l_classes])),
                ret(send(l_constructor, jm_newInstance, [l_params]))])], [c(['JcLicensingException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_LOADERERROR)]), [
                local(l_stringBuffer, new('JcStringMaker', [])),
                do(send(l_stringBuffer, jm_append, ["Failure for: "])),
                do(send(l_stringBuffer, jm_append, [l_className])),
                do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)])),
                do(send(l_stringBuffer, jm_append, [scall('JcConstructorUtil', jm_view, [l_constructor, fld(scall('JcCommonSeps', jm_getInstance, []), f_NEW_LINE)])])),
                do(send(fld(this, f_logUtil), jm_put, [send(l_stringBuffer, jm_toString, []), this, "getInstance(className,params)", l_e]))], []),
            throw(l_e)]), c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_LOADERERROR)]), [
                local(l_stringBuffer, new('JcStringMaker', [])),
                do(send(l_stringBuffer, jm_append, ["Failure for: "])),
                do(send(l_stringBuffer, jm_append, [l_className])),
                do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)])),
                do(send(l_stringBuffer, jm_append, [scall('JcConstructorUtil', jm_view, [l_constructor, fld(scall('JcCommonSeps', jm_getInstance, []), f_NEW_LINE)])])),
                do(send(fld(this, f_logUtil), jm_put, [send(l_stringBuffer, jm_toString, []), this, "getInstance(className,params)", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcAbeFactory', i, jm_getClass, [l_abeClientInformation, l_className],
    [nop,
        try([
            local(l_parent, scall('JcWebappClassLoaderInfo', jm_getLoader, [])),
            if(fld(this, f_useCustomLoader), [
                local(l_loader, new('JcAbeClassLoader', [l_parent, send(scall('JcAbKeys', jm_getInstance, []), jm_getKey, [l_abeClientInformation, l_className])])),
                local(l_c, send(l_loader, jm_loadClass, [l_className])),
                ret(l_c)], [
                local(l_c, send(l_parent, jm_loadClass, [l_className])),
                ret(l_c)])], [c(['JcLicensingException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_LOADERERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [cat(str("Failure for: "), str(l_className)), this, "getClass(className)", l_e]))], []),
            throw(l_e)]), c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_LOADERERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [cat(str("Failure for: "), str(l_className)), this, "getClass(className)", l_e]))], []),
            ret(null)])], none)]).

