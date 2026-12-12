% Generated Code Do Not Modify

jclass('JcCryptFileWriter', 'JObject', [], [], [], 'org.allbinary.logic.control.crypt.file', class).

jmethod('JcCryptFileWriter', s, jclinit, [],
    [nop]).

    
jmethod('JcCryptFileWriter', s, jnew, [l_decryptedExtension, l_encryptedExtension],
    [ret(alloc('JcCryptFileWriter', jinit_JcCryptFileWriter, [l_decryptedExtension, l_encryptedExtension], false))]).

jmethod('JcCryptFileWriter', i, jinit_JcCryptFileWriter, [l_decryptedExtension, l_encryptedExtension],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcCryptFileWriter', i, jm_write, [l_fileAbPath, l_document],
    [nop]).

