((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,B,C={
eon(d,e,f,g,h,i){return new C.Jb(h,g,f,d,e,i,null)},
Jb:function Jb(d,e,f,g,h,i,j){var _=this
_.d=d
_.e=e
_.f=f
_.r=g
_.w=h
_.x=i
_.a=j},
aUi:function aUi(d){var _=this
_.w=d
_.x=!1
_.z=_.y=null
_.Q=!1
_.d=$
_.c=_.a=null},
cLc:function cLc(d){this.a=d},
cL1:function cL1(d){this.a=d},
cL2:function cL2(d){this.a=d},
cL3:function cL3(d,e,f){this.a=d
this.b=e
this.c=f},
cL4:function cL4(d,e){this.a=d
this.b=e},
cL5:function cL5(d,e){this.a=d
this.b=e},
cLb:function cLb(d){this.a=d},
cL6:function cL6(d,e,f){this.a=d
this.b=e
this.c=f},
cL7:function cL7(d){this.a=d},
cL8:function cL8(d){this.a=d},
cL9:function cL9(d){this.a=d},
cLa:function cLa(d){this.a=d},
cL0:function cL0(d,e){this.a=d
this.b=e}},D,E,F
J=c[1]
A=c[0]
B=c[2]
C=a.updateHolder(c[16],C)
D=c[64]
E=c[63]
F=c[36]
C.Jb.prototype={
ab(){return new C.aUi(new A.az(B.aw,$.aA()))},
gud(){return this.r}}
C.aUi.prototype={
av(){var x,w=this
w.aF()
x=w.a.d
if(x==null)x=""
w.w.saj(x)
$.aT.fr$.push(new C.cLc(w))},
v(){var x=this.w
x.V$=$.aA()
x.a_$=0
this.aA()},
Cm(d){return this.bO7(d)},
bO6(){return this.Cm(null)},
bO7(a6){var x=0,w=A.n(y.v),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5
var $async$Cm=A.j(function(a7,a8){if(a7===1){t.push(a8)
x=u}for(;;)switch(x){case 0:a3=$.f
a4=(a3==null?$.f=$.J():a3).C("[DEFAULT]")
a3=$.a5()
A.C(a4,a3,!0)
if(A.b1(new A.H(a4)).gbs()==null){s.q(new C.cL1(s))
x=1
break}g=s.a.f
if(!(g!=null&&g.length!==0&&g!=="lib_default")){f=s.gL().E($.aD(),y.x)
g=f==null?"":f}r=g
f=a6==null
q=B.c.l(f?s.w.a.a:a6)
e=s.a.e
d=e==null?null:B.c.l(e)
p=d==null?"":d
if(J.a6(r)!==0)e=J.a6(p)===0&&J.a6(q)===0
else e=!0
if(e){x=1
break}s.q(new C.cL2(s))
u=4
e={}
e.a=null
a0=$.f
a4=(a0==null?$.f=$.J():a0).C("[DEFAULT]")
A.C(a4,a3,!0)
o=A.a1(new A.H(a4)).n("libraries").u(r).n("receipts")
a3=null
x=f&&J.a6(p)!==0&&!J.oL(p,"rec_")?7:9
break
case 7:x=10
return A.d(o.u(p).U(),$async$Cm)
case 10:n=a8
if(n.gaM()&&n.F()!=null){a3=n.F()
a3.toString
m=A.cJ(a3,y.w,y.b)
J.D(m,"id",n.gad())
a1=A.J9(m)
e.a=a1
m=a1}else m=a3
x=8
break
case 9:m=a3
case 8:x=m==null&&J.a6(q)!==0?11:12
break
case 11:x=13
return A.d(J.a3g(o,"receiptNumber",q).c_(1).U(),$async$Cm)
case 13:l=a8
if(l.ga3().length!==0){k=B.h.ga5(l.ga3())
j=A.cJ(k.F(),y.w,y.b)
J.D(j,"id",k.gad())
e.a=A.J9(j)}case 12:if(s.c==null){x=1
break}s.q(new C.cL3(e,s,q))
u=2
x=6
break
case 4:u=3
a5=t.pop()
m=A.ae(a5)
if(m instanceof A.og){i=m
if(s.c==null){x=1
break}s.q(new C.cL4(s,i))}else{h=m
if(s.c==null){x=1
break}s.q(new C.cL5(s,h))}x=6
break
case 3:x=2
break
case 6:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Cm,w)},
R(d){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i=this,h=null,g=A.E(d),f=$.f,e=(f==null?$.f=$.J():f).C("[DEFAULT]")
A.C(e,$.a5(),!0)
x=A.b1(new A.H(e)).gbs()!=null
f=i.a.x
if(f==null)f=""
w=f.toLowerCase()
v=w==="voided"||w==="cancelled"
f=A.a8(d).c
f===$&&A.b()
f=f.bX()
u=A.as(d,B.Q,y.F)
u=u==null?h:u.gasR()
u=A.c(u==null?"Receipt Verification":u,h,h,h,h,h,h,h,h,h)
u=A.dd(h,h,h,!0,!0,h,h,1,h,h,h,!1,h,!1,h,h,A.aL(h,h,h,B.c0,h,h,new C.cL6(i,d,x),h,h,h,h,h),h,!0,h,h,h,h,h,u,h,h,h,1,h,!0)
t=y.u
s=A.a([],t)
if(i.x)s.push(B.alB)
else{r=i.y
if(r!=null)s.push(i.bfF(g,r))
else{r=A.a([],t)
q=i.z
if(q!=null){p=g.ax
o=p.id
if(o==null)o=p.fy
n=A.i(14)
m=p.k1
l=m==null
k=A.V(B.hX,l?p.go:m,h,h,h,h)
r.push(A.r(h,A.q(A.a([k,B.aj,A.F(A.c(q,h,h,h,h,h,A.z(h,h,l?p.go:m,h,h,h,h,h,h,h,h,h,h,h,B.W,h,h,!0,h,h,h,h,h,h,h,h),h,h,h),1,h)],t),B.k,B.f,B.i,0,h,h),B.m,h,h,new A.u(o,h,h,n,h,h,B.p),h,h,h,B.ef,B.bv,h,h,h))}q=i.a.d
if((q==null?"":q).length!==0){j=v?B.a3:g.ax.b
q=A.i(18)
p=j.k(0.35)
o=A.V(v?B.cI:B.hG,j,h,h,h,30)
n=v?"QR Status: Cancelled":"QR Receipt Summary"
m=g.ok.w
o=A.a([A.q(A.a([o,B.aj,A.F(A.c(n,h,h,h,h,h,m==null?h:m.aV(B.w),h,h,h),1,h)],t),B.k,B.f,B.i,0,h,h),B.f4],t)
n=i.a.d
if((n==null?"":n).length!==0){n.toString
o.push(i.z8("Receipt #",n))}n=i.a.r
if((n==null?"":n).length!==0){n.toString
o.push(i.z8("Amount","\u20b9"+n))}n=i.a.w
if((n==null?"":n).length!==0){n.toString
o.push(i.z8("Issued Date",n))}n=i.a.x
if((n==null?"":n).length!==0)o.push(i.z8("Status",n.toUpperCase()))
r.push(A.bI(new A.P(B.a5,A.y(o,B.x,h,B.f,B.i,0,B.n),h),h,h,0,h,h,new A.ap(q,new A.aI(p,1,B.X,-1))))}B.h.B(s,r)}}s.push(B.S)
if(x)B.h.B(s,A.a([A.bm(h,B.ac,!1,h,!0,B.y,h,A.bo(),i.w,h,h,h,h,h,2,A.c3(h,new A.eT(4,A.i(12),B.dT),h,h,h,h,h,h,!0,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,"e.g. REC-2026-0042",h,h,h,h,h,h,h,h,"Receipt Number",!0,!0,!1,h,h,h,h,h,h,h,h,A.aL(h,h,h,E.a2i,h,h,new C.cL7(i),h,h,h,"Verify on Cloud Ledger",h),h,h,h,h,h),B.F,!0,h,!0,h,!1,h,B.al,h,h,h,h,h,h,h,h,1,h,h,!1,"\u2022",h,h,h,new C.cL8(i),h,!1,h,h,!1,h,!0,h,B.a5,h,h,h,h,h,h,h,h,h,h,h,h,!0,B.N,h,B.P,h,h,h,h),B.aa,A.bi(F.a21,D.du_,new C.cL9(i),h)],t))
else B.h.B(s,A.a([A.bT(B.a1w,D.d8g,new C.cLa(d),h)],t))
return A.e4(f,A.cs(u,h,A.aG(A.bP(new A.cj(B.UA,A.y(s,B.aZ,h,B.f,B.i,0,B.n),h),h,B.F,h,B.a5,h,h,B.ap),h,h),h,!1,h,h),new C.cLb(d),y.E)},
bfF(d,e){var x,w,v,u=this,t=null,s="dd MMM yyyy",r=e.id===B.mp,q=r?B.a3:B.Y,p=A.i(18),o=q.k(0.45),n=A.V(r?B.m1:B.ei,q,t,t,t,32),m=r?"VOID / CANCELLED RECEIPT":"Official Verified Receipt",l=d.ok,k=l.w
if(k==null)k=t
else k=k.hl(r?B.hl:B.ct,B.w)
k=A.c(m,t,t,t,t,t,k,t,t,t)
l=l.Q
if(l==null)m=t
else{m=d.ax
x=m.rx
m=l.bk(x==null?m.k3:x)}l=y.u
m=A.q(A.a([n,B.a7,A.F(A.y(A.a([k,A.c("Verified live against Cloud Ledger",t,t,t,t,t,m,t,t,t)],l),B.x,t,B.f,B.i,0,B.n),1,t)],l),B.k,B.f,B.i,0,t,t)
k=u.z8("Receipt #",e.c)
n=u.z8("Amount","\u20b9"+B.l.P(e.r,0))
x=u.z8("Payment Method",e.w)
w=A.aC(s,t)
v=e.k1
return A.bI(new A.P(B.a5,A.y(A.a([m,B.f4,k,n,x,u.z8("Issued On",w.a2(v==null?e.x:v)),u.z8("Validity",A.aC(s,t).a2(e.x)+" \u2013 "+A.aC(s,t).a2(e.y)),B.S,A.bg(A.bi(B.a1P,D.dsz,new C.cL0(u,e),t),t,1/0)],l),B.x,t,B.f,B.i,0,B.n),t),t,t,0,t,t,new A.ap(p,new A.aI(o,1.5,B.X,-1)))},
z8(d,e){var x=null
return new A.P(B.ih,A.q(A.a([A.c(d,x,x,x,x,x,B.tq,x,x,x),new A.d6(1,B.bf,A.c(e,x,x,x,x,x,B.hs,B.jH,x,x),x)],y.u),B.k,B.aE,B.i,0,x,x),x)}}
var z=a.updateTypes([])
C.cLc.prototype={
$1(d){return this.a.bO6()},
$S:9}
C.cL1.prototype={
$0(){var x=this.a
x.x=!1
x.Q=!0},
$S:0}
C.cL2.prototype={
$0(){var x=this.a
x.x=!0
x.z=null
x.Q=!1},
$S:0}
C.cL3.prototype={
$0(){var x,w=this.b
w.x=!1
x=this.a.a
w.y=x
w.z=x==null?'No matching receipt found on the Cloud Ledger for "'+this.c+'".':null},
$S:0}
C.cL4.prototype={
$0(){var x,w=this.a
w.x=!1
x=this.b
if(x.c==="permission-denied")w.Q=!0
else{x=x.b
w.z=x==null?"Failed to verify receipt.":x}},
$S:0}
C.cL5.prototype={
$0(){var x=this.a
x.x=!1
x.z="Unable to verify receipt: "+A.t(this.b)},
$S:0}
C.cLb.prototype={
$2(d,e){var x,w
if(!d){x=$.f
w=(x==null?$.f=$.J():x).C("[DEFAULT]")
A.C(w,$.a5(),!0)
x=A.b1(new A.H(w)).gbs()==null?"/login":"/admin/home"
A.a8(this.a).aI(x,null)}},
$S:12}
C.cL6.prototype={
$0(){var x,w=null,v=this.b,u=A.a8(v).c
u===$&&A.b()
if(u.bX())A.a8(v).M(w)
else{x=this.a.gL().E($.eV(),y.B)
if(!this.c)A.a8(v).aI("/login",w)
else if(x===B.dS)A.a8(v).aI("/student/home",w)
else A.a8(v).aI("/admin/home",w)}},
$S:0}
C.cL7.prototype={
$0(){var x=this.a
return x.Cm(x.w.a.a)},
$S:0}
C.cL8.prototype={
$1(d){return this.a.Cm(d)},
$S:8}
C.cL9.prototype={
$0(){var x=this.a
return x.Cm(x.w.a.a)},
$S:0}
C.cLa.prototype={
$0(){return A.a8(this.a).aI("/login",null)},
$S:0}
C.cL0.prototype={
$0(){var x=this.a.c
x.toString
return A.a8(x).b4("/admin/receipts/"+this.b.a,null,y.q)},
$S:0};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(C.Jb,A.jV)
x(C.aUi,A.jK)
w(A.iD,[C.cLc,C.cL8])
w(A.jt,[C.cL1,C.cL2,C.cL3,C.cL4,C.cL5,C.cL6,C.cL7,C.cL9,C.cLa,C.cL0])
x(C.cLb,A.ju)})()
A.k7(b.typeUniverse,JSON.parse('{"Jb":{"aj":[],"v":[]},"aUi":{"an":["Jb"]}}'))
var y={F:A.av("i7"),B:A.av("na"),u:A.av("a3<v>"),E:A.av("a0"),w:A.av("e"),b:A.av("@"),q:A.av("a0?"),x:A.av("e?"),v:A.av("~")};(function constants(){D.d8g=new A.h("Sign In to Live-Verify on Cloud Ledger",null,null,null,null,null,null,null,null,null,null)
D.dsz=new A.h("Open Full Receipt",null,null,null,null,null,null,null,null,null,null)
D.du_=new A.h("Verify on Cloud Ledger",null,null,null,null,null,null,null,null,null,null)})()};
(a=>{a["NoOQI15i13tk72h9yWtyAMcG3Jw="]=a.current})($__dart_deferred_initializers__);