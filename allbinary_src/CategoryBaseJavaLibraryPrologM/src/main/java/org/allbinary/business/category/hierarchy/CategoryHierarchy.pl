% Generated Code Do Not Modify

jclass('JcCategoryHierarchy', 'JObject', ['JcCategoryHierarchyInterface'], [f_rootCategoryInterface = null, f_parentCategoryInterface = null, f_level = 0], [], 'org.allbinary.business.category.hierarchy', class).

jmethod('JcCategoryHierarchy', s, jclinit, [],
    [nop]).

    
jmethod('JcCategoryHierarchy', s, jnew, [l_rootCategoryInterface, l_parentCategoryInterface],
    [ret(alloc('JcCategoryHierarchy', jinit_JcCategoryHierarchy, [l_rootCategoryInterface, l_parentCategoryInterface], false))]).

jmethod('JcCategoryHierarchy', i, jinit_JcCategoryHierarchy, [l_rootCategoryInterface, l_parentCategoryInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_level), 0),
        do(send(this, jm_setRoot, [l_rootCategoryInterface])),
        do(send(this, jm_setParent, [l_parentCategoryInterface]))]).

    
jmethod('JcCategoryHierarchy', s, jnew, [l_rootCategoryInterface, l_parentCategoryInterface, l_level],
    [ret(alloc('JcCategoryHierarchy', jinit_JcCategoryHierarchy, [l_rootCategoryInterface, l_parentCategoryInterface, l_level], false))]).

jmethod('JcCategoryHierarchy', i, jinit_JcCategoryHierarchy, [l_rootCategoryInterface, l_parentCategoryInterface, l_level],
    [ret(overload(this, [jinit_JcCategoryHierarchy__1, jinit_JcCategoryHierarchy__2], [['L:JcCategoryInterface', 'L:JcCategoryInterface', 'I'], ['L:JcCategoryInterface', 'L:JcCategoryInterface', 'L:JcHashMap']], [l_rootCategoryInterface, l_parentCategoryInterface, l_level]))]).

jmethod('JcCategoryHierarchy', i, jinit_JcCategoryHierarchy__1, [l_rootCategoryInterface, l_parentCategoryInterface, l_level],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_level), l_level),
        do(send(this, jm_setRoot, [l_rootCategoryInterface])),
        do(send(this, jm_setParent, [l_parentCategoryInterface]))]).

    
jmethod('JcCategoryHierarchy', i, jinit_JcCategoryHierarchy__2, [l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesHashMap],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        local(l_levelString, send(scall('JcStringUtil', jm_getInstance, []), jm_getNonNull, [send(l_categoryPropertiesHashMap, jm_get, [fld(scall('JcCategoryData', jm_getInstance, []), f_LEVEL)])])),
        set(fld(this, f_level), send(scall('JcInteger', jm_valueOf, [l_levelString]), jm_intValue, [])),
        do(send(this, jm_setRoot, [l_rootCategoryInterface])),
        do(send(this, jm_setParent, [l_parentCategoryInterface]))]).

    
jmethod('JcCategoryHierarchy', i, jm_getLevel, [],
    [nop,
        ret(fld(this, f_level))]).

    
jmethod('JcCategoryHierarchy', i, jm_getLevelString, [],
    [nop,
        ret(str(fld(this, f_level)))]).

    
jmethod('JcCategoryHierarchy', i, jm_setLevel, [l_level],
    [nop,
        set(fld(this, f_level), l_level)]).

    
jmethod('JcCategoryHierarchy', i, jm_setParent, [l_categoryInterface],
    [nop,
        set(fld(this, f_parentCategoryInterface), l_categoryInterface)]).

    
jmethod('JcCategoryHierarchy', i, jm_setRoot, [l_categoryInterface],
    [nop,
        set(fld(this, f_rootCategoryInterface), l_categoryInterface)]).

    
jmethod('JcCategoryHierarchy', i, jm_getRoot, [],
    [nop,
        ret(fld(this, f_rootCategoryInterface))]).

    
jmethod('JcCategoryHierarchy', i, jm_getParent, [],
    [nop,
        ret(fld(this, f_parentCategoryInterface))]).

