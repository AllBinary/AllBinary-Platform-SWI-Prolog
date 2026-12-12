% Generated Code Do Not Modify

jclass('JcFileDomDataModel', 'JObject', ['JcDomNodeInterface'], [f_file = null], [], 'org.allbinary.data.tree.dom', class).

jmethod('JcFileDomDataModel', s, jclinit, [],
    [nop]).

    
jmethod('JcFileDomDataModel', s, jnew, [l_file],
    [ret(alloc('JcFileDomDataModel', jinit_JcFileDomDataModel, [l_file], false))]).

jmethod('JcFileDomDataModel', i, jinit_JcFileDomDataModel, [l_file],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_file), l_file)]).

    
jmethod('JcFileDomDataModel', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_tableMappingInterface, new('JcFileTableMapping', [fld(this, f_file)])),
        local(l_hashMap, send(l_tableMappingInterface, jm_toHashMap, [])),
        ret(scall('JcModDomHelper', jm_createNodeWithValueNodes, [l_document, "file", l_hashMap]))]).

