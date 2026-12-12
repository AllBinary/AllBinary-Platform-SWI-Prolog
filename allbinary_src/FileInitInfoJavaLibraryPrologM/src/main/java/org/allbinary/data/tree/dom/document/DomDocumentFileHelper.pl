% Generated Code Do Not Modify

jclass('JcDomDocumentFileHelper', 'JObject', [], [], [], 'org.allbinary.data.tree.dom.document', class).

jmethod('JcDomDocumentFileHelper', s, jclinit, [],
    [nop]).

    
jmethod('JcDomDocumentFileHelper', s, jnew, [],
    [ret(alloc('JcDomDocumentFileHelper', jinit_JcDomDocumentFileHelper, [], false))]).

jmethod('JcDomDocumentFileHelper', i, jinit_JcDomDocumentFileHelper, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcDomDocumentFileHelper', s, jm_createDocument, [l_xmlFile],
    [nop,
        try([
            ret(scall('JcDomDocumentHelper', jm_create, [scall('JcAbFileInputStream', jm_createFromAbFile, [l_xmlFile])]))], [c(['JcException'], l_e, [
            throw(l_e)])], none)]).

    
jmethod('JcDomDocumentFileHelper', s, jm_save, [l_file, l_document],
    [nop,
        local(l_dataOutputStream, null),
        try([
            local(l_copyTransformerFactory, scall('JcTransformerFactory', jm_newInstance, [])),
            local(l_copyTransformer, send(l_copyTransformerFactory, jm_newTransformer, [])),
            local(l_domSource, new('JcDOMSource', [l_document])),
            if(send(l_file, jm_isFile, []), [
                do(send(l_file, jm_delete, []))], []),
            do(send(l_file, jm_createNewFile, [])),
            set(l_dataOutputStream, send(scall('JcDataOutputStreamFactory', jm_getInstance, []), jm_getInstanceForAbFile, [l_file])),
            local(l_streamResult, new('JcStreamResult', [l_dataOutputStream])),
            do(send(l_copyTransformer, jm_transform, [l_domSource, l_streamResult])),
            do(send(l_dataOutputStream, jm_flush, []))], [c(['JcException'], l_e, [
            throw(l_e)])], [
            do(send(scall('JcStreamUtil', jm_getInstance, []), jm_close, [l_dataOutputStream]))])]).

