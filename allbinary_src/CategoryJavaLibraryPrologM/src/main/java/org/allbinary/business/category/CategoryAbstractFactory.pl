% Generated Code Do Not Modify

jclass('JcCategoryAbstractFactory', 'JObject', ['JcCategoryFactoryInterface'], [f_logUtil = null, f_commonStrings = null], [], 'org.allbinary.business.category', class).

jmethod('JcCategoryAbstractFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcCategoryAbstractFactory', s, jnew, [],
    [ret(alloc('JcCategoryAbstractFactory', jinit_JcCategoryAbstractFactory, [], false))]).

jmethod('JcCategoryAbstractFactory', i, jinit_JcCategoryAbstractFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, []))]).

    
jmethod('JcCategoryAbstractFactory', i, jm_getRootInstance, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcCategoryAbstractFactory', i, jm_getRootInstance, [l_categoryAbPath],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcCategoryAbstractFactory', i, jm_getRootInstanceFromNode, [l_node],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcCategoryAbstractFactory', i, jm_getInstance, [l_categoryName],
    [ret(overload(this, [jm_getInstance__1, jm_getInstance__2], [['T'], ['L:JcNode']], [l_categoryName]))]).

jmethod('JcCategoryAbstractFactory', i, jm_getInstance__1, [l_categoryName],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_CATEGORY)]), [
                do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "getInstance(String)"]))], []),
            local(l_categoryPropertiesFactoryInterface, new('JcCategoryPropertiesFactory', [l_categoryName])),
            ret(new('JcCategory', [l_categoryPropertiesFactoryInterface]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "getInstance(String, int)", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcCategoryAbstractFactory', i, jm_getInstance, [l_rootCategoryInterface, l_parentCategoryInterface, l_categoryName],
    [ret(overload(this, [jm_getInstance__1, jm_getInstance__2, jm_getInstance__3], [['L:JcCategoryInterface', 'L:JcCategoryInterface', 'T'], ['L:JcCategoryInterface', 'L:JcCategoryInterface', 'L:JcNode'], ['L:JcCategoryInterface', 'L:JcCategoryInterface', 'L:JcHashMap']], [l_rootCategoryInterface, l_parentCategoryInterface, l_categoryName]))]).

jmethod('JcCategoryAbstractFactory', i, jm_getInstance__1, [l_rootCategoryInterface, l_parentCategoryInterface, l_categoryName],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_CATEGORY)]), [
                do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "getInstance(CategoryInterface, CategoryInterface, String)"]))], []),
            local(l_categoryPropertiesFactoryInterface, new('JcCategoryPropertiesFactory', [l_categoryName])),
            ret(new('JcCategory', [l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "getInstance(CategoryInterface, CategoryInterface , String, int)", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcCategoryAbstractFactory', i, jm_getInstance__2, [l_node],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_CATEGORY)]), [
                do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "getInstance(Node)"]))], []),
            local(l_categoryPropertiesFactoryInterface, new('JcCategoryPropertiesFactory', [l_node])),
            ret(new('JcCategory', [l_categoryPropertiesFactoryInterface]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "getInstance(Node, int)", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcCategoryAbstractFactory', i, jm_getInstance__2, [l_rootCategoryInterface, l_parentCategoryInterface, l_node],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_CATEGORY)]), [
                do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "getInstance(CategoryInterface, CategoryInterface, Node)"]))], []),
            local(l_categoryPropertiesFactoryInterface, new('JcCategoryPropertiesFactory', [l_node])),
            ret(new('JcCategory', [l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "getInstance(CategoryInterface, CategoryInterface, Node, int)", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcCategoryAbstractFactory', i, jm_getInstance__3, [l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesHashMap],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_CATEGORY)]), [
                do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "getInstance(CategoryInterface, CategoryInterface, HashMap)"]))], []),
            local(l_categoryPropertiesFactoryInterface, new('JcCategoryPropertiesFactory', [l_categoryPropertiesHashMap])),
            ret(new('JcCategory', [l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_CATEGORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "getInstance(CategoryInterface, CategoryInterface, HashMap)", l_e]))], []),
            ret(null)])], none)]).

