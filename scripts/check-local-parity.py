"""Exact integer check at half-integer points in the first local window."""
for M in (10,100,1000,10000):
    N=3*M
    mu=[1]*(N+1)
    mu[0]=0
    prime=[True]*(N+1)
    prime[0]=prime[1]=False
    for p in range(2,N+1):
        if prime[p]:
            for j in range(p,N+1,p):
                mu[j]*=-1
                if j!=p:
                    prime[j]=False
            for j in range(p*p,N+1,p*p):
                mu[j]=0
    A=[0]*(N+1)
    for j in range(1,N+1):
        A[j]=A[j-1]+mu[j]
    diff=[0]*(N+1)
    for d in range(1,M+1):
        if mu[d]:
            for j in range(d,N+1,d):
                diff[j]+=mu[d]*(1 if (j//d)%2 else -1)
    v=peak=anchor=0
    for j in range(N+1):
        v+=diff[j]
        if j==2*M:
            anchor=v
        if j>=2*M:
            assert v==-1-A[j]+A[j//2]
            peak=max(peak,abs(v-anchor))
    print(M,N-2*M+1,anchor,peak)
