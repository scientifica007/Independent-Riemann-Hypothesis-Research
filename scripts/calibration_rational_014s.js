// 014S: exact integer outward interval arithmetic; no floating point evaluation of coefficients.
// Run: node scripts/calibration_rational_014s.js > certificate.json
function rationalCheck(){
  const D=10n**30n, k=221, N=128;
  const fail=m=>{throw Error(m)};
  const floor=(x,y)=>{if(y<=0n)fail("denominator");let q=x/y;return x<0n&&x%y!==0n?q-1n:q};
  const ceil=(x,y)=>-floor(-x,y);
  const min=a=>a.reduce((x,y)=>x<y?x:y), max=a=>a.reduce((x,y)=>x>y?x:y);
  const abs=x=>x<0n?-x:x;
  const Q=(n,d=1n)=>[floor(BigInt(n)*D,BigInt(d)),ceil(BigInt(n)*D,BigInt(d))];
  const add=(a,b)=>[a[0]+b[0],a[1]+b[1]], neg=a=>[-a[1],-a[0]], sub=(a,b)=>add(a,neg(b));
  const mul=(a,b)=>{let v=[a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]];return [floor(min(v),D),ceil(max(v),D)]};
  const div=(a,b)=>{if(b[0]<=0n)fail("nonpositive divisor");let l=[],h=[];for(let x of a)for(let y of b){l.push(floor(x*D,y));h.push(ceil(x*D,y))}return [min(l),max(h)]};
  const widen=(a,e)=>[a[0]-e,a[1]+e], mid=a=>{let m=floor(a[0]+a[1],2n);return [m,m]}, mag=a=>max(a.map(abs));
  const C=(r=Q(0),i=Q(0))=>[r,i], ca=(a,b)=>[add(a[0],b[0]),add(a[1],b[1])], cn=a=>[neg(a[0]),neg(a[1])], cs=(a,b)=>ca(a,cn(b));
  const cm=(a,b)=>[sub(mul(a[0],b[0]),mul(a[1],b[1])),add(mul(a[0],b[1]),mul(a[1],b[0]))];
  const scale=(a,b)=>[mul(a[0],b),mul(a[1],b)], cd=(a,b)=>{let d=add(mul(b[0],b[0]),mul(b[1],b[1]));let c=cm(a,[b[0],neg(b[1])]);return [div(c[0],d),div(c[1],d)]};
  const cmid=a=>a.map(mid), cmag=a=>mag(a[0])+mag(a[1]);
  const one=C(Q(1)), zero=C(), R=Q(37,50), s=C(Q(5,4),Q(14));
  // log(v) = 2 sum_{j=0}^{31} x^(2j+1)/(2j+1) + tail, x=(v-1)/(v+1).
  // For 1<=v<=2, 0<=tail<=3/3^65.
  function logUnit(v){const x=div(sub(v,Q(1)),add(v,Q(1)));if(x[0]<0n||x[1]>ceil(D,3n))fail("log range");let p=x, sum=Q(0), x2=mul(x,x);for(let j=0;j<32;j++){sum=add(sum,div(p,Q(2*j+1)));p=mul(p,x2)}sum=mul(Q(2),sum);return [sum[0],sum[1]+ceil(3n*D,3n**65n)]}
  const ln2=logUnit(Q(2));
  function logInt(n){let m=0,h=1;while(h*2<=n){h*=2;m++}return add(mul(Q(m),ln2),logUnit(Q(n,h)))}
  let fact=1n;for(let j=1n;j<=41n;j++)fact*=j;
  function expSmall(z){const v=scale(z,Q(1,128));if(cmag(v)>D)fail("exp range");let p=one,sum=one;for(let j=1;j<=40;j++){p=scale(cm(p,v),Q(1,j));sum=ca(sum,p)}let e=ceil(3n*D,fact);sum=sum.map(x=>widen(x,e));for(let i=0;i<7;i++)sum=cm(sum,sum);return sum}
  function dirichlet(n){const l=logInt(n), e=[expSmall(scale(cn(s),l))], f=neg(mul(R,l));for(let j=1;j<k;j++)e.push(scale(e[j-1],mul(f,Q(1,j))));return e}
  const z=Array.from({length:k},()=>zero);
  for(let n=1;n<N;n++){const e=dirichlet(n);for(let j=0;j<k;j++)z[j]=ca(z[j],e[j])}
  const e=dirichlet(N), u=[];
  for(let j=0;j<k;j++){u.push(cd(cs(scale(e[j],Q(N)),j?scale(u[j-1],R):zero),cs(s,one)));z[j]=ca(z[j],ca(u[j],scale(e[j],Q(1,2))))}
  let p=[one];
  for(let i=0;i<5;i++){let v=ca(s,C(Q(i)));p=Array.from({length:p.length+1},(_,j)=>ca(j<p.length?cm(p[j],v):zero,j?scale(p[j-1],R):zero));if([0,2,4].includes(i)){let den=([12n,720n,30240n][i/2])*BigInt(N)**BigInt(i+1), c=Q(i===2?-1:1,den);for(let j=0;j<k;j++){let sum=zero;for(let h=0;h<=Math.min(j,p.length-1);h++)sum=ca(sum,cm(p[h],e[j-h]));z[j]=ca(z[j],scale(sum,c))}}}
  const a=z.map(cmid);let delta=0n;for(let j=0;j<k;j++)delta=max([delta,cmag(cs(z[j],a[j]))]);
  const b=[cmid(cd(one,a[0]))];
  for(let j=1;j<k;j++){let sum=zero;for(let i=1;i<=j;i++)sum=ca(sum,cm(a[i],b[j-i]));b.push(cmid(cd(cn(sum),a[0])))}
  let U=0n,M=0n,eps=0n,L=0n;for(let j=0;j<k;j++){const v=cmag(b[j]);U+=v;M=max([M,v]);let sum=zero;for(let i=0;i<=j;i++)sum=ca(sum,cm(a[i],b[j-i]));const res=cmag(cs(j===0?one:zero,sum));eps=max([eps,res]);L+=res}
  if(delta>D/10n**9n||eps>D/10n**8n||U>100n*D||M>100n*D)fail("certificate bounds");
  // Exact rational budget using U<=100, delta<=1e-9, eps<=1e-8, M<=100.
  const ell=Q(BigInt(k)*10n+BigInt(k)**2n*100n,10n**9n);
  const E=Q(1,10n**6n), B=Q(49), tail=Q(1,100000);
  if(35n**221n*100000n>=37n**221n)fail("tail bound");
  if(21n**6n*10n**6n>=151200n*128n**5n)fail("E bound");
  const H=add(add(mul(E,Q(100)),ell),mul(tail,add(add(Q(1),mul(B,Q(100))),ell)));
  if(H[1]>=D)fail("final budget");
  const repr=x=>x.map(v=>v[0].toString());
  return {scale:D.toString(),N,k,t:14,q:["35","37"],a:a.map(repr),b:b.map(repr),boundsScaled:{maxCoefficientError:delta.toString(),sumInverseL1:U.toString(),maxInverseL1:M.toString(),maxApproxResidualL1:eps.toString(),sumApproxResidualL1:L.toString(),finalCoarseBudgetUpper:H[1].toString()},coarse:{delta:"1/1000000000",eps:"1/100000000",U:"100",M:"100",E:"1/1000000",B:"49",tail:"1/100000"},status:"PASS"};
}
console.log(JSON.stringify(rationalCheck(),null,2));
