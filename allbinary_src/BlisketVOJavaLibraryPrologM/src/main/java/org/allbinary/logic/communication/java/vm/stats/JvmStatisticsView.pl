% Generated Code Do Not Modify

jclass('JcJvmStatisticsView', 'JcJvmStatisticsMapping', ['JcDomNodeInterface'], [], [], 'org.allbinary.logic.communication.java.vm.stats', class).

jmethod('JcJvmStatisticsView', s, jclinit, [],
    [nop,
        do(scall('JcJvmStatisticsMapping', jclinit, []))]).

    
jmethod('JcJvmStatisticsView', s, jnew, [],
    [ret(alloc('JcJvmStatisticsView', jinit_JcJvmStatisticsView, [], false))]).

jmethod('JcJvmStatisticsView', i, jinit_JcJvmStatisticsView, [],
    [nop,
        do(nv(this, 'JcJvmStatisticsMapping', jinit_JcJvmStatisticsMapping, []))]).

    
jmethod('JcJvmStatisticsView', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_hashMap, send(this, jm_toHashMap, [])),
        local(l_node, scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcJvmStatisticsData', 'NAME'), l_hashMap])),
        ret(l_node)]).

