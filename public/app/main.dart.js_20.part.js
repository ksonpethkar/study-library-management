((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,B,C={
eo2(d){return new C.Ra(d,null)},
Ra:function Ra(d,e){this.e=d
this.a=e},
bN2:function bN2(d,e){this.a=d
this.b=e},
bN1:function bN1(d){this.a=d},
bN0:function bN0(d,e,f){this.a=d
this.b=e
this.c=f},
bMZ:function bMZ(d){this.a=d},
bN_:function bN_(){},
bMX:function bMX(){},
bMY:function bMY(d){this.a=d}},D
J=c[1]
A=c[0]
B=c[2]
C=a.updateHolder(c[9],C)
D=c[84]
C.Ra.prototype={
lc(d,e){var x,w,v,u=null,t=e.Y($.aC(),y.x),s=new C.bN2(this,d)
if(t==null||t.length===0){x=A.aL(u,u,u,B.c0,u,u,s,u,u,u,u,u)
w=A.au(d,B.U,y.F)
w=w==null?u:w.gPp()
x=A.cq(A.dc(u,u,u,!0,!0,u,u,1,u,u,u,!1,u,!1,u,u,x,u,!0,u,u,u,u,u,A.im(B.a2,A.c(w==null?"Student History":w,u,u,u,u,u,u,u,u,u),B.cD),u,u,u,1,u,!0),u,B.Vh,u,!1,u,u)}else{x=$.f
v=(x==null?$.f=$.I():x).D("[DEFAULT]")
A.C(v,$.a7(),!0)
x=A.h2(new C.bN0(this,s,t),u,A.a2(new A.G(v)).n("libraries").v(t).n("students").v(this.e).di(),y.c)}return A.e_(!1,x,new C.bN1(s),y.E)}}
var z=a.updateTypes([])
C.bN2.prototype={
$0(){var x=this.b,w=A.a9(x).c
w===$&&A.b()
if(w.bU())A.a9(x).N(null)
else A.a9(x).aK("/admin/students/"+this.a.e,null)},
$S:0}
C.bN1.prototype={
$2(d,e){if(d)return
this.a.$0()},
$S:12}
C.bN0.prototype={
$2(d,e){var x,w,v,u,t,s,r,q,p,o,n,m,l,k=null,j={}
j.a=null
x=e.b
if(x!=null&&x.gaP()){w=x.G()
if(w==null)w=A.J(y.w,y.b)
v=A.J(y.w,y.b)
v.j(0,"id",x.gac())
v.B(0,w)
v=j.a=A.ki(v)
x=v}else x=k
v=A.aL(k,k,k,B.c0,k,k,this.b,k,k,k,k,k)
u=x!=null
t=y.F
if(u){s=x.b
t=A.au(d,B.U,t)
t=t==null?k:t.gPp()
if(t==null)t="History"
t=s+" \u2014 "+t}else{t=A.au(d,B.U,t)
t=t==null?k:t.gPp()
if(t==null)t="Student History"}t=A.dc(k,k,k,!0,!0,k,k,1,k,k,k,!1,k,!1,k,k,v,k,!0,k,k,k,k,k,A.im(B.a2,A.c(t,k,k,k,k,k,k,k,k,k),B.cD),k,k,k,1,k,!0)
v=y.u
s=A.a([],v)
if(u){u=A.D(d).ax
r=u.RG
u=(r==null?u.k2:r).k(0.4)
r=A.i(14)
q=A.D(d).ax
p=q.to
if(p==null){p=q.C
q=p==null?q.k3:p}else q=p
q=A.a0(q.k(0.4),1)
x=A.c(x.b,k,1,B.R,k,k,B.dI,k,k,k)
p=A.a([],v)
o=j.a.fx
if(o!=null&&o.length!==0){o=B.Y.k(0.15)
n=A.i(4)
m=j.a.fx
m.toString
B.h.B(p,A.a([A.r(k,A.c(A.dp(k,k,m),k,k,k,k,k,B.w4,k,k,k),B.m,k,k,new A.u(o,k,k,n,k,k,B.p),k,k,k,k,B.o0,k,k,k),B.ao],v))}o=j.a.y1
if(o!=null){n=A.D(d).ax
m=n.rx
p.push(A.c("ID: "+o,k,k,k,k,k,A.z(k,k,m==null?n.k3:m,k,k,k,k,k,k,k,k,11.5,k,k,k,k,k,!0,k,k,k,k,k,k,k,k),k,k,k))}s.push(A.r(k,A.q(A.a([new A.cL(new C.bMZ(j),k),B.a7,A.E(A.y(A.a([x,B.aI,A.q(p,B.k,B.f,B.i,0,k,k)],v),B.x,k,B.f,B.i,0,B.n),1,k)],v),B.k,B.f,B.i,0,k,k),B.m,k,k,new A.u(u,k,q,r,k,k,B.p),k,k,k,B.BY,B.aK,k,k,k))}j=$.f
l=(j==null?$.f=$.I():j).D("[DEFAULT]")
A.C(l,$.a7(),!0)
s.push(A.E(A.h2(new C.bN_(),k,A.a2(new A.G(l)).n("libraries").v(this.c).n("audit_log").b8(0,"studentId",this.a.e).cN(50).di(),y.v),1,k))
return A.cq(t,k,A.y(s,B.k,k,B.f,B.i,0,B.n),k,!1,k,k)},
$S:2010}
C.bMZ.prototype={
$1(d){var x,w=null,v=this.a,u=v.a,t=A.f2(u==null?w:u.cy,160,160)
v=v.a
x=v==null?w:v.b
if(x==null)x=""
v=A.D(d).ax.b.k(0.15)
if(t==null){u=x.length!==0?x[0].toUpperCase():"S"
u=A.c(u,w,w,w,w,w,A.z(w,w,A.D(d).ax.b,w,w,w,w,w,w,w,w,18,w,w,B.w,w,w,!0,w,w,w,w,w,w,w,w),w,w,w)}else u=w
return A.dg(v,t,u,w,w,24)},
$S:223}
C.bN_.prototype={
$2(d,e){var x,w=null,v=e.c
if(v!=null)return A.aF(A.c(A.e2(v,w),w,w,w,w,w,w,B.ag,w,w),w,w)
if(e.a===B.f_)return B.bm
v=e.b
v=v==null?w:v.ga3()
if(v==null)v=[]
x=A.X(v,y.b)
B.h.dj(x,new C.bMX())
v=x.length
if(v===0)return D.aDL
return A.nD(w,new C.bMY(x),v,w,w,w,!1)},
$S:259}
C.bMX.prototype={
$2(d,e){var x,w,v=null,u="timestamp",t="createdAt",s=y.A,r=s.a(d.G()),q=s.a(e.G())
s=r==null
x=s?v:r.h(0,u)
if(x==null)x=s?v:r.h(0,t)
s=q==null
w=s?v:q.h(0,u)
if(w==null)w=s?v:q.h(0,t)
if(x instanceof A.dN&&w instanceof A.dN)return w.bb(0,x)
return 0},
$S:278}
C.bMY.prototype={
$2(d,e){var x,w,v,u=null,t=y.y.a(this.a[e].G()),s=t.h(0,"action"),r=s==null?t.h(0,"type"):s
if(r==null)r="Unknown Action"
s=t.h(0,"description")
if(s==null){s=t.h(0,"details")
s=s==null?u:J.B(s)
x=s}else x=s
if(x==null)x="No description"
w=t.h(0,"timestamp")
if(w==null)w=t.h(0,"createdAt")
if(w instanceof A.dN)v=A.aD("dd MMM yyyy, hh:mm a",u).a2(A.f0(w.gbo()))
else v=w!=null?J.B(w):""
s=A.c(J.B(r).toUpperCase(),u,u,u,u,u,B.bQ,u,u,u)
return A.c3(!1,u,u,u,!0,u,u,u,!0,u,u,B.a12,u,u,u,u,u,!1,u,u,u,u,u,A.c(x,u,u,u,u,u,u,u,u,u),u,u,s,u,A.c(v,u,u,u,u,u,B.e6,u,u,u),u)},
$S:98};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(C.Ra,A.G2)
x(C.bN2,A.jq)
w(A.jr,[C.bN1,C.bN0,C.bN_,C.bMX,C.bMY])
x(C.bMZ,A.iw)})()
A.k4(b.typeUniverse,JSON.parse('{"Ra":{"aj":[],"v":[]}}'))
var y=(function rtii(){var x=A.aw
return{F:x("i4"),c:x("eo<a6<e,@>>"),u:x("a3<v>"),y:x("a6<e,@>"),E:x("Z"),v:x("cJ<Z?>"),w:x("e"),b:x("@"),A:x("a6<e,@>?"),x:x("e?")}})();(function constants(){var x=a.makeConstList
D.aOA=new A.ai(48,48,48,48)
D.b3k=new A.A(B.hk,64,B.aR,null,null,null)
D.dcP=new A.h("No history yet",null,B.d8,null,null,null,null,null,null,null,null)
D.dry=new A.h("Activity will appear here as changes are made.",null,B.jD,B.ag,null,null,null,null,null,null,null)
D.cne=x([D.b3k,B.Q,D.dcP,B.N,D.dry],y.u)
D.aIt=new A.eP(B.ap,B.f,B.C,B.k,null,B.n,null,0,D.cne,null)
D.cCa=new A.P(D.aOA,D.aIt,null)
D.aDL=new A.de(B.a2,null,null,D.cCa,null)})()};
(a=>{a["sClBEufKzZkBrrM2/jAXLXTeu4w="]=a.current})($__dart_deferred_initializers__);