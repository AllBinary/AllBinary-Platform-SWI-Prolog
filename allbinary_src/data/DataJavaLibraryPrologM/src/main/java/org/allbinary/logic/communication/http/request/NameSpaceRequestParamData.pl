% Generated Code Do Not Modify

jclass('JcNameSpaceRequestParamData', 'JObject', [], [], ['NAME' = null, 'VALUE' = null, 'PROPERTIES' = null, 'SEP' = null, 'PROPERTIESSEPARATOR' = null, 'DOCUMENT' = null], 'org.allbinary.logic.communication.http.request', class).

jmethod('JcNameSpaceRequestParamData', s, jclinit, [],
    [nop,
        set(sf('JcNameSpaceRequestParamData', 'NAME'), "NAMESPACE_REQUESTDATA_NAME"),
        set(sf('JcNameSpaceRequestParamData', 'VALUE'), "INPUT_VALUE"),
        set(sf('JcNameSpaceRequestParamData', 'PROPERTIES'), "_PROPERTIES_"),
        set(sf('JcNameSpaceRequestParamData', 'SEP'), "_DOT_"),
        set(sf('JcNameSpaceRequestParamData', 'PROPERTIESSEPARATOR'), "_PROPDOT_"),
        set(sf('JcNameSpaceRequestParamData', 'DOCUMENT'), "NAMESPACE_REQUESTDATA_DOCUMENT")]).

    
jmethod('JcNameSpaceRequestParamData', s, jnew, [],
    [ret(alloc('JcNameSpaceRequestParamData', jinit_JcNameSpaceRequestParamData, [], false))]).

jmethod('JcNameSpaceRequestParamData', i, jinit_JcNameSpaceRequestParamData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

