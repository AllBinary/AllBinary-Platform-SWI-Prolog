% Generated Code Do Not Modify

jclass('JcStoreThemeCategory', 'JcCategory', ['JcStoreThemeCategoryInterface'], [f_transformInfoInterface = null, f_themeVector = null], [], 'org.allbinary.business.category.store.theme', class).

jmethod('JcStoreThemeCategory', s, jclinit, [],
    [nop,
        do(scall('JcCategory', jclinit, []))]).

    
jmethod('JcStoreThemeCategory', s, jnew, [l_transformInfoInterface, l_categoryPropertiesFactoryInterface, l_level],
    [ret(alloc('JcStoreThemeCategory', jinit_JcStoreThemeCategory, [l_transformInfoInterface, l_categoryPropertiesFactoryInterface, l_level], false))]).

jmethod('JcStoreThemeCategory', i, jinit_JcStoreThemeCategory, [l_transformInfoInterface, l_categoryPropertiesFactoryInterface, l_level],
    [nop,
        do(nv(this, 'JcCategory', jinit_JcCategory, [l_categoryPropertiesFactoryInterface, l_level])),
        set(fld(this, f_transformInfoInterface), l_transformInfoInterface),
        set(fld(this, f_themeVector), new('JcBasicArrayListD', []))]).

    
jmethod('JcStoreThemeCategory', s, jnew, [l_transformInfoInterface, l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface],
    [ret(alloc('JcStoreThemeCategory', jinit_JcStoreThemeCategory, [l_transformInfoInterface, l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface], false))]).

jmethod('JcStoreThemeCategory', i, jinit_JcStoreThemeCategory, [l_transformInfoInterface, l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface],
    [ret(overload(this, [jinit_JcStoreThemeCategory__1, jinit_JcStoreThemeCategory__2], [['L:JcTransformInfoInterface', 'L:JcCategoryInterface', 'L:JcCategoryInterface', 'L:JcCategoryPropertiesFactoryInterface'], ['L:JcTransformInfoInterface', 'L:JcNode', 'L:JcCategoryPropertiesFactoryInterface', 'I']], [l_transformInfoInterface, l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface]))]).

jmethod('JcStoreThemeCategory', i, jinit_JcStoreThemeCategory__1, [l_transformInfoInterface, l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface],
    [nop,
        do(nv(this, 'JcCategory', jinit_JcCategory, [l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface])),
        set(fld(this, f_transformInfoInterface), l_transformInfoInterface),
        set(fld(this, f_themeVector), new('JcBasicArrayListD', []))]).

    
jmethod('JcStoreThemeCategory', i, jinit_JcStoreThemeCategory__2, [l_transformInfoInterface, l_node, l_categoryPropertiesFactoryInterface, l_level],
    [nop,
        do(nv(this, 'JcCategory', jinit_JcCategory, [l_categoryPropertiesFactoryInterface, l_level])),
        set(fld(this, f_transformInfoInterface), l_transformInfoInterface),
        set(fld(this, f_themeVector), new('JcBasicArrayListD', [])),
        do(send(this, jm_addThemes, [l_node]))]).

    
jmethod('JcStoreThemeCategory', s, jnew, [l_transformInfoInterface, l_node, l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface],
    [ret(alloc('JcStoreThemeCategory', jinit_JcStoreThemeCategory, [l_transformInfoInterface, l_node, l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface], false))]).

jmethod('JcStoreThemeCategory', i, jinit_JcStoreThemeCategory, [l_transformInfoInterface, l_node, l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface],
    [nop,
        do(nv(this, 'JcCategory', jinit_JcCategory, [l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface])),
        set(fld(this, f_transformInfoInterface), l_transformInfoInterface),
        set(fld(this, f_themeVector), new('JcBasicArrayListD', [])),
        do(send(this, jm_addThemes, [l_node]))]).

    
jmethod('JcStoreThemeCategory', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(fld(this, f_transformInfoInterface))]).

    
jmethod('JcStoreThemeCategory', i, jm_addThemes, [l_node],
    [nop,
        local(l_themesNode, scall('JcDomSearchHelper', jm_getNode, [fld(scall('JcThemesData', jm_getInstance, []), f_NAME), send(l_node, jm_getChildNodes, [])])),
        local(l_nodeList, send(l_themesNode, jm_getChildNodes, [])),
        for([local(l_index, 0)], cmp(lt, l_index, send(l_nodeList, jm_getLength, [])), [do(pre(l_index, i, 1))], [
            local(l_themeNode, send(l_nodeList, jm_item, [l_index])),
            if(eq(send(send(l_themeNode, jm_getNodeName, []), jm_compareTo, [fld(scall('JcThemeData', jm_getInstance, []), f_NAME)]), 0), [
                do(send(fld(this, f_themeVector), jm_add, [new('JcThemeValidation', [this, l_themeNode])]))], [])])]).

    
jmethod('JcStoreThemeCategory', i, jm_addTheme, [l_themeValidation],
    [nop,
        do(send(fld(this, f_themeVector), jm_add, [l_themeValidation]))]).

    
jmethod('JcStoreThemeCategory', i, jm_getThemes, [],
    [nop,
        ret(fld(this, f_themeVector))]).

    
jmethod('JcStoreThemeCategory', i, jm_isValid, [],
    [nop,
        if(not(send(sup(this, 'JcCategory', jm_isValid, []), jm_booleanValue, [])), [
            ret(false)], []),
        ret(true)]).

    
jmethod('JcStoreThemeCategory', i, jm_toHashMap, [],
    [nop,
        local(l_categoryHashMap, sup(this, 'JcCategory', jm_toHashMap, [])),
        do(send(l_categoryHashMap, jm_put, [fld(scall('JcThemesData', jm_getInstance, []), f_NAME), fld(this, f_themeVector)])),
        ret(l_categoryHashMap)]).

    
jmethod('JcStoreThemeCategory', i, jm_toVector, [],
    [nop,
        local(l_categoryVector, sup(this, 'JcCategory', jm_toVector, [])),
        ret(l_categoryVector)]).

