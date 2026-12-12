% Generated Code Do Not Modify

jclass('JcStoreFrontStatisticsComponent', 'JcHttpStoreComponentView', [], [f_logUtil_StoreFrontStatisticsComponent = null, f_newStoreFrontInterface = null, f_domNodeInterface = null], [], 'views.admin.storefront.statistics', class).

jmethod('JcStoreFrontStatisticsComponent', s, jclinit, [],
    [nop,
        do(scall('JcHttpStoreComponentView', jclinit, []))]).

    
jmethod('JcStoreFrontStatisticsComponent', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcStoreFrontStatisticsComponent', jinit_JcStoreFrontStatisticsComponent, [l_transformInfoInterface], false))]).

jmethod('JcStoreFrontStatisticsComponent', i, jinit_JcStoreFrontStatisticsComponent, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcHttpStoreComponentView', jinit_JcHttpStoreComponentView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_StoreFrontStatisticsComponent), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_newStoreFrontInterface), scall('JcStoreFrontFactory', jm_getInstance, [send(l_transformInfoInterface, jm_getStoreName, [])])),
        set(fld(this, f_domNodeInterface), new('JcRealTimeStoreFrontStatisticsView', [new('JcRealTimeStoreFrontStatistics', [fld(this, f_newStoreFrontInterface)]), send(send(this, jm_getWeblisketSession, []), jm_getRole, [])]))]).

    
jmethod('JcStoreFrontStatisticsComponent', i, jm_addDomNodeInterfaces, [],
    [nop,
        do(send(this, jm_addDomNodeInterface, [fld(this, f_domNodeInterface)]))]).

    
jmethod('JcStoreFrontStatisticsComponent', i, jm_view, [],
    [nop,
        try([
            do(send(this, jm_addDomNodeInterfaces, [])),
            ret(sup(this, 'JcHttpStoreComponentView', jm_view, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil_StoreFrontStatisticsComponent), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view()", l_e]))], []),
            throw(l_e)])], none)]).

