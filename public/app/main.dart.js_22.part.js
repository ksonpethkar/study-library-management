((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,B,C={
eqH(d){return new C.Rp(d,null)},
Rp:function Rp(d,e){this.e=d
this.a=e},
bNL:function bNL(d,e){this.a=d
this.b=e},
bNK:function bNK(d){this.a=d},
bNJ:function bNJ(d,e,f){this.a=d
this.b=e
this.c=f},
bNH:function bNH(d){this.a=d},
bNI:function bNI(){},
bNF:function bNF(){},
bNG:function bNG(d){this.a=d}},D
J=c[1]
A=c[0]
B=c[2]
C=a.updateHolder(c[9],C)
D=c[86]
C.Rp.prototype={
kT(d,e){var x,w,v,u=null,t=e.W($.aD(),y.x),s=new C.bNL(this,d)
if(t==null||t.length===0){x=A.aL(u,u,u,B.c0,u,u,s,u,u,u,u,u)
w=A.as(d,B.Q,y.F)
w=w==null?u:w.gPB()
x=A.cs(A.dd(u,u,u,!0,!0,u,u,1,u,u,u,!1,u,!1,u,u,x,u,!0,u,u,u,u,u,A.ic(B.a0,A.c(w==null?"Student History":w,u,u,u,u,u,u,u,u,u),B.cC),u,u,u,1,u,!0),u,B.Vw,u,!1,u,u)}else{x=$.f
v=(x==null?$.f=$.J():x).C("[DEFAULT]")
A.C(v,$.a5(),!0)
x=A.h2(new C.bNJ(this,s,t),u,A.a1(new A.H(v)).n("libraries").u(t).n("students").u(this.e).dT(),y.c)}return A.e4(!1,x,new C.bNK(s),y.E)}}
var z=a.updateTypes([])
C.bNL.prototype={
$0(){var x=this.b,w=A.a8(x).c
w===$&&A.b()
if(w.bX())A.a8(x).M(null)
else A.a8(x).aI("/admin/students/"+this.a.e,null)},
$S:0}
C.bNK.prototype={
$2(d,e){if(d)return
this.a.$0()},
$S:12}
C.bNJ.prototype={
$2(d,e){var x,w,v,u,t,s,r,q,p,o,n,m,l,k=null,j={}
j.a=null
x=e.b
if(x!=null&&x.gaM()){w=x.F()
if(w==null)w=A.K(y.w,y.b)
v=A.K(y.w,y.b)
v.j(0,"id",x.gad())
v.B(0,w)
v=j.a=A.k4(v)
x=v}else x=k
v=A.aL(k,k,k,B.c0,k,k,this.b,k,k,k,k,k)
u=x!=null
t=y.F
if(u){s=x.b
t=A.as(d,B.Q,t)
t=t==null?k:t.gPB()
if(t==null)t="History"
t=s+" \u2014 "+t}else{t=A.as(d,B.Q,t)
t=t==null?k:t.gPB()
if(t==null)t="Student History"}t=A.dd(k,k,k,!0,!0,k,k,1,k,k,k,!1,k,!1,k,k,v,k,!0,k,k,k,k,k,A.ic(B.a0,A.c(t,k,k,k,k,k,k,k,k,k),B.cC),k,k,k,1,k,!0)
v=y.u
s=A.a([],v)
if(u){u=A.E(d).ax
r=u.RG
u=(r==null?u.k2:r).k(0.4)
r=A.i(14)
q=A.E(d).ax
p=q.to
if(p==null){p=q.D
q=p==null?q.k3:p}else q=p
q=A.a_(q.k(0.4),1)
x=A.c(x.b,k,1,B.R,k,k,B.e_,k,k,k)
p=A.a([],v)
o=j.a.fy
if(o!=null&&o.length!==0){o=B.Y.k(0.15)
n=A.i(4)
m=j.a.fy
m.toString
B.h.B(p,A.a([A.r(k,A.c(A.dq(k,k,m),k,k,k,k,k,B.w9,k,k,k),B.m,k,k,new A.u(o,k,k,n,k,k,B.p),k,k,k,k,B.o6,k,k,k),B.ao],v))}o=j.a.D
if(o!=null){n=A.E(d).ax
m=n.rx
p.push(A.c("ID: "+o,k,k,k,k,k,A.z(k,k,m==null?n.k3:m,k,k,k,k,k,k,k,k,11.5,k,k,k,k,k,!0,k,k,k,k,k,k,k,k),k,k,k))}s.push(A.r(k,A.q(A.a([new A.cA(new C.bNH(j),k),B.a7,A.F(A.y(A.a([x,B.aH,A.q(p,B.k,B.f,B.i,0,k,k)],v),B.x,k,B.f,B.i,0,B.n),1,k)],v),B.k,B.f,B.i,0,k,k),B.m,k,k,new A.u(u,k,q,r,k,k,B.p),k,k,k,B.C4,B.aK,k,k,k))}j=$.f
l=(j==null?$.f=$.J():j).C("[DEFAULT]")
A.C(l,$.a5(),!0)
s.push(A.F(A.h2(new C.bNI(),k,A.a1(new A.H(l)).n("libraries").u(this.c).n("audit_log").b3(0,"studentId",this.a.e).c_(50).dT(),y.v),1,k))
return A.cs(t,k,A.y(s,B.k,k,B.f,B.i,0,B.n),k,!1,k,k)},
$S:2025}
C.bNH.prototype={
$1(d){var x,w=null,v=this.a,u=v.a,t=A.f3(u==null?w:u.cy,160,160)
v=v.a
x=v==null?w:v.b
if(x==null)x=""
v=A.E(d).ax.b.k(0.15)
if(t==null){u=x.length!==0?x[0].toUpperCase():"S"
u=A.c(u,w,w,w,w,w,A.z(w,w,A.E(d).ax.b,w,w,w,w,w,w,w,w,18,w,w,B.w,w,w,!0,w,w,w,w,w,w,w,w),w,w,w)}else u=w
return A.dl(v,t,u,w,w,24)},
$S:196}
C.bNI.prototype={
$2(d,e){var x,w=null,v=e.c
if(v!=null)return A.aG(A.c(A.dZ(v,w),w,w,w,w,w,w,B.af,w,w),w,w)
if(e.a===B.f0)return B.bp
v=e.b
v=v==null?w:v.ga3()
if(v==null)v=[]
x=A.X(v,y.b)
B.h.dd(x,new C.bNF())
v=x.length
if(v===0)return D.aDV
return A.nG(w,new C.bNG(x),v,w,w,w,!1)},
$S:270}
C.bNF.prototype={
$2(d,e){var x,w,v=null,u="timestamp",t="createdAt",s=y.A,r=s.a(d.F()),q=s.a(e.F())
s=r==null
x=s?v:r.h(0,u)
if(x==null)x=s?v:r.h(0,t)
s=q==null
w=s?v:q.h(0,u)
if(w==null)w=s?v:q.h(0,t)
if(x instanceof A.dy&&w instanceof A.dy)return w.bd(0,x)
return 0},
$S:265}
C.bNG.prototype={
$2(d,e){var x,w,v,u=null,t=y.y.a(this.a[e].F()),s=t.h(0,"action"),r=s==null?t.h(0,"type"):s
if(r==null)r="Unknown Action"
s=t.h(0,"description")
if(s==null){s=t.h(0,"details")
s=s==null?u:J.B(s)
x=s}else x=s
if(x==null)x="No description"
w=t.h(0,"timestamp")
if(w==null)w=t.h(0,"createdAt")
if(w instanceof A.dy)v=A.aC("dd MMM yyyy, hh:mm a",u).a2(A.eQ(w.gbh()))
else v=w!=null?J.B(w):""
s=A.c(J.B(r).toUpperCase(),u,u,u,u,u,B.bJ,u,u,u)
return A.c0(!1,u,u,u,!0,u,u,u,!0,u,u,B.a1f,u,u,u,u,u,!1,u,u,u,u,u,A.c(x,u,u,u,u,u,u,u,u,u),u,u,s,u,A.c(v,u,u,u,u,u,B.e9,u,u,u),u)},
$S:102};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(C.Rp,A.Gf)
x(C.bNL,A.jt)
w(A.ju,[C.bNK,C.bNJ,C.bNI,C.bNF,C.bNG])
x(C.bNH,A.iD)})()
A.k7(b.typeUniverse,JSON.parse('{"Rp":{"aj":[],"v":[]}}'))
var y=(function rtii(){var x=A.av
return{F:x("i7"),c:x("ez<a9<e,@>>"),u:x("a3<v>"),y:x("a9<e,@>"),E:x("a0"),v:x("cN<a0?>"),w:x("e"),b:x("@"),A:x("a9<e,@>?"),x:x("e?")}})();(function constants(){var x=a.makeConstList
D.aOO=new A.ai(48,48,48,48)
D.b3M=new A.A(B.ho,64,B.aS,null,null,null)
D.ddZ=new A.h("No history yet",null,B.d6,null,null,null,null,null,null,null,null)
D.dsZ=new A.h("Activity will appear here as changes are made.",null,B.jK,B.af,null,null,null,null,null,null,null)
D.cnV=x([D.b3M,B.S,D.ddZ,B.M,D.dsZ],y.u)
D.aID=new A.eP(B.ap,B.f,B.C,B.k,null,B.n,null,0,D.cnV,null)
D.cCT=new A.P(D.aOO,D.aID,null)
D.aDV=new A.df(B.a0,null,null,D.cCT,null)})()};
(a=>{a["t8vurG37uEP50gvv9S4Q7mgVXEY="]=a.current})($__dart_deferred_initializers__);