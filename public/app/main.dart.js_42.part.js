((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,B,C={
emx(d,e,f,g,h,i){return new C.J0(h,g,f,d,e,i,null)},
J0:function J0(d,e,f,g,h,i,j){var _=this
_.d=d
_.e=e
_.f=f
_.r=g
_.w=h
_.x=i
_.a=j},
aTR:function aTR(d){var _=this
_.w=d
_.x=!1
_.z=_.y=null
_.Q=!1
_.d=$
_.c=_.a=null},
cKb:function cKb(d){this.a=d},
cK0:function cK0(d){this.a=d},
cK1:function cK1(d){this.a=d},
cK2:function cK2(d,e,f){this.a=d
this.b=e
this.c=f},
cK3:function cK3(d,e){this.a=d
this.b=e},
cK4:function cK4(d,e){this.a=d
this.b=e},
cKa:function cKa(d){this.a=d},
cK5:function cK5(d,e,f){this.a=d
this.b=e
this.c=f},
cK6:function cK6(d){this.a=d},
cK7:function cK7(d){this.a=d},
cK8:function cK8(d){this.a=d},
cK9:function cK9(d){this.a=d},
cK_:function cK_(d,e){this.a=d
this.b=e}},D,E,F
J=c[1]
A=c[0]
B=c[2]
C=a.updateHolder(c[16],C)
D=c[64]
E=c[63]
F=c[36]
C.J0.prototype={
a9(){return new C.aTR(new A.az(B.au,$.aA()))},
gvu(){return this.r}}
C.aTR.prototype={
av(){var x,w=this
w.aF()
x=w.a.d
if(x==null)x=""
w.w.saj(x)
$.aT.fr$.push(new C.cKb(w))},
u(){var x=this.w
x.U$=$.aA()
x.a_$=0
this.az()},
Cl(d){return this.bNq(d)},
bNp(){return this.Cl(null)},
bNq(a6){var x=0,w=A.n(y.v),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5
var $async$Cl=A.j(function(a7,a8){if(a7===1){t.push(a8)
x=u}for(;;)switch(x){case 0:a3=$.f
a4=(a3==null?$.f=$.H():a3).C("[DEFAULT]")
a3=$.a4()
A.C(a4,a3,!0)
if(A.b0(new A.G(a4)).gbt()==null){s.q(new C.cK0(s))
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
break}s.q(new C.cK1(s))
u=4
e={}
e.a=null
a0=$.f
a4=(a0==null?$.f=$.H():a0).C("[DEFAULT]")
A.C(a4,a3,!0)
o=A.a1(new A.G(a4)).n("libraries").v(r).n("receipts")
a3=null
x=f&&J.a8(p)!==0&&!J.px(p,"rec_")?7:9
break
case 7:x=10
return A.d(o.v(p).V(),$async$Cl)
case 10:n=a8
if(n.gaN()&&n.F()!=null){a3=n.F()
a3.toString
m=A.cQ(a3,y.w,y.b)
J.K(m,"id",n.gad())
a1=A.Qo(m)
e.a=a1
m=a1}else m=a3
x=8
break
case 9:m=a3
case 8:x=m==null&&J.a8(q)!==0?11:12
break
case 11:x=13
return A.d(J.a32(o,"receiptNumber",q).cv(1).V(),$async$Cl)
case 13:l=a8
if(l.ga3().length!==0){k=B.h.ga5(l.ga3())
j=A.cQ(k.F(),y.w,y.b)
J.K(j,"id",k.gad())
e.a=A.Qo(j)}case 12:if(s.c==null){x=1
break}s.q(new C.cK2(e,s,q))
u=2
x=6
break
case 4:u=3
a5=t.pop()
m=A.ae(a5)
if(m instanceof A.of){i=m
if(s.c==null){x=1
break}s.q(new C.cK3(s,i))}else{h=m
if(s.c==null){x=1
break}s.q(new C.cK4(s,h))}x=6
break
case 3:x=2
break
case 6:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Cl,w)},
R(d){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i=this,h=null,g=A.D(d),f=$.f,e=(f==null?$.f=$.H():f).C("[DEFAULT]")
A.C(e,$.a4(),!0)
x=A.b0(new A.G(e)).gbt()!=null
f=i.a.x
if(f==null)f=""
w=f.toLowerCase()
v=w==="voided"||w==="cancelled"
f=A.a9(d).c
f===$&&A.b()
f=f.bV()
u=A.aq(d,B.Q,y.F)
u=u==null?h:u.gasA()
u=A.c(u==null?"Receipt Verification":u,h,h,h,h,h,h,h,h,h)
u=A.dc(h,h,h,!0,!0,h,h,1,h,h,h,!1,h,!1,h,h,A.aL(h,h,h,B.c0,h,h,new C.cK5(i,d,x),h,h,h,h,h),h,!0,h,h,h,h,h,u,h,h,h,1,h,!0)
t=y.u
s=A.a([],t)
if(i.x)s.push(B.alo)
else{r=i.y
if(r!=null)s.push(i.bfb(g,r))
else{r=A.a([],t)
q=i.z
if(q!=null){p=g.ax
o=p.id
if(o==null)o=p.fy
n=A.i(14)
m=p.k1
l=m==null
k=A.V(B.hV,l?p.go:m,h,h,h,h)
r.push(A.r(h,A.q(A.a([k,B.aj,A.E(A.c(q,h,h,h,h,h,A.z(h,h,l?p.go:m,h,h,h,h,h,h,h,h,h,h,h,B.W,h,h,!0,h,h,h,h,h,h,h,h),h,h,h),1,h)],t),B.k,B.f,B.i,0,h,h),B.m,h,h,new A.u(o,h,h,n,h,h,B.p),h,h,h,B.ed,B.bv,h,h,h))}q=i.a.d
if((q==null?"":q).length!==0){j=v?B.a5:g.ax.b
q=A.i(18)
p=j.k(0.35)
o=A.V(v?B.cF:B.hD,j,h,h,h,30)
n=v?"QR Status: Cancelled":"QR Receipt Summary"
m=g.ok.w
o=A.a([A.q(A.a([o,B.aj,A.E(A.c(n,h,h,h,h,h,m==null?h:m.aT(B.w),h,h,h),1,h)],t),B.k,B.f,B.i,0,h,h),B.eM],t)
n=i.a.d
if((n==null?"":n).length!==0){n.toString
o.push(i.z5("Receipt #",n))}n=i.a.r
if((n==null?"":n).length!==0){n.toString
o.push(i.z5("Amount","\u20b9"+n))}n=i.a.w
if((n==null?"":n).length!==0){n.toString
o.push(i.z5("Issued Date",n))}n=i.a.x
if((n==null?"":n).length!==0)o.push(i.z5("Status",n.toUpperCase()))
r.push(A.bJ(new A.P(B.a4,A.y(o,B.x,h,B.f,B.i,0,B.n),h),h,h,0,h,h,new A.ao(q,new A.aK(p,1,B.X,-1))))}B.h.B(s,r)}}s.push(B.R)
if(x)B.h.B(s,A.a([A.bl(h,B.a8,!1,h,!0,B.y,h,A.bn(),i.w,h,h,h,h,h,2,A.c0(h,new A.eS(4,A.i(12),B.dS),h,h,h,h,h,h,!0,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,"e.g. REC-2026-0042",h,h,h,h,h,h,h,h,"Receipt Number",!0,!0,!1,h,h,h,h,h,h,h,h,A.aL(h,h,h,E.a28,h,h,new C.cK6(i),h,h,h,"Verify on Cloud Ledger",h),h,h,h,h,h),B.F,!0,h,!0,h,!1,h,B.al,h,h,h,h,h,h,h,h,1,h,h,!1,"\u2022",h,h,h,new C.cK7(i),h,!1,h,h,!1,h,!0,h,B.a4,h,h,h,h,h,h,h,h,h,h,h,h,!0,B.N,h,B.P,h,h,h,h),B.ab,A.bi(F.a1R,D.dsP,new C.cK8(i),h)],t))
else B.h.B(s,A.a([A.bS(B.a1l,D.d7q,new C.cK9(d),h)],t))
return A.e1(f,A.cr(u,h,A.aF(A.bQ(new A.cl(B.Ur,A.y(s,B.aZ,h,B.f,B.i,0,B.n),h),h,B.F,h,B.a4,h,h,B.ap),h,h),h,!1,h,h),new C.cKa(d),y.E)},
bfb(d,e){var x,w,v,u=this,t=null,s="dd MMM yyyy",r=e.id===B.nw,q=r?B.a5:B.Y,p=A.i(18),o=q.k(0.45),n=A.V(r?B.lX:B.er,q,t,t,t,32),m=r?"VOID / CANCELLED RECEIPT":"Official Verified Receipt",l=d.ok,k=l.w
if(k==null)k=t
else k=k.hj(r?B.hh:B.cu,B.w)
k=A.c(m,t,t,t,t,t,k,t,t,t)
l=l.Q
if(l==null)m=t
else{m=d.ax
x=m.rx
m=l.bi(x==null?m.k3:x)}l=y.u
m=A.q(A.a([n,B.a7,A.E(A.y(A.a([k,A.c("Verified live against Cloud Ledger",t,t,t,t,t,m,t,t,t)],l),B.x,t,B.f,B.i,0,B.n),1,t)],l),B.k,B.f,B.i,0,t,t)
k=u.z5("Receipt #",e.c)
n=u.z5("Amount","\u20b9"+B.l.P(e.r,0))
x=u.z5("Payment Method",e.w)
w=A.aD(s,t)
v=e.k1
return A.bJ(new A.P(B.a4,A.y(A.a([m,B.eM,k,n,x,u.z5("Issued On",w.a2(v==null?e.x:v)),u.z5("Validity",A.aD(s,t).a2(e.x)+" \u2013 "+A.aD(s,t).a2(e.y)),B.R,A.bg(A.bi(B.a1E,D.drn,new C.cK_(u,e),t),t,1/0)],l),B.x,t,B.f,B.i,0,B.n),t),t,t,0,t,t,new A.ao(p,new A.aK(o,1.5,B.X,-1)))},
z5(d,e){var x=null
return new A.P(B.ig,A.q(A.a([A.c(d,x,x,x,x,x,B.tn,x,x,x),new A.da(1,B.bi,A.c(e,x,x,x,x,x,B.i3,B.jD,x,x),x)],y.u),B.k,B.aA,B.i,0,x,x),x)}}
var z=a.updateTypes([])
C.cKb.prototype={
$1(d){return this.a.bNp()},
$S:9}
C.cK0.prototype={
$0(){var x=this.a
x.x=!1
x.Q=!0},
$S:0}
C.cK1.prototype={
$0(){var x=this.a
x.x=!0
x.z=null
x.Q=!1},
$S:0}
C.cK2.prototype={
$0(){var x,w=this.b
w.x=!1
x=this.a.a
w.y=x
w.z=x==null?'No matching receipt found on the Cloud Ledger for "'+this.c+'".':null},
$S:0}
C.cK3.prototype={
$0(){var x,w=this.a
w.x=!1
x=this.b
if(x.c==="permission-denied")w.Q=!0
else{x=x.b
w.z=x==null?"Failed to verify receipt.":x}},
$S:0}
C.cK4.prototype={
$0(){var x=this.a
x.x=!1
x.z="Unable to verify receipt: "+A.t(this.b)},
$S:0}
C.cKa.prototype={
$2(d,e){var x,w
if(!d){x=$.f
w=(x==null?$.f=$.H():x).C("[DEFAULT]")
A.C(w,$.a4(),!0)
x=A.b0(new A.G(w)).gbt()==null?"/login":"/admin/home"
A.a9(this.a).aI(x,null)}},
$S:12}
C.cK5.prototype={
$0(){var x,w=null,v=this.b,u=A.a9(v).c
u===$&&A.b()
if(u.bV())A.a9(v).N(w)
else{x=this.a.gL().E($.eU(),y.B)
if(!this.c)A.a9(v).aI("/login",w)
else if(x===B.dR)A.a9(v).aI("/student/home",w)
else A.a9(v).aI("/admin/home",w)}},
$S:0}
C.cK6.prototype={
$0(){var x=this.a
return x.Cl(x.w.a.a)},
$S:0}
C.cK7.prototype={
$1(d){return this.a.Cl(d)},
$S:8}
C.cK8.prototype={
$0(){var x=this.a
return x.Cl(x.w.a.a)},
$S:0}
C.cK9.prototype={
$0(){return A.a9(this.a).aI("/login",null)},
$S:0}
C.cK_.prototype={
$0(){var x=this.a.c
x.toString
return A.a9(x).b2("/admin/receipts/"+this.b.a,null,y.q)},
$S:0};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(C.J0,A.jT)
x(C.aTR,A.jJ)
w(A.iy,[C.cKb,C.cK7])
w(A.jq,[C.cK0,C.cK1,C.cK2,C.cK3,C.cK4,C.cK5,C.cK6,C.cK8,C.cK9,C.cK_])
x(C.cKa,A.jr)})()
A.k5(b.typeUniverse,JSON.parse('{"J0":{"aj":[],"v":[]},"aTR":{"am":["J0"]}}'))
var y={F:A.aw("i4"),B:A.aw("n7"),u:A.aw("a3<v>"),E:A.aw("a_"),w:A.aw("e"),b:A.aw("@"),q:A.aw("a_?"),x:A.aw("e?"),v:A.aw("~")};(function constants(){D.d7q=new A.h("Sign In to Live-Verify on Cloud Ledger",null,null,null,null,null,null,null,null,null,null)
D.drn=new A.h("Open Full Receipt",null,null,null,null,null,null,null,null,null,null)
D.dsP=new A.h("Verify on Cloud Ledger",null,null,null,null,null,null,null,null,null,null)})()};
(a=>{a["5ggpCfOohnWONvpotJ3oKz/ZY4g="]=a.current})($__dart_deferred_initializers__);