% Generated Code Do Not Modify

jclass('JcAbXslHelper', 'JObject', [], [], ['instance' = null], 'org.allbinary.data.tree.dom', class).

jmethod('JcAbXslHelper', s, jclinit, [],
    [nop,
        set(sf('JcAbXslHelper', 'instance'), new('JcAbXslHelper', []))]).

jmethod('JcAbXslHelper', s, jnew, [],
    [ret(alloc('JcAbXslHelper', jinit_JcAbXslHelper, [], false))]).

jmethod('JcAbXslHelper', i, jinit_JcAbXslHelper, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcAbXslHelper', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAbXslHelper', 'instance'))]).

    
jmethod('JcAbXslHelper', i, jm_translate, [l_xslFile, l_xmlFile],
    [ret(overload(this, [jm_translate__1, jm_translate__2, jm_translate__3], [['L:JcAbFile', 'L:JcAbFile'], ['L:JcAbPath', 'L:JcAbPath'], ['T', 'T']], [l_xslFile, l_xmlFile]))]).

jmethod('JcAbXslHelper', i, jm_translate__1, [l_xslFile, l_xmlFile],
    [nop,
        ret(send(this, jm_translate, [send(l_xslFile, jm_getAbsolutePath, []), send(l_xmlFile, jm_getAbsolutePath, [])]))]).

    
jmethod('JcAbXslHelper', i, jm_translate__2, [l_xslPath, l_xmlPath],
    [nop,
        ret(send(this, jm_translate, [send(l_xslPath, jm_getPath, []), send(l_xmlPath, jm_getPath, [])]))]).

    
jmethod('JcAbXslHelper', i, jm_translate__3, [l_xsltFilePath, l_xmlFilePath],
    [nop,
        try([
            local(l_outputStream, new('JcByteArrayOutputStream', [])),
            ret(send(send(scall('JcXslHelper', jm_getInstance, []), jm_translate, [new('JcStreamSource', [l_xsltFilePath]), new('JcStreamSource', [l_xmlFilePath]), new('JcStreamResult', [l_outputStream])]), jm_toString, []))], [c(['JcException'], l_e, [
            throw(l_e)])], none)]).

