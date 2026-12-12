% Generated Code Do Not Modify

jclass('JcDirectoryDataModel', 'JObject', ['JcDomNodeInterface', 'JcTransformInterface'], [f_fileBasicArrayList = null, f_transformDocumentInterface = null, f_NO_TYPE = 0], [], 'org.allbinary.data.tree.dom', class).

jmethod('JcDirectoryDataModel', s, jclinit, [],
    [nop]).

    
jmethod('JcDirectoryDataModel', s, jnew, [l_file],
    [ret(alloc('JcDirectoryDataModel', jinit_JcDirectoryDataModel, [l_file], false))]).

jmethod('JcDirectoryDataModel', i, jinit_JcDirectoryDataModel, [l_file],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NO_TYPE), 0),
        set(fld(this, f_fileBasicArrayList), send(scall('JcDirectory', jm_getInstance, []), jm_search, [l_file])),
        set(fld(this, f_transformDocumentInterface), scall('JcTransformDocumentFactory', jm_getInstance, []))]).

    
jmethod('JcDirectoryDataModel', i, jm_getTypeId, [],
    [nop,
        ret(fld(this, f_NO_TYPE))]).

    
jmethod('JcDirectoryDataModel', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(null)]).

    
jmethod('JcDirectoryDataModel', i, jm_setTransformDocumentInterface, [l_transformDocumentInterface],
    [nop,
        set(fld(this, f_transformDocumentInterface), l_transformDocumentInterface)]).

    
jmethod('JcDirectoryDataModel', i, jm_getTransformDocumentInterface, [],
    [nop,
        ret(fld(this, f_transformDocumentInterface))]).

    
jmethod('JcDirectoryDataModel', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_dirNode, send(l_document, jm_createElement, ["dir"])),
        local(l_size, send(fld(this, f_fileBasicArrayList), jm_size, [])),
        local(l_nextFile, null),
        local(l_fileNode, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_nextFile, send(fld(this, f_fileBasicArrayList), jm_get, [l_index])),
            set(l_fileNode, send(new('JcFileDomDataModel', [l_nextFile]), jm_toXmlNode, [l_document])),
            do(send(l_dirNode, jm_appendChild, [l_fileNode]))]),
        ret(l_dirNode)]).

    
jmethod('JcDirectoryDataModel', i, jm_toXmlDoc, [],
    [nop,
        ret(send(send(this, jm_getTransformDocumentInterface, []), jm_getDoc, []))]).

    
jmethod('JcDirectoryDataModel', i, jm_view, [],
    [nop,
        local(l_node, send(this, jm_toXmlNode, [send(send(this, jm_getTransformDocumentInterface, []), jm_getDoc, [])])),
        do(send(send(send(this, jm_getTransformDocumentInterface, []), jm_getBaseNode, []), jm_appendChild, [l_node])),
        ret(scall('JcXmlDocumentHelper', jm_toString, [send(send(this, jm_getTransformDocumentInterface, []), jm_getDoc, [])]))]).

