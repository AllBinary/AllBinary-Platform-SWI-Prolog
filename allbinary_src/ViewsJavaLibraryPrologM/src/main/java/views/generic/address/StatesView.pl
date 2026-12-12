% Generated Code Do Not Modify

jclass('JcStatesView', 'JObject', ['JcDomNodeInterface'], [f_logUtil = null, f_commonStrings = null], [], 'views.generic.address', class).

jmethod('JcStatesView', s, jclinit, [],
    [nop]).

    
jmethod('JcStatesView', s, jnew, [],
    [ret(alloc('JcStatesView', jinit_JcStatesView, [], false))]).

jmethod('JcStatesView', i, jinit_JcStatesView, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, []))]).

    
jmethod('JcStatesView', i, jm_toXmlNode, [l_document],
    [nop,
        try([
            local(l_node, send(l_document, jm_createElement, [sf('JcStreetAddressData', 'STATES')])),
            local(l_statesFile, cat(str(cat(str(scall('JcURLGLOBALS', jm_getMainPath, [])), str(fld(scall('JcFREEBLISKET_PATH_GLOBALS', jm_getInstance, []), f_LINEDATAPATH)))), str("states.txt"))),
            local(l_lineReader, new('JcLineReader', [l_statesFile])),
            while(send(l_lineReader, jm_hasNext, []), [
                local(l_option, send(l_lineReader, jm_next, [])),
                do(send(l_node, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcStreetAddressData', 'STATE'), l_option])]))]),
            ret(l_node)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "toXmlNode", l_e]))], []),
            ret(null)])], none)]).

