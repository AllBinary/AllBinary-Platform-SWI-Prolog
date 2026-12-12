% Generated Code Do Not Modify

jclass('JcDiveAndDirectionalTrackingAICompositeVisitorFactory', 'JObject', [], [], [], 'org.allbinary.game.ag.ai', class).

jmethod('JcDiveAndDirectionalTrackingAICompositeVisitorFactory', s, jclinit, [],
    [nop]).

jmethod('JcDiveAndDirectionalTrackingAICompositeVisitorFactory', s, jnew, [],
    [ret(alloc('JcDiveAndDirectionalTrackingAICompositeVisitorFactory', jinit_JcDiveAndDirectionalTrackingAICompositeVisitorFactory, [], false))]).

jmethod('JcDiveAndDirectionalTrackingAICompositeVisitorFactory', i, jinit_JcDiveAndDirectionalTrackingAICompositeVisitorFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcDiveAndDirectionalTrackingAICompositeVisitorFactory', i, jm_getInstance, [l_diveBombAI],
    [nop,
        ret(scall('JcVisitor', jm_getInstance, []))]).

