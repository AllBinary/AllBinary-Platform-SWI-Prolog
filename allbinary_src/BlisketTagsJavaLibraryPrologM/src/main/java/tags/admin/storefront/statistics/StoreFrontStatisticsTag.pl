% Generated Code Do Not Modify

jclass('JcStoreFrontStatisticsTag', 'JcStoreValidationTransformTag', [], [], [], 'tags.admin.storefront.statistics', class).

jmethod('JcStoreFrontStatisticsTag', s, jclinit, [],
    [nop,
        do(scall('JcStoreValidationTransformTag', jclinit, []))]).

    
jmethod('JcStoreFrontStatisticsTag', s, jnew, [],
    [ret(alloc('JcStoreFrontStatisticsTag', jinit_JcStoreFrontStatisticsTag, [], false))]).

jmethod('JcStoreFrontStatisticsTag', i, jinit_JcStoreFrontStatisticsTag, [],
    [nop,
        do(nv(this, 'JcStoreValidationTransformTag', jinit_JcStoreValidationTransformTag, []))]).

    
jmethod('JcStoreFrontStatisticsTag', i, jm_doStartTag, [],
    [nop,
        try([
            if(ne(send(this, jm_getCommand, []), null), [
                if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcGLOBALS2', 'VIEW')]), 0), [
                    do(send(this, jm_setName, ["Validation StoreFrontStatistics View"])),
                    do(send(this, jm_setObjectFile, ["views.admin.storefront.statistics.ValidationStoreFrontStatisticsView"]))], [
                    throw(new('JcException', [cat(str("No Such View Command: "), str(send(this, jm_getCommand, [])))]))]),
                ret(sup(this, 'JcStoreValidationTransformTag', jm_doStartTag, []))], []),
            throw(new('JcException', ["Command Null"]))], [c(['JcLicensingException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagLicensingRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcStoreValidationTransformTag', 'SKIP_BODY'))]), c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcStoreValidationTransformTag', 'SKIP_BODY'))])], none)]).

