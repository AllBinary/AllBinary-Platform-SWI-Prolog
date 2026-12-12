% Generated Code Do Not Modify

jclass('JcScrollSelectionFormNoneFactory', 'JObject', [], [], [], 'org.allbinary.graphics.form', class).

jmethod('JcScrollSelectionFormNoneFactory', s, jclinit, [],
    [nop]).

jmethod('JcScrollSelectionFormNoneFactory', s, jnew, [],
    [ret(alloc('JcScrollSelectionFormNoneFactory', jinit_JcScrollSelectionFormNoneFactory, [], false))]).

jmethod('JcScrollSelectionFormNoneFactory', i, jinit_JcScrollSelectionFormNoneFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcScrollSelectionFormNoneFactory', s, jm_getInstance, [],
    [nop,
        ret(scall('JcScrollSelectionForm', jm_getNullScrollSelectionFormHorizontal, []))]).

