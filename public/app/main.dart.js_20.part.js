((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,B,C={
eoR(d){return new C.Rd(d,null)},
Rd:function Rd(d,e){this.e=d
this.a=e},
bNb:function bNb(d,e){this.a=d
this.b=e},
bNa:function bNa(d){this.a=d},
bN9:function bN9(d,e,f){this.a=d
this.b=e
this.c=f},
bN7:function bN7(d){this.a=d},
bN8:function bN8(){},
bN5:function bN5(){},
bN6:function bN6(d){this.a=d}},D
J=c[1]
A=c[0]
B=c[2]
C=a.updateHolder(c[9],C)
D=c[84]
C.Rd.prototype={
lc(d,e){var x,w,v,u=null,t=e.Y($.aC(),y.x),s=new C.bNb(this,d)
if(t==null||t.length===0){x=A.aL(u,u,u,B.c0,u,u,s,u,u,u,u,u)
w=A.aq(d,B.Q,y.F)
w=w==null?u:w.gPt()
x=A.cr(A.dc(u,u,u,!0,!0,u,u,1,u,u,u,!1,u,!1,u,u,x,u,!0,u,u,u,u,u,A.ig(B.a2,A.c(w==null?"Student History":w,u,u,u,u,u,u,u,u,u),B.cD),u,u,u,1,u,!0),u,B.Vm,u,!1,u,u)}else{x=$.f
v=(x==null?$.f=$.H():x).C("[DEFAULT]")
A.C(v,$.a4(),!0)
x=A.h1(new C.bN9(this,s,t),u,A.a1(new A.G(v)).n("libraries").v(t).n("students").v(this.e).dg(),y.c)}return A.e1(!1,x,new C.bNa(s),y.E)}}
var z=a.updateTypes([])
C.bNb.prototype={
$0(){var x=this.b,w=A.a9(x).c
w===$&&A.b()
if(w.bV())A.a9(x).N(null)
else A.a9(x).aI("/admin/students/"+this.a.e,null)},
$S:0}
C.bNa.prototype={
$2(d,e){if(d)return
this.a.$0()},
$S:12}
C.bN9.prototype={
$2(d,e){var x,w,v,u,t,s,r,q,p,o,n,m,l,k=null,j={}
j.a=null
x=e.b
if(x!=null&&x.gaN()){w=x.F()
if(w==null)w=A.J(y.w,y.b)
v=A.J(y.w,y.b)
v.j(0,"id",x.gad())
v.B(0,w)
v=j.a=A.k2(v)
x=v}else x=k
v=A.aL(k,k,k,B.c0,k,k,this.b,k,k,k,k,k)
u=x!=null
t=y.F
if(u){s=x.b
t=A.aq(d,B.Q,t)
t=t==null?k:t.gPt()
if(t==null)t="History"
t=s+" \u2014 "+t}else{t=A.aq(d,B.Q,t)
t=t==null?k:t.gPt()
if(t==null)t="Student History"}t=A.dc(k,k,k,!0,!0,k,k,1,k,k,k,!1,k,!1,k,k,v,k,!0,k,k,k,k,k,A.ig(B.a2,A.c(t,k,k,k,k,k,k,k,k,k),B.cD),k,k,k,1,k,!0)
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
q=A.a0(q.k(0.4),1)
x=A.c(x.b,k,1,B.S,k,k,B.dJ,k,k,k)
p=A.a([],v)
o=j.a.fy
if(o!=null&&o.length!==0){o=B.Y.k(0.15)
n=A.i(4)
m=j.a.fy
m.toString
B.h.B(p,A.a([A.r(k,A.c(A.dq(k,k,m),k,k,k,k,k,B.w6,k,k,k),B.m,k,k,new A.u(o,k,k,n,k,k,B.p),k,k,k,k,B.o2,k,k,k),B.ao],v))}o=j.a.D
if(o!=null){n=A.D(d).ax
m=n.rx
p.push(A.c("ID: "+o,k,k,k,k,k,A.z(k,k,m==null?n.k3:m,k,k,k,k,k,k,k,k,11.5,k,k,k,k,k,!0,k,k,k,k,k,k,k,k),k,k,k))}s.push(A.r(k,A.q(A.a([new A.cH(new C.bN7(j),k),B.a7,A.E(A.y(A.a([x,B.aH,A.q(p,B.k,B.f,B.i,0,k,k)],v),B.x,k,B.f,B.i,0,B.n),1,k)],v),B.k,B.f,B.i,0,k,k),B.m,k,k,new A.u(u,k,q,r,k,k,B.p),k,k,k,B.C0,B.aK,k,k,k))}j=$.f
l=(j==null?$.f=$.H():j).C("[DEFAULT]")
A.C(l,$.a4(),!0)
s.push(A.E(A.h1(new C.bN8(),k,A.a1(new A.G(l)).n("libraries").v(this.c).n("audit_log").b1(0,"studentId",this.a.e).cv(50).dg(),y.v),1,k))
return A.cr(t,k,A.y(s,B.k,k,B.f,B.i,0,B.n),k,!1,k,k)},
$S:2015}
C.bN7.prototype={
$1(d){var x,w=null,v=this.a,u=v.a,t=A.f2(u==null?w:u.cy,160,160)
v=v.a
x=v==null?w:v.b
if(x==null)x=""
v=A.D(d).ax.b.k(0.15)
if(t==null){u=x.length!==0?x[0].toUpperCase():"S"
u=A.c(u,w,w,w,w,w,A.z(w,w,A.D(d).ax.b,w,w,w,w,w,w,w,w,18,w,w,B.w,w,w,!0,w,w,w,w,w,w,w,w),w,w,w)}else u=w
return A.dg(v,t,u,w,w,24)},
$S:204}
C.bN8.prototype={
$2(d,e){var x,w=null,v=e.c
if(v!=null)return A.aF(A.c(A.e0(v,w),w,w,w,w,w,w,B.af,w,w),w,w)
if(e.a===B.f1)return B.bo
v=e.b
v=v==null?w:v.ga3()
if(v==null)v=[]
x=A.X(v,y.b)
B.h.dk(x,new C.bN5())
v=x.length
if(v===0)return D.aDE
return A.nF(w,new C.bN6(x),v,w,w,w,!1)},
$S:258}
C.bN5.prototype={
$2(d,e){var x,w,v=null,u="timestamp",t="createdAt",s=y.A,r=s.a(d.F()),q=s.a(e.F())
s=r==null
x=s?v:r.h(0,u)
if(x==null)x=s?v:r.h(0,t)
s=q==null
w=s?v:q.h(0,u)
if(w==null)w=s?v:q.h(0,t)
if(x instanceof A.dK&&w instanceof A.dK)return w.bc(0,x)
return 0},
$S:277}
C.bN6.prototype={
$2(d,e){var x,w,v,u=null,t=y.y.a(this.a[e].F()),s=t.h(0,"action"),r=s==null?t.h(0,"type"):s
if(r==null)r="Unknown Action"
s=t.h(0,"description")
if(s==null){s=t.h(0,"details")
s=s==null?u:J.B(s)
x=s}else x=s
if(x==null)x="No description"
w=t.h(0,"timestamp")
if(w==null)w=t.h(0,"createdAt")
if(w instanceof A.dK)v=A.aD("dd MMM yyyy, hh:mm a",u).a2(A.f0(w.gbo()))
else v=w!=null?J.B(w):""
s=A.c(J.B(r).toUpperCase(),u,u,u,u,u,B.bQ,u,u,u)
return A.c4(!1,u,u,u,!0,u,u,u,!0,u,u,B.a15,u,u,u,u,u,!1,u,u,u,u,u,A.c(x,u,u,u,u,u,u,u,u,u),u,u,s,u,A.c(v,u,u,u,u,u,B.e7,u,u,u),u)},
$S:101};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(C.Rd,A.G5)
x(C.bNb,A.jq)
w(A.jr,[C.bNa,C.bN9,C.bN8,C.bN5,C.bN6])
x(C.bN7,A.iy)})()
A.k5(b.typeUniverse,JSON.parse('{"Rd":{"aj":[],"v":[]}}'))
var y=(function rtii(){var x=A.aw
return{F:x("i4"),c:x("eo<a6<e,@>>"),u:x("a3<v>"),y:x("a6<e,@>"),E:x("a_"),v:x("cK<a_?>"),w:x("e"),b:x("@"),A:x("a6<e,@>?"),x:x("e?")}})();(function constants(){var x=a.makeConstList
D.aOs=new A.ai(48,48,48,48)
D.b3i=new A.A(B.hn,64,B.aS,null,null,null)
D.dd5=new A.h("No history yet",null,B.d4,null,null,null,null,null,null,null,null)
D.drL=new A.h("Activity will appear here as changes are made.",null,B.jG,B.af,null,null,null,null,null,null,null)
D.cnp=x([D.b3i,B.R,D.dd5,B.M,D.drL],y.u)
D.aIk=new A.eP(B.ap,B.f,B.C,B.k,null,B.n,null,0,D.cnp,null)
D.cCl=new A.P(D.aOs,D.aIk,null)
D.aDE=new A.de(B.a2,null,null,D.cCl,null)})()};
(a=>{a["avOULoNA7ec+vk6CfBmc8Ls4uYQ="]=a.current})($__dart_deferred_initializers__);