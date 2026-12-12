% Generated Code Do Not Modify

jclass('JcStoreTagWorkFlowHelper', 'JcTagHelper', [], [f_logUtil = null, f_abeClientInformation = null, f_storeWorkFlowInterface = null], [], 'taghelpers', class).

jmethod('JcStoreTagWorkFlowHelper', s, jclinit, [],
    [nop,
        do(scall('JcTagHelper', jclinit, []))]).

    
jmethod('JcStoreTagWorkFlowHelper', s, jnew, [l_hashMap, l_pageContext],
    [ret(alloc('JcStoreTagWorkFlowHelper', jinit_JcStoreTagWorkFlowHelper, [l_hashMap, l_pageContext], false))]).

jmethod('JcStoreTagWorkFlowHelper', i, jinit_JcStoreTagWorkFlowHelper, [l_hashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcTagHelper', jinit_JcTagHelper, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_abeClientInformation), scall('JcServiceClientInformationInterfaceFactory', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPER)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Properties: "), str(send(l_hashMap, jm_toString, []))), this, "StoreTagWorkFlowHelper()"]))], []),
        set(fld(this, f_storeWorkFlowInterface), send(scall('JcStoreTagWorkFlowFactory', jm_getInstance, []), jm_getInstance, [fld(this, f_abeClientInformation), l_hashMap, l_pageContext]))]).

    
jmethod('JcStoreTagWorkFlowHelper', i, jm_process, [],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPER)]), [
                do(send(fld(this, f_logUtil), jm_putF, ["Process", this, fld(fld(this, f_commonStrings), f_PROCESS)]))], []),
            ret(send(fld(this, f_storeWorkFlowInterface), jm_process, []))], [c(['JcException'], l_e, [
            local(l_error, "Failed to process workflow: "),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view()", l_e]))], []),
            throw(l_e)])], none)]).

