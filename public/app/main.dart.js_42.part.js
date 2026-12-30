((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,B,C={
elJ(d,e,f,g,h,i){return new C.J_(h,g,f,d,e,i,null)},
J_:function J_(d,e,f,g,h,i,j){var _=this
_.d=d
_.e=e
_.f=f
_.r=g
_.w=h
_.x=i
_.a=j},
aTO:function aTO(d){var _=this
_.w=d
_.x=!1
_.z=_.y=null
_.Q=!1
_.d=$
_.c=_.a=null},
cJE:function cJE(d){this.a=d},
cJt:function cJt(d){this.a=d},
cJu:function cJu(d){this.a=d},
cJv:function cJv(d,e,f){this.a=d
this.b=e
this.c=f},
cJw:function cJw(d,e){this.a=d
this.b=e},
cJx:function cJx(d,e){this.a=d
this.b=e},
cJD:function cJD(d){this.a=d},
cJy:function cJy(d,e,f){this.a=d
this.b=e
this.c=f},
cJz:function cJz(d){this.a=d},
cJA:function cJA(d){this.a=d},
cJB:function cJB(d){this.a=d},
cJC:function cJC(d){this.a=d},
cJs:function cJs(d,e){this.a=d
this.b=e}},D,E,F
J=c[1]
A=c[0]
B=c[2]
C=a.updateHolder(c[16],C)
D=c[64]
E=c[63]
F=c[36]
C.J_.prototype={
a8(){return new C.aTO(new A.az(B.au,$.aA()))},
gvu(){return this.r}}
C.aTO.prototype={
av(){var x,w=this
w.aF()
x=w.a.d
if(x==null)x=""
w.w.sai(x)
$.aT.fr$.push(new C.cJE(w))},
u(){var x=this.w
x.U$=$.aA()
x.a_$=0
this.az()},
Cj(d){return this.bN7(d)},
bN6(){return this.Cj(null)},
bN7(a6){var x=0,w=A.n(y.v),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5
var $async$Cj=A.j(function(a7,a8){if(a7===1){t.push(a8)
x=u}for(;;)switch(x){case 0:a3=$.f
a4=(a3==null?$.f=$.I():a3).D("[DEFAULT]")
a3=$.a7()
A.C(a4,a3,!0)
if(A.b0(new A.G(a4)).gbs()==null){s.q(new C.cJt(s))
x=1
break}g=s.a.f
if(!(g!=null&&g.length!==0&&g!=="lib_default")){f=s.gL().E($.aC(),y.x)
g=f==null?"":f}r=g
f=a6==null
q=B.c.l(f?s.w.a.a:a6)
e=s.a.e
d=e==null?null:B.c.l(e)
p=d==null?"":d
if(J.a8(r)!==0)e=J.a8(p)===0&&J.a8(q)===0
else e=!0
if(e){x=1
break}s.q(new C.cJu(s))
u=4
e={}
e.a=null
a0=$.f
a4=(a0==null?$.f=$.I():a0).D("[DEFAULT]")
A.C(a4,a3,!0)
o=A.a2(new A.G(a4)).n("libraries").v(r).n("receipts")
a3=null
x=f&&J.a8(p)!==0&&!J.pu(p,"rec_")?7:9
break
case 7:x=10
return A.d(o.v(p).V(),$async$Cj)
case 10:n=a8
if(n.gaP()&&n.G()!=null){a3=n.G()
a3.toString
m=A.cQ(a3,y.w,y.b)
J.L(m,"id",n.gac())
a1=A.Ql(m)
e.a=a1
m=a1}else m=a3
x=8
break
case 9:m=a3
case 8:x=m==null&&J.a8(q)!==0?11:12
break
case 11:x=13
return A.d(J.aqI(o,"receiptNumber",q).cN(1).V(),$async$Cj)
case 13:l=a8
if(l.ga3().length!==0){k=B.h.ga6(l.ga3())
j=A.cQ(k.G(),y.w,y.b)
J.L(j,"id",k.gac())
e.a=A.Ql(j)}case 12:if(s.c==null){x=1
break}s.q(new C.cJv(e,s,q))
u=2
x=6
break
case 4:u=3
a5=t.pop()
m=A.ad(a5)
if(m instanceof A.of){i=m
if(s.c==null){x=1
break}s.q(new C.cJw(s,i))}else{h=m
if(s.c==null){x=1
break}s.q(new C.cJx(s,h))}x=6
break
case 3:x=2
break
case 6:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Cj,w)},
R(d){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i=this,h=null,g=A.D(d),f=$.f,e=(f==null?$.f=$.I():f).D("[DEFAULT]")
A.C(e,$.a7(),!0)
x=A.b0(new A.G(e)).gbs()!=null
f=i.a.x
if(f==null)f=""
w=f.toLowerCase()
v=w==="voided"||w==="cancelled"
f=A.a9(d).c
f===$&&A.b()
f=f.bU()
u=A.au(d,B.U,y.F)
u=u==null?h:u.gask()
u=A.c(u==null?"Receipt Verification":u,h,h,h,h,h,h,h,h,h)
u=A.dc(h,h,h,!0,!0,h,h,1,h,h,h,!1,h,!1,h,h,A.aL(h,h,h,B.c0,h,h,new C.cJy(i,d,x),h,h,h,h,h),h,!0,h,h,h,h,h,u,h,h,h,1,h,!0)
t=y.u
s=A.a([],t)
if(i.x)s.push(B.all)
else{r=i.y
if(r!=null)s.push(i.beU(g,r))
else{r=A.a([],t)
q=i.z
if(q!=null){p=g.ax
o=p.id
if(o==null)o=p.fy
n=A.i(14)
m=p.k1
l=m==null
k=A.V(B.hR,l?p.go:m,h,h,h,h)
r.push(A.r(h,A.q(A.a([k,B.aj,A.E(A.c(q,h,h,h,h,h,A.z(h,h,l?p.go:m,h,h,h,h,h,h,h,h,h,h,h,B.X,h,h,!0,h,h,h,h,h,h,h,h),h,h,h),1,h)],t),B.k,B.f,B.i,0,h,h),B.m,h,h,new A.u(o,h,h,n,h,h,B.p),h,h,h,B.eb,B.bv,h,h,h))}q=i.a.d
if((q==null?"":q).length!==0){j=v?B.a6:g.ax.b
q=A.i(18)
p=j.k(0.35)
o=A.V(v?B.cF:B.hS,j,h,h,h,30)
n=v?"QR Status: Cancelled":"QR Receipt Summary"
m=g.ok.w
o=A.a([A.q(A.a([o,B.aj,A.E(A.c(n,h,h,h,h,h,m==null?h:m.aT(B.w),h,h,h),1,h)],t),B.k,B.f,B.i,0,h,h),B.eL],t)
n=i.a.d
if((n==null?"":n).length!==0){n.toString
o.push(i.z3("Receipt #",n))}n=i.a.r
if((n==null?"":n).length!==0){n.toString
o.push(i.z3("Amount","\u20b9"+n))}n=i.a.w
if((n==null?"":n).length!==0){n.toString
o.push(i.z3("Issued Date",n))}n=i.a.x
if((n==null?"":n).length!==0)o.push(i.z3("Status",n.toUpperCase()))
r.push(A.bJ(new A.P(B.a4,A.y(o,B.x,h,B.f,B.i,0,B.n),h),h,h,0,h,h,new A.ao(q,new A.aK(p,1,B.W,-1))))}B.h.B(s,r)}}s.push(B.Q)
if(x)B.h.B(s,A.a([A.bl(h,B.a8,!1,h,!0,B.y,h,A.bn(),i.w,h,h,h,h,h,2,A.c_(h,new A.eS(4,A.i(12),B.dR),h,h,h,h,h,h,!0,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,"e.g. REC-2026-0042",h,h,h,h,h,h,h,h,"Receipt Number",!0,!0,!1,h,h,h,h,h,h,h,h,A.aL(h,h,h,E.a25,h,h,new C.cJz(i),h,h,h,"Verify on Cloud Ledger",h),h,h,h,h,h),B.F,!0,h,!0,h,!1,h,B.am,h,h,h,h,h,h,h,h,1,h,h,!1,"\u2022",h,h,h,new C.cJA(i),h,!1,h,h,!1,h,!0,h,B.a4,h,h,h,h,h,h,h,h,h,h,h,h,!0,B.M,h,B.P,h,h,h,h),B.ab,A.bi(F.a1O,D.dsB,new C.cJB(i),h)],t))
else B.h.B(s,A.a([A.bR(B.a1i,D.d78,new C.cJC(d),h)],t))
return A.e_(f,A.cq(u,h,A.aF(A.bP(new A.cl(B.Um,A.y(s,B.aZ,h,B.f,B.i,0,B.n),h),h,B.F,h,B.a4,h,h,B.ap),h,h),h,!1,h,h),new C.cJD(d),y.E)},
beU(d,e){var x,w,v,u=this,t=null,s="dd MMM yyyy",r=e.id===B.ns,q=r?B.a6:B.Y,p=A.i(18),o=q.k(0.45),n=A.V(r?B.lQ:B.eE,q,t,t,t,32),m=r?"VOID / CANCELLED RECEIPT":"Official Verified Receipt",l=d.ok,k=l.w
if(k==null)k=t
else k=k.hj(r?B.he:B.ct,B.w)
k=A.c(m,t,t,t,t,t,k,t,t,t)
l=l.Q
if(l==null)m=t
else{m=d.ax
x=m.rx
m=l.bf(x==null?m.k3:x)}l=y.u
m=A.q(A.a([n,B.a7,A.E(A.y(A.a([k,A.c("Verified live against Cloud Ledger",t,t,t,t,t,m,t,t,t)],l),B.x,t,B.f,B.i,0,B.n),1,t)],l),B.k,B.f,B.i,0,t,t)
k=u.z3("Receipt #",e.c)
n=u.z3("Amount","\u20b9"+B.l.P(e.r,0))
x=u.z3("Payment Method",e.w)
w=A.aD(s,t)
v=e.k1
return A.bJ(new A.P(B.a4,A.y(A.a([m,B.eL,k,n,x,u.z3("Issued On",w.a2(v==null?e.x:v)),u.z3("Validity",A.aD(s,t).a2(e.x)+" \u2013 "+A.aD(s,t).a2(e.y)),B.Q,A.bh(A.bi(B.a1C,D.dra,new C.cJs(u,e),t),t,1/0)],l),B.x,t,B.f,B.i,0,B.n),t),t,t,0,t,t,new A.ao(p,new A.aK(o,1.5,B.W,-1)))},
z3(d,e){var x=null
return new A.P(B.ic,A.q(A.a([A.c(d,x,x,x,x,x,B.ti,x,x,x),new A.da(1,B.bg,A.c(e,x,x,x,x,x,B.i0,B.jA,x,x),x)],y.u),B.k,B.aA,B.i,0,x,x),x)}}
var z=a.updateTypes([])
C.cJE.prototype={
$1(d){return this.a.bN6()},
$S:9}
C.cJt.prototype={
$0(){var x=this.a
x.x=!1
x.Q=!0},
$S:0}
C.cJu.prototype={
$0(){var x=this.a
x.x=!0
x.z=null
x.Q=!1},
$S:0}
C.cJv.prototype={
$0(){var x,w=this.b
w.x=!1
x=this.a.a
w.y=x
w.z=x==null?'No matching receipt found on the Cloud Ledger for "'+this.c+'".':null},
$S:0}
C.cJw.prototype={
$0(){var x,w=this.a
w.x=!1
x=this.b
if(x.c==="permission-denied")w.Q=!0
else{x=x.b
w.z=x==null?"Failed to verify receipt.":x}},
$S:0}
C.cJx.prototype={
$0(){var x=this.a
x.x=!1
x.z="Unable to verify receipt: "+A.t(this.b)},
$S:0}
C.cJD.prototype={
$2(d,e){var x,w
if(!d){x=$.f
w=(x==null?$.f=$.I():x).D("[DEFAULT]")
A.C(w,$.a7(),!0)
x=A.b0(new A.G(w)).gbs()==null?"/login":"/admin/home"
A.a9(this.a).aK(x,null)}},
$S:12}
C.cJy.prototype={
$0(){var x,w=null,v=this.b,u=A.a9(v).c
u===$&&A.b()
if(u.bU())A.a9(v).N(w)
else{x=this.a.gL().E($.eU(),y.B)
if(!this.c)A.a9(v).aK("/login",w)
else if(x===B.dQ)A.a9(v).aK("/student/home",w)
else A.a9(v).aK("/admin/home",w)}},
$S:0}
C.cJz.prototype={
$0(){var x=this.a
return x.Cj(x.w.a.a)},
$S:0}
C.cJA.prototype={
$1(d){return this.a.Cj(d)},
$S:7}
C.cJB.prototype={
$0(){var x=this.a
return x.Cj(x.w.a.a)},
$S:0}
C.cJC.prototype={
$0(){return A.a9(this.a).aK("/login",null)},
$S:0}
C.cJs.prototype={
$0(){var x=this.a.c
x.toString
return A.a9(x).b2("/admin/receipts/"+this.b.a,null,y.q)},
$S:0};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(C.J_,A.jT)
x(C.aTO,A.jJ)
w(A.iw,[C.cJE,C.cJA])
w(A.jq,[C.cJt,C.cJu,C.cJv,C.cJw,C.cJx,C.cJy,C.cJz,C.cJB,C.cJC,C.cJs])
x(C.cJD,A.jr)})()
A.k4(b.typeUniverse,JSON.parse('{"J_":{"aj":[],"v":[]},"aTO":{"am":["J_"]}}'))
var y={F:A.aw("i4"),B:A.aw("n6"),u:A.aw("a3<v>"),E:A.aw("Z"),w:A.aw("e"),b:A.aw("@"),q:A.aw("Z?"),x:A.aw("e?"),v:A.aw("~")};(function constants(){D.d78=new A.h("Sign In to Live-Verify on Cloud Ledger",null,null,null,null,null,null,null,null,null,null)
D.dra=new A.h("Open Full Receipt",null,null,null,null,null,null,null,null,null,null)
D.dsB=new A.h("Verify on Cloud Ledger",null,null,null,null,null,null,null,null,null,null)})()};
(a=>{a["Qc2avZQDm9wQVyonUVNHcyeNIkU="]=a.current})($__dart_deferred_initializers__);