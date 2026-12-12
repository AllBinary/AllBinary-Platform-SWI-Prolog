% Generated Code Do Not Modify

jclass('JcPCComponentFactory', 'JObject', [], [f_logUtil = null, f_componentFactory = null], ['instance' = null], 'org.allbinary.logic.system.hardware.linux', class).

jmethod('JcPCComponentFactory', s, jclinit, [],
    [nop,
        set(sf('JcPCComponentFactory', 'instance'), new('JcPCComponentFactory', []))]).

    
jmethod('JcPCComponentFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPCComponentFactory', 'instance'))]).

    
jmethod('JcPCComponentFactory', s, jnew, [],
    [ret(alloc('JcPCComponentFactory', jinit_JcPCComponentFactory, [], false))]).

jmethod('JcPCComponentFactory', i, jinit_JcPCComponentFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_componentFactory), scall('JcComponentFactory', jm_getInstance, []))]).

    
jmethod('JcPCComponentFactory', i, jm_getInstance, [l_component, l_componentData],
    [nop,
        try([
            if(ne(l_component, null), [
                if(eq(send(l_component, jm_compareTo, [send(fld(fld(this, f_componentFactory), f_ETHERNET), jm_toString, [])]), 0), [
                    ret(new('JcEthernet', [l_componentData]))], [
                    if(eq(send(l_component, jm_compareTo, [send(fld(fld(this, f_componentFactory), f_BRIDGE), jm_toString, [])]), 0), [
                    ret(new('JcBridge', [l_componentData]))], [
                    if(eq(send(l_component, jm_compareTo, [send(fld(fld(this, f_componentFactory), f_IDE), jm_toString, [])]), 0), [
                    ret(new('JcHardDriveController', [l_componentData]))], [
                    if(eq(send(l_component, jm_compareTo, [send(fld(fld(this, f_componentFactory), f_MULTIMEDIA), jm_toString, [])]), 0), [
                    ret(new('JcMedia', [l_componentData]))], [
                    if(eq(send(l_component, jm_compareTo, [send(fld(fld(this, f_componentFactory), f_SCSI), jm_toString, [])]), 0), [
                    ret(new('JcHardDriveController', [l_componentData]))], [
                    if(eq(send(l_component, jm_compareTo, [send(fld(fld(this, f_componentFactory), f_USB), jm_toString, [])]), 0), [
                    ret(new('JcUsb', [l_componentData]))], [
                    if(eq(send(l_component, jm_compareTo, [send(fld(fld(this, f_componentFactory), f_VGA), jm_toString, [])]), 0), [
                    ret(new('JcVideo', [l_componentData]))], [
                    if(eq(send(l_component, jm_compareTo, [send(fld(fld(this, f_componentFactory), f_PCI), jm_toString, [])]), 0), [
                    ret(new('JcPCI', [l_componentData]))], [])])])])])])])])], []),
            ret(new('JcUnknown', [l_componentData]))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_FACTORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            ret(new('JcUnknown', [fld(l_commonStrings, f_EXCEPTION)]))])], none)]).

    
jmethod('JcPCComponentFactory', i, jm_getComponentType, [l_component],
    [nop,
        if(cmp(ge, send(l_component, jm_indexOf, [send(fld(fld(this, f_componentFactory), f_ETHERNET), jm_toString, [])]), 0), [
            ret(send(fld(fld(this, f_componentFactory), f_ETHERNET), jm_toString, []))], [
            if(cmp(ge, send(l_component, jm_indexOf, [send(fld(fld(this, f_componentFactory), f_BRIDGE), jm_toString, [])]), 0), [
            ret(send(fld(fld(this, f_componentFactory), f_BRIDGE), jm_toString, []))], [
            if(cmp(ge, send(l_component, jm_indexOf, [send(fld(fld(this, f_componentFactory), f_IDE), jm_toString, [])]), 0), [
            ret(send(fld(fld(this, f_componentFactory), f_IDE), jm_toString, []))], [
            if(cmp(ge, send(l_component, jm_indexOf, [send(fld(fld(this, f_componentFactory), f_MULTIMEDIA), jm_toString, [])]), 0), [
            ret(send(fld(fld(this, f_componentFactory), f_MULTIMEDIA), jm_toString, []))], [
            if(cmp(ge, send(l_component, jm_indexOf, [send(fld(fld(this, f_componentFactory), f_SCSI), jm_toString, [])]), 0), [
            ret(send(fld(fld(this, f_componentFactory), f_SCSI), jm_toString, []))], [
            if(cmp(ge, send(l_component, jm_indexOf, [send(fld(fld(this, f_componentFactory), f_USB), jm_toString, [])]), 0), [
            ret(send(fld(fld(this, f_componentFactory), f_USB), jm_toString, []))], [
            if(cmp(ge, send(l_component, jm_indexOf, [send(fld(fld(this, f_componentFactory), f_VGA), jm_toString, [])]), 0), [
            ret(send(fld(fld(this, f_componentFactory), f_VGA), jm_toString, []))], [
            if(eq(send(l_component, jm_compareTo, [send(fld(fld(this, f_componentFactory), f_PCI), jm_toString, [])]), 0), [
            ret(send(fld(fld(this, f_componentFactory), f_PCI), jm_toString, []))], [])])])])])])])]),
        ret(send(fld(fld(this, f_componentFactory), f_UNKNOWN), jm_toString, []))]).

