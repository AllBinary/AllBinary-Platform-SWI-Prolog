% Generated Code Do Not Modify

jclass('JcJListSwingWorker', 'JcSwingWorker', [], [f_jList = null, f_listModel = null], [], 'org.allbinary.gui.swing.workers', class).

jmethod('JcJListSwingWorker', s, jclinit, [],
    [nop,
        do(scall('JcSwingWorker', jclinit, []))]).

    
jmethod('JcJListSwingWorker', s, jnew, [l_jList, l_listModel],
    [ret(alloc('JcJListSwingWorker', jinit_JcJListSwingWorker, [l_jList, l_listModel], false))]).

jmethod('JcJListSwingWorker', i, jinit_JcJListSwingWorker, [l_jList, l_listModel],
    [nop,
        do(nv(this, 'JcSwingWorker', jinit_JcSwingWorker, [])),
        do(send(this, jm_setJList, [l_jList])),
        do(send(this, jm_setListModel, [l_listModel]))]).

    
jmethod('JcJListSwingWorker', i, jm_doInBackground, [],
    [nop,
        ret(null)]).

    
jmethod('JcJListSwingWorker', i, jm_done, [],
    [nop,
        do(send(send(this, jm_getJList, []), jm_setModel, [send(this, jm_getListModel, [])]))]).

    
jmethod('JcJListSwingWorker', i, jm_getJList, [],
    [nop,
        ret(fld(this, f_jList))]).

    
jmethod('JcJListSwingWorker', i, jm_setJList, [l_jList],
    [nop,
        set(fld(this, f_jList), l_jList)]).

    
jmethod('JcJListSwingWorker', i, jm_getListModel, [],
    [nop,
        ret(fld(this, f_listModel))]).

    
jmethod('JcJListSwingWorker', i, jm_setListModel, [l_listModel],
    [nop,
        set(fld(this, f_listModel), l_listModel)]).

