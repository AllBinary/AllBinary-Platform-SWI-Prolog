% Generated Code Do Not Modify

jclass('JcStoreCategoryFactory', 'JcCategoryAbstractFactory', ['JcCategoryFactoryInterface'], [f_logUtil_StoreCategoryFactory = null, f_transformInfoInterface = null], [], 'org.allbinary.business.category.store', class).

jmethod('JcStoreCategoryFactory', s, jclinit, [],
    [nop,
        do(scall('JcCategoryAbstractFactory', jclinit, []))]).

    
jmethod('JcStoreCategoryFactory', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcStoreCategoryFactory', jinit_JcStoreCategoryFactory, [l_transformInfoInterface], false))]).

jmethod('JcStoreCategoryFactory', i, jinit_JcStoreCategoryFactory, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcCategoryAbstractFactory', jinit_JcCategoryAbstractFactory, [])),
        set(fld(this, f_logUtil_StoreCategoryFactory), scall('JcLogUtil', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_CATEGORY)]), [
            do(send(fld(this, f_logUtil_StoreCategoryFactory), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "StoreCategoryFactory(TransformInfoInterface transformInfoInterface)"]))], []),
        set(fld(this, f_transformInfoInterface), l_transformInfoInterface)]).

    
jmethod('JcStoreCategoryFactory', i, jm_getRootInstance, [],
    [nop,
        try([
            local(l_categoryPropertiesFactoryInterface, new('JcRootStoreCategoryPropertiesFactory', [fld(this, f_transformInfoInterface)])),
            ret(new('JcCategory', [l_categoryPropertiesFactoryInterface]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                do(send(fld(this, f_logUtil_StoreCategoryFactory), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "getInstance(String, int)", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcStoreCategoryFactory', i, jm_getRootInstance, [l_categoryPath],
    [nop,
        if(any([and(ne(l_categoryPath, null), not(inst(l_categoryPath, 'JcAbPath')))]), [ret(sup(this, 'JcCategoryAbstractFactory', jm_getRootInstance, [l_categoryPath]))], []),
        try([
            local(l_level, scall('JcCategoryUtil', jm_getPathLevel, [l_categoryPath])),
            local(l_categoryPropertiesFactoryInterface, new('JcRootStoreCategoryPropertiesFactory', [fld(this, f_transformInfoInterface), l_categoryPath])),
            ret(new('JcCategory', [l_categoryPropertiesFactoryInterface, l_level]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                do(send(fld(this, f_logUtil_StoreCategoryFactory), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "getInstance(String, int)", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcStoreCategoryFactory', i, jm_getRootInstanceFromNode, [l_node],
    [nop,
        if(any([and(ne(l_node, null), not(inst(l_node, 'JcNode')))]), [ret(sup(this, 'JcCategoryAbstractFactory', jm_getRootInstanceFromNode, [l_node]))], []),
        try([
            local(l_categoryPropertiesFactoryInterface, new('JcRootStoreCategoryPropertiesFactory', [fld(this, f_transformInfoInterface), l_node])),
            local(l_categoryPath, new('JcAbPath', [scall('JcCategoryUtil', jm_getNameFromNode, [l_node]), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
            local(l_level, scall('JcCategoryUtil', jm_getPathLevel, [l_categoryPath])),
            ret(new('JcCategory', [l_categoryPropertiesFactoryInterface, l_level]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                do(send(fld(this, f_logUtil_StoreCategoryFactory), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "getInstance(String, int)", l_e]))], []),
            ret(null)])], none)]).

