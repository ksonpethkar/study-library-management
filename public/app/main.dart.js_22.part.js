((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,B,C={
erD(d){return new C.Rs(d,null)},
Rs:function Rs(d,e){this.e=d
this.a=e},
bNT:function bNT(d,e){this.a=d
this.b=e},
bNS:function bNS(d){this.a=d},
bNR:function bNR(d,e,f){this.a=d
this.b=e
this.c=f},
bNP:function bNP(d){this.a=d},
bNQ:function bNQ(){},
bNN:function bNN(){},
bNO:function bNO(d){this.a=d}},D
J=c[1]
A=c[0]
B=c[2]
C=a.updateHolder(c[9],C)
D=c[86]
C.Rs.prototype={
kS(d,e){var x,w,v,u=null,t=e.W($.aD(),y.x),s=new C.bNT(this,d)
if(t==null||t.length===0){x=A.aJ(u,u,u,B.c0,u,u,s,u,u,u,u,u)
w=A.ar(d,B.Q,y.F)
w=w==null?u:w.gPH()
x=A.ct(A.df(u,u,u,!0,!0,u,u,1,u,u,u,!1,u,!1,u,u,x,u,!0,u,u,u,u,u,A.ic(B.a0,A.c(w==null?"Student History":w,u,u,u,u,u,u,u,u,u),B.cC),u,u,u,1,u,!0),u,B.VA,u,!1,u,u)}else{x=$.f
v=(x==null?$.f=$.H():x).C("[DEFAULT]")
A.C(v,$.a3(),!0)
x=A.h6(new C.bNR(this,s,t),u,A.a1(new A.G(v)).n("libraries").u(t).n("students").u(this.e).dT(),y.c)}return A.e3(!1,x,new C.bNS(s),y.E)}}
var z=a.updateTypes([])
C.bNT.prototype={
$0(){var x=this.b,w=A.a9(x).c
w===$&&A.b()
if(w.bX())A.a9(x).M(null)
else A.a9(x).aI("/admin/students/"+this.a.e,null)},
$S:0}
C.bNS.prototype={
$2(d,e){if(d)return
this.a.$0()},
$S:12}
C.bNR.prototype={
$2(d,e){var x,w,v,u,t,s,r,q,p,o,n,m,l,k=null,j={}
j.a=null
x=e.b
if(x!=null&&x.gaM()){w=x.F()
if(w==null)w=A.J(y.w,y.b)
v=A.J(y.w,y.b)
v.j(0,"id",x.gad())
v.B(0,w)
v=j.a=A.k6(v)
x=v}else x=k
v=A.aJ(k,k,k,B.c0,k,k,this.b,k,k,k,k,k)
u=x!=null
t=y.F
if(u){s=x.b
t=A.ar(d,B.Q,t)
t=t==null?k:t.gPH()
if(t==null)t="History"
t=s+" \u2014 "+t}else{t=A.ar(d,B.Q,t)
t=t==null?k:t.gPH()
if(t==null)t="Student History"}t=A.df(k,k,k,!0,!0,k,k,1,k,k,k,!1,k,!1,k,k,v,k,!0,k,k,k,k,k,A.ic(B.a0,A.c(t,k,k,k,k,k,k,k,k,k),B.cC),k,k,k,1,k,!0)
v=y.u
s=A.a([],v)
if(u){u=A.D(d).ax
r=u.RG
u=(r==null?u.k2:r).k(0.4)
r=A.i(14)
q=A.D(d).ax
p=q.to
if(p==null){p=q.D
q=p==null?q.k3:p}else q=p
q=A.Z(q.k(0.4),1)
x=A.c(x.b,k,1,B.R,k,k,B.e_,k,k,k)
p=A.a([],v)
o=j.a.fy
if(o!=null&&o.length!==0){o=B.Y.k(0.15)
n=A.i(4)
m=j.a.fy
m.toString
B.h.B(p,A.a([A.r(k,A.c(A.cO(k,k,m),k,k,k,k,k,B.wb,k,k,k),B.m,k,k,new A.u(o,k,k,n,k,k,B.p),k,k,k,k,B.oa,k,k,k),B.ao],v))}o=j.a.D
if(o!=null){n=A.D(d).ax
m=n.rx
p.push(A.c("ID: "+o,k,k,k,k,k,A.z(k,k,m==null?n.k3:m,k,k,k,k,k,k,k,k,11.5,k,k,k,k,k,!0,k,k,k,k,k,k,k,k),k,k,k))}s.push(A.r(k,A.q(A.a([new A.cv(new C.bNP(j),k),B.a7,A.F(A.y(A.a([x,B.aH,A.q(p,B.k,B.f,B.i,0,k,k)],v),B.x,k,B.f,B.i,0,B.n),1,k)],v),B.k,B.f,B.i,0,k,k),B.m,k,k,new A.u(u,k,q,r,k,k,B.p),k,k,k,B.C9,B.aL,k,k,k))}j=$.f
l=(j==null?$.f=$.H():j).C("[DEFAULT]")
A.C(l,$.a3(),!0)
s.push(A.F(A.h6(new C.bNQ(),k,A.a1(new A.G(l)).n("libraries").u(this.c).n("audit_log").b4(0,"studentId",this.a.e).bY(50).dT(),y.v),1,k))
return A.ct(t,k,A.y(s,B.k,k,B.f,B.i,0,B.n),k,!1,k,k)},
$S:2027}
C.bNP.prototype={
$1(d){var x,w=null,v=this.a,u=v.a,t=A.f4(u==null?w:u.cy,160,160)
v=v.a
x=v==null?w:v.b
if(x==null)x=""
v=A.D(d).ax.b.k(0.15)
if(t==null){u=x.length!==0?x[0].toUpperCase():"S"
u=A.c(u,w,w,w,w,w,A.z(w,w,A.D(d).ax.b,w,w,w,w,w,w,w,w,18,w,w,B.w,w,w,!0,w,w,w,w,w,w,w,w),w,w,w)}else u=w
return A.dm(v,t,u,w,w,24)},
$S:208}
C.bNQ.prototype={
$2(d,e){var x,w=null,v=e.c
if(v!=null)return A.aF(A.c(A.dU(v,w),w,w,w,w,w,w,B.af,w,w),w,w)
if(e.a===B.fj)return B.bm
v=e.b
v=v==null?w:v.ga3()
if(v==null)v=[]
x=A.W(v,y.b)
B.h.dd(x,new C.bNN())
v=x.length
if(v===0)return D.aDZ
return A.nG(w,new C.bNO(x),v,w,w,w,!1)},
$S:265}
C.bNN.prototype={
$2(d,e){var x,w,v=null,u="timestamp",t="createdAt",s=y.A,r=s.a(d.F()),q=s.a(e.F())
s=r==null
x=s?v:r.h(0,u)
if(x==null)x=s?v:r.h(0,t)
s=q==null
w=s?v:q.h(0,u)
if(w==null)w=s?v:q.h(0,t)
if(x instanceof A.dz&&w instanceof A.dz)return w.bd(0,x)
return 0},
$S:254}
C.bNO.prototype={
$2(d,e){var x,w,v,u=null,t=y.y.a(this.a[e].F()),s=t.h(0,"action"),r=s==null?t.h(0,"type"):s
if(r==null)r="Unknown Action"
s=t.h(0,"description")
if(s==null){s=t.h(0,"details")
s=s==null?u:J.B(s)
x=s}else x=s
if(x==null)x="No description"
w=t.h(0,"timestamp")
if(w==null)w=t.h(0,"createdAt")
if(w instanceof A.dz)v=A.aC("dd MMM yyyy, hh:mm a",u).a2(A.eQ(w.gbh()))
else v=w!=null?J.B(w):""
s=A.c(J.B(r).toUpperCase(),u,u,u,u,u,B.bL,u,u,u)
return A.c0(!1,u,u,u,!0,u,u,u,!0,u,u,B.a1i,u,u,u,u,u,!1,u,u,u,u,u,A.c(x,u,u,u,u,u,u,u,u,u),u,u,s,u,A.c(v,u,u,u,u,u,B.eb,u,u,u),u)},
$S:102};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(C.Rs,A.Gi)
x(C.bNT,A.ju)
w(A.jv,[C.bNS,C.bNR,C.bNQ,C.bNN,C.bNO])
x(C.bNP,A.iv)})()
A.k9(b.typeUniverse,JSON.parse('{"Rs":{"aj":[],"v":[]}}'))
var y=(function rtii(){var x=A.av
return{F:x("i7"),c:x("ei<a8<e,@>>"),u:x("a4<v>"),y:x("a8<e,@>"),E:x("a0"),v:x("cS<a0?>"),w:x("e"),b:x("@"),A:x("a8<e,@>?"),x:x("e?")}})();(function constants(){var x=a.makeConstList
D.aOS=new A.ai(48,48,48,48)
D.b3S=new A.A(B.hq,64,B.aQ,null,null,null)
D.de7=new A.h("No history yet",null,B.d7,null,null,null,null,null,null,null,null)
D.dt8=new A.h("Activity will appear here as changes are made.",null,B.jO,B.af,null,null,null,null,null,null,null)
D.co2=x([D.b3S,B.S,D.de7,B.M,D.dt8],y.u)
D.aIH=new A.eP(B.ap,B.f,B.C,B.k,null,B.n,null,0,D.co2,null)
D.cD0=new A.P(D.aOS,D.aIH,null)
D.aDZ=new A.dj(B.a0,null,null,D.cD0,null)})()};
(a=>{a["31e+tkpjG911boBH+Vs56o5mXQw="]=a.current})($__dart_deferred_initializers__);