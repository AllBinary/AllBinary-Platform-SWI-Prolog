% Generated Code Do Not Modify

jclass('JcCategoryData', 'JObject', [], [f_PARENT = null, f_NAME = null, f_PATH = null, f_LABEL = null, f_VIEW = null, f_LEVEL = null, f_REQUEST = null, f_ROOTCATEGORY = null, f_UNCRYPTED_EXTENSION = null, f_ENCRYPTED_EXTENSION = null], ['instance' = null], 'org.allbinary.business.category', class).

jmethod('JcCategoryData', s, jclinit, [],
    [nop,
        set(sf('JcCategoryData', 'instance'), new('JcCategoryData', []))]).

    
jmethod('JcCategoryData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcCategoryData', 'instance'))]).

    
jmethod('JcCategoryData', s, jnew, [],
    [ret(alloc('JcCategoryData', jinit_JcCategoryData, [], false))]).

jmethod('JcCategoryData', i, jinit_JcCategoryData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_PARENT), "CATEGORY_PARENT"),
        set(fld(this, f_NAME), "CATEGORY_NAME"),
        set(fld(this, f_PATH), "CATEGORY_PATH"),
        set(fld(this, f_LABEL), "CATEGORY_LABEL"),
        set(fld(this, f_VIEW), "CATEGORY_VIEW_CATEGORY"),
        set(fld(this, f_LEVEL), "CATEGORY_LEVEL"),
        set(fld(this, f_REQUEST), "request"),
        set(fld(this, f_ROOTCATEGORY), "Category"),
        set(fld(this, f_UNCRYPTED_EXTENSION), fld(scall('JcCommonDataFileStrings', jm_getInstance, []), f_UNCRYPTED_EXTENSION)),
        set(fld(this, f_ENCRYPTED_EXTENSION), fld(scall('JcCommonDataFileStrings', jm_getInstance, []), f_ENCRYPTED_EXTENSION))]).

