% Generated Code Do Not Modify

jclass('JcAbSqlTablePresentation', 'JcAbSqlBasic', [], [], [], 'org.allbinary.logic.communication.sql', class).

jmethod('JcAbSqlTablePresentation', s, jclinit, [],
    [nop,
        do(scall('JcAbSqlBasic', jclinit, []))]).

    
jmethod('JcAbSqlTablePresentation', s, jnew, [l_databaseConnectionInfoInterface],
    [ret(alloc('JcAbSqlTablePresentation', jinit_JcAbSqlTablePresentation, [l_databaseConnectionInfoInterface], false))]).

jmethod('JcAbSqlTablePresentation', i, jinit_JcAbSqlTablePresentation, [l_databaseConnectionInfoInterface],
    [nop,
        do(nv(this, 'JcAbSqlBasic', jinit_JcAbSqlBasic, [l_databaseConnectionInfoInterface]))]).

