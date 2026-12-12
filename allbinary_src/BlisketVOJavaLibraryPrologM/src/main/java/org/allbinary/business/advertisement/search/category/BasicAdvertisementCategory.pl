% Generated Code Do Not Modify

jclass('JcBasicAdvertisementCategory', 'JObject', ['JcAdvertisementCategoryInterface'], [f_categoryId = null], [], 'org.allbinary.business.advertisement.search.category', class).

jmethod('JcBasicAdvertisementCategory', s, jclinit, [],
    [nop]).

    
jmethod('JcBasicAdvertisementCategory', s, jnew, [l_categoryId],
    [ret(alloc('JcBasicAdvertisementCategory', jinit_JcBasicAdvertisementCategory, [l_categoryId], false))]).

jmethod('JcBasicAdvertisementCategory', i, jinit_JcBasicAdvertisementCategory, [l_categoryId],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_categoryId), l_categoryId)]).

    
jmethod('JcBasicAdvertisementCategory', i, jm_toString, [],
    [nop,
        ret(fld(this, f_categoryId))]).

