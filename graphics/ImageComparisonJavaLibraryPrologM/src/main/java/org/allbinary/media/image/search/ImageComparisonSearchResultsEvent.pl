% Generated Code Do Not Modify

jclass('JcImageComparisonSearchResultsEvent', 'JcAllBinaryEventObject', [], [f_imageComparisonSearch = null], [], 'org.allbinary.media.image.search', class).

jmethod('JcImageComparisonSearchResultsEvent', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryEventObject', jclinit, []))]).

    
jmethod('JcImageComparisonSearchResultsEvent', s, jnew, [l_anyType, l_imageComparisonSearch],
    [ret(alloc('JcImageComparisonSearchResultsEvent', jinit_JcImageComparisonSearchResultsEvent, [l_anyType, l_imageComparisonSearch], false))]).

jmethod('JcImageComparisonSearchResultsEvent', i, jinit_JcImageComparisonSearchResultsEvent, [l_anyType, l_imageComparisonSearch],
    [nop,
        do(nv(this, 'JcAllBinaryEventObject', jinit_JcAllBinaryEventObject, [l_anyType])),
        do(send(this, jm_setImageComparisonSearch, [l_imageComparisonSearch]))]).

    
jmethod('JcImageComparisonSearchResultsEvent', i, jm_getImageComparisonSearch, [],
    [nop,
        ret(fld(this, f_imageComparisonSearch))]).

    
jmethod('JcImageComparisonSearchResultsEvent', i, jm_setImageComparisonSearch, [l_imageComparisonSearch],
    [nop,
        set(fld(this, f_imageComparisonSearch), l_imageComparisonSearch)]).

