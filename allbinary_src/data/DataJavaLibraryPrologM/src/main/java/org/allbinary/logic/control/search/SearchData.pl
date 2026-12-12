% Generated Code Do Not Modify

jclass('JcSearchData', 'JObject', [], [], ['TOTAL_NUMBER_PAGES' = null, 'TOTAL_NUMBER_ITEMS_ON_THIS_PAGE' = null, 'TOTAL_NUMBER_ITEMS' = null, 'DEFAULT_PAGE_LENGTH' = 0, 'GENERATESTATICPAGES' = null, 'SEARCHBYSUMMARY' = null, 'SEARCHBYDESCRIPTION' = null, 'SEARCHBYCATEGORY' = null, 'SEARCHCATEGORIES' = null, 'FILENAME' = null, 'COLUMNNAME' = null, 'COLUMNVALUE' = null, 'PARAMS' = null, 'LENGTH' = null, 'ORDER' = null, 'PAGE' = null, 'FIELDS' = null, 'FIELD' = null, 'SORTBY' = null, 'TYPE' = null, 'PAGE_INFO' = null, 'SEARCH' = null, 'MAKEPUBLIC' = null], 'org.allbinary.logic.control.search', class).

jmethod('JcSearchData', s, jclinit, [],
    [nop,
        set(sf('JcSearchData', 'TOTAL_NUMBER_PAGES'), "SEARCHDATA_TOTALNUMBEROFPAGES"),
        set(sf('JcSearchData', 'TOTAL_NUMBER_ITEMS_ON_THIS_PAGE'), "SEARCHDATA_TOTALNUMBEROFITEMSONTHISPAGE"),
        set(sf('JcSearchData', 'TOTAL_NUMBER_ITEMS'), "SEARCHDATA_TOTALNUMBEROFITEMS"),
        set(sf('JcSearchData', 'DEFAULT_PAGE_LENGTH'), 10),
        set(sf('JcSearchData', 'GENERATESTATICPAGES'), "Generate Static Pages"),
        set(sf('JcSearchData', 'SEARCHBYSUMMARY'), "Search By Summary"),
        set(sf('JcSearchData', 'SEARCHBYDESCRIPTION'), "Search By Description"),
        set(sf('JcSearchData', 'SEARCHBYCATEGORY'), "Search By Category"),
        set(sf('JcSearchData', 'SEARCHCATEGORIES'), "Search Categories"),
        set(sf('JcSearchData', 'FILENAME'), "SEARCHDATA_BASEFILENAME"),
        set(sf('JcSearchData', 'COLUMNNAME'), "COLUMN_NAME"),
        set(sf('JcSearchData', 'COLUMNVALUE'), "COLUMN_VALUE"),
        set(sf('JcSearchData', 'PARAMS'), "SEARCHDATA_PARAMS"),
        set(sf('JcSearchData', 'LENGTH'), "SEARCHDATA_LENGTH"),
        set(sf('JcSearchData', 'ORDER'), "SEARCHDATA_ORDER"),
        set(sf('JcSearchData', 'PAGE'), "SEARCHDATA_PAGE"),
        set(sf('JcSearchData', 'FIELDS'), "SEARCHDATA_FIELDS"),
        set(sf('JcSearchData', 'FIELD'), "SEARCHDATA_FIELD"),
        set(sf('JcSearchData', 'SORTBY'), "SEARCHDATA_SORTBY"),
        set(sf('JcSearchData', 'TYPE'), "SEARCHDATA_TYPE"),
        set(sf('JcSearchData', 'PAGE_INFO'), "pageInfo"),
        set(sf('JcSearchData', 'SEARCH'), "search"),
        set(sf('JcSearchData', 'MAKEPUBLIC'), "Make Public")]).

    
jmethod('JcSearchData', s, jnew, [],
    [ret(alloc('JcSearchData', jinit_JcSearchData, [], false))]).

jmethod('JcSearchData', i, jinit_JcSearchData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

