% Generated Code Do Not Modify

jclass('JcAbFileUpload', 'JcFileUpload', [], [], [], 'org.allbinary.logic.communication.http.file.upload', class).

jmethod('JcAbFileUpload', s, jclinit, [],
    [nop,
        do(scall('JcFileUpload', jclinit, []))]).

    
jmethod('JcAbFileUpload', s, jnew, [l_fileItemFactory],
    [ret(alloc('JcAbFileUpload', jinit_JcAbFileUpload, [l_fileItemFactory], false))]).

jmethod('JcAbFileUpload', i, jinit_JcAbFileUpload, [l_fileItemFactory],
    [nop,
        do(nv(this, 'JcFileUpload', jinit_JcFileUpload, [l_fileItemFactory]))]).

    
jmethod('JcAbFileUpload', i, jm_getItemIterator, [l_request],
    [nop,
        ret(sup(this, 'JcFileUpload', jm_getItemIterator, [new('JcServletRequestContext', [l_request])]))]).

