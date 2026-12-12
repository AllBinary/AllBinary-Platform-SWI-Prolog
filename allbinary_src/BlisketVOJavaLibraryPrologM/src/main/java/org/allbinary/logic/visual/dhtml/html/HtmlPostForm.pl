% Generated Code Do Not Modify

jclass('JcHtmlPostForm', 'JcHtmlForm', [], [], [], 'org.allbinary.logic.visual.dhtml.html', class).

jmethod('JcHtmlPostForm', s, jclinit, [],
    [nop,
        do(scall('JcHtmlForm', jclinit, []))]).

    
jmethod('JcHtmlPostForm', s, jnew, [l_action],
    [ret(alloc('JcHtmlPostForm', jinit_JcHtmlPostForm, [l_action], false))]).

jmethod('JcHtmlPostForm', i, jinit_JcHtmlPostForm, [l_action],
    [nop,
        do(nv(this, 'JcHtmlForm', jinit_JcHtmlForm, [l_action])),
        do(send(this, jm_setPost, []))]).

