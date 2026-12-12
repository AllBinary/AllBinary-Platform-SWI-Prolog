% Generated Code Do Not Modify

jclass('JcCategoryFactoryInterface', 'JObject', [], [], [], 'org.allbinary.business.category', interface).

jmethod('JcCategoryFactoryInterface', s, jclinit, [],
    [nop]).

    
jmethod('JcCategoryFactoryInterface', i, jm_getRootInstance, [],
    [abstract('JcCategoryFactoryInterface.getRootInstance')]).

    
jmethod('JcCategoryFactoryInterface', i, jm_getRootInstance, [l_categoryPath],
    [abstract('JcCategoryFactoryInterface.getRootInstance')]).

    
jmethod('JcCategoryFactoryInterface', i, jm_getRootInstanceFromNode, [l_node],
    [abstract('JcCategoryFactoryInterface.getRootInstanceFromNode')]).

    
jmethod('JcCategoryFactoryInterface', i, jm_getInstance, [l_rootCategoryInterface, l_parentCategoryInterface, l_name],
    [ret(overload(this, [jm_getInstance__1, jm_getInstance__2, jm_getInstance__3], [['L:JcCategoryInterface', 'L:JcCategoryInterface', 'T'], ['L:JcCategoryInterface', 'L:JcCategoryInterface', 'L:JcNode'], ['L:JcCategoryInterface', 'L:JcCategoryInterface', 'L:JcHashMap']], [l_rootCategoryInterface, l_parentCategoryInterface, l_name]))]).

jmethod('JcCategoryFactoryInterface', i, jm_getInstance__1, [l_rootCategoryInterface, l_parentCategoryInterface, l_name],
    [abstract('JcCategoryFactoryInterface.getInstance')]).

    
jmethod('JcCategoryFactoryInterface', i, jm_getInstance__2, [l_rootCategoryInterface, l_parentCategoryInterface, l_node],
    [abstract('JcCategoryFactoryInterface.getInstance')]).

    
jmethod('JcCategoryFactoryInterface', i, jm_getInstance__3, [l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesHashMap],
    [abstract('JcCategoryFactoryInterface.getInstance')]).

