% Generated Code Do Not Modify

jclass('JcCategoryComponent', 'JcCategoryView', ['JcTransformInterface'], [f_NO_TYPE = 0], [], 'org.allbinary.business.category', class).

jmethod('JcCategoryComponent', s, jclinit, [],
    [nop,
        do(scall('JcCategoryView', jclinit, []))]).

    
jmethod('JcCategoryComponent', s, jnew, [l_categoryInterface],
    [ret(alloc('JcCategoryComponent', jinit_JcCategoryComponent, [l_categoryInterface], false))]).

jmethod('JcCategoryComponent', i, jinit_JcCategoryComponent, [l_categoryInterface],
    [nop,
        do(nv(this, 'JcCategoryView', jinit_JcCategoryView, [l_categoryInterface])),
        set(fld(this, f_NO_TYPE), 0)]).

    
jmethod('JcCategoryComponent', i, jm_getTypeId, [],
    [nop,
        ret(fld(this, f_NO_TYPE))]).

    
jmethod('JcCategoryComponent', i, jm_getTransformDocumentInterface, [],
    [nop,
        ret(null)]).

    
jmethod('JcCategoryComponent', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(null)]).

    
jmethod('JcCategoryComponent', i, jm_setTransformDocumentInterface, [l_viewDocumentInterface],
    [nop]).

    
jmethod('JcCategoryComponent', i, jm_toXmlDoc, [],
    [nop,
        local(l_document, scall('JcDomDocumentHelper', jm_create, [])),
        do(send(l_document, jm_appendChild, [send(new('JcCategoryView', [send(this, jm_getCategoryInterface, [])]), jm_toXmlNode, [l_document])])),
        ret(l_document)]).

    
jmethod('JcCategoryComponent', i, jm_view, [],
    [nop,
        ret(null)]).

