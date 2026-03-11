A namespace-scoped support identity exists already.

Determine why the identity cannot read pod information in namespace `payments`.

You may use commands such as:

`kubectl auth can-i --as system:serviceaccount:payments:app-support list pods -n payments`{{exec}}
