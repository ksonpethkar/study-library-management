((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,B,C={
epX(d){return new C.Rj(d,null)},
Rj:function Rj(d,e){this.e=d
this.a=e},
bNy:function bNy(d,e){this.a=d
this.b=e},
bNx:function bNx(d){this.a=d},
bNw:function bNw(d,e,f){this.a=d
this.b=e
this.c=f},
bNu:function bNu(d){this.a=d},
bNv:function bNv(){},
bNs:function bNs(){},
bNt:function bNt(d){this.a=d}},D
J=c[1]
A=c[0]
B=c[2]
C=a.updateHolder(c[9],C)
D=c[85]
C.Rj.prototype={
kT(d,e){var x,w,v,u=null,t=e.W($.aD(),y.x),s=new C.bNy(this,d)
if(t==null||t.length===0){x=A.aM(u,u,u,B.c0,u,u,s,u,u,u,u,u)
w=A.ar(d,B.Q,y.F)
w=w==null?u:w.gPA()
x=A.cs(A.dc(u,u,u,!0,!0,u,u,1,u,u,u,!1,u,!1,u,u,x,u,!0,u,u,u,u,u,A.ib(B.a2,A.c(w==null?"Student History":w,u,u,u,u,u,u,u,u,u),B.cA),u,u,u,1,u,!0),u,B.Vp,u,!1,u,u)}else{x=$.f
v=(x==null?$.f=$.J():x).C("[DEFAULT]")
A.C(v,$.a5(),!0)
x=A.h2(new C.bNw(this,s,t),u,A.a1(new A.H(v)).n("libraries").u(t).n("students").u(this.e).dS(),y.c)}return A.e4(!1,x,new C.bNx(s),y.E)}}
var z=a.updateTypes([])
C.bNy.prototype={
$0(){var x=this.b,w=A.a9(x).c
w===$&&A.b()
if(w.bX())A.a9(x).M(null)
else A.a9(x).aI("/admin/students/"+this.a.e,null)},
$S:0}
C.bNx.prototype={
$2(d,e){if(d)return
this.a.$0()},
$S:12}
C.bNw.prototype={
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
v=A.aM(k,k,k,B.c0,k,k,this.b,k,k,k,k,k)
u=x!=null
t=y.F
if(u){s=x.b
t=A.ar(d,B.Q,t)
t=t==null?k:t.gPA()
if(t==null)t="History"
t=s+" \u2014 "+t}else{t=A.ar(d,B.Q,t)
t=t==null?k:t.gPA()
if(t==null)t="Student History"}t=A.dc(k,k,k,!0,!0,k,k,1,k,k,k,!1,k,!1,k,k,v,k,!0,k,k,k,k,k,A.ib(B.a2,A.c(t,k,k,k,k,k,k,k,k,k),B.cA),k,k,k,1,k,!0)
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
q=A.a_(q.k(0.4),1)
x=A.c(x.b,k,1,B.T,k,k,B.dZ,k,k,k)
p=A.a([],v)
o=j.a.fy
if(o!=null&&o.length!==0){o=B.Y.k(0.15)
n=A.i(4)
m=j.a.fy
m.toString
B.h.B(p,A.a([A.r(k,A.c(A.dq(k,k,m),k,k,k,k,k,B.w7,k,k,k),B.m,k,k,new A.u(o,k,k,n,k,k,B.p),k,k,k,k,B.o5,k,k,k),B.ao],v))}o=j.a.D
if(o!=null){n=A.D(d).ax
m=n.rx
p.push(A.c("ID: "+o,k,k,k,k,k,A.z(k,k,m==null?n.k3:m,k,k,k,k,k,k,k,k,11.5,k,k,k,k,k,!0,k,k,k,k,k,k,k,k),k,k,k))}s.push(A.r(k,A.q(A.a([new A.cD(new C.bNu(j),k),B.a7,A.F(A.y(A.a([x,B.aH,A.q(p,B.k,B.f,B.i,0,k,k)],v),B.x,k,B.f,B.i,0,B.n),1,k)],v),B.k,B.f,B.i,0,k,k),B.m,k,k,new A.u(u,k,q,r,k,k,B.p),k,k,k,B.C1,B.aK,k,k,k))}j=$.f
l=(j==null?$.f=$.J():j).C("[DEFAULT]")
A.C(l,$.a5(),!0)
s.push(A.F(A.h2(new C.bNv(),k,A.a1(new A.H(l)).n("libraries").u(this.c).n("audit_log").b1(0,"studentId",this.a.e).bZ(50).dS(),y.v),1,k))
return A.cs(t,k,A.y(s,B.k,k,B.f,B.i,0,B.n),k,!1,k,k)},
$S:2020}
C.bNu.prototype={
$1(d){var x,w=null,v=this.a,u=v.a,t=A.f3(u==null?w:u.cy,160,160)
v=v.a
x=v==null?w:v.b
if(x==null)x=""
v=A.D(d).ax.b.k(0.15)
if(t==null){u=x.length!==0?x[0].toUpperCase():"S"
u=A.c(u,w,w,w,w,w,A.z(w,w,A.D(d).ax.b,w,w,w,w,w,w,w,w,18,w,w,B.w,w,w,!0,w,w,w,w,w,w,w,w),w,w,w)}else u=w
return A.dh(v,t,u,w,w,24)},
$S:210}
C.bNv.prototype={
$2(d,e){var x,w=null,v=e.c
if(v!=null)return A.aG(A.c(A.e0(v,w),w,w,w,w,w,w,B.af,w,w),w,w)
if(e.a===B.f0)return B.bp
v=e.b
v=v==null?w:v.ga3()
if(v==null)v=[]
x=A.X(v,y.b)
B.h.dj(x,new C.bNs())
v=x.length
if(v===0)return D.aDP
return A.nG(w,new C.bNt(x),v,w,w,w,!1)},
$S:237}
C.bNs.prototype={
$2(d,e){var x,w,v=null,u="timestamp",t="createdAt",s=y.A,r=s.a(d.F()),q=s.a(e.F())
s=r==null
x=s?v:r.h(0,u)
if(x==null)x=s?v:r.h(0,t)
s=q==null
w=s?v:q.h(0,u)
if(w==null)w=s?v:q.h(0,t)
if(x instanceof A.dx&&w instanceof A.dx)return w.bd(0,x)
return 0},
$S:266}
C.bNt.prototype={
$2(d,e){var x,w,v,u=null,t=y.y.a(this.a[e].F()),s=t.h(0,"action"),r=s==null?t.h(0,"type"):s
if(r==null)r="Unknown Action"
s=t.h(0,"description")
if(s==null){s=t.h(0,"details")
s=s==null?u:J.B(s)
x=s}else x=s
if(x==null)x="No description"
w=t.h(0,"timestamp")
if(w==null)w=t.h(0,"createdAt")
if(w instanceof A.dx)v=A.aC("dd MMM yyyy, hh:mm a",u).a2(A.eQ(w.gbk()))
else v=w!=null?J.B(w):""
s=A.c(J.B(r).toUpperCase(),u,u,u,u,u,B.bJ,u,u,u)
return A.c0(!1,u,u,u,!0,u,u,u,!0,u,u,B.a19,u,u,u,u,u,!1,u,u,u,u,u,A.c(x,u,u,u,u,u,u,u,u,u),u,u,s,u,A.c(v,u,u,u,u,u,B.e8,u,u,u),u)},
$S:99};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(C.Rj,A.Gd)
x(C.bNy,A.jt)
w(A.ju,[C.bNx,C.bNw,C.bNv,C.bNs,C.bNt])
x(C.bNu,A.iB)})()
A.k7(b.typeUniverse,JSON.parse('{"Rj":{"aj":[],"v":[]}}'))
var y=(function rtii(){var x=A.av
return{F:x("i7"),c:x("ez<a8<e,@>>"),u:x("a3<v>"),y:x("a8<e,@>"),E:x("a0"),v:x("cN<a0?>"),w:x("e"),b:x("@"),A:x("a8<e,@>?"),x:x("e?")}})();(function constants(){var x=a.makeConstList
D.aOG=new A.ai(48,48,48,48)
D.b3D=new A.A(B.ho,64,B.aS,null,null,null)
D.ddJ=new A.h("No history yet",null,B.d5,null,null,null,null,null,null,null,null)
D.dsH=new A.h("Activity will appear here as changes are made.",null,B.jK,B.af,null,null,null,null,null,null,null)
D.cnN=x([D.b3D,B.R,D.ddJ,B.M,D.dsH],y.u)
D.aIx=new A.eP(B.ap,B.f,B.C,B.k,null,B.n,null,0,D.cnN,null)
D.cCK=new A.P(D.aOG,D.aIx,null)
D.aDP=new A.df(B.a2,null,null,D.cCK,null)})()};
(a=>{a["+AzL16oCVkDJ2R3G+ltOlZRzGwM="]=a.current})($__dart_deferred_initializers__);