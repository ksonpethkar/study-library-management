((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,C,E,B={
dQf(){return new B.Hf(null)},
vB:function vB(d,e,f){this.a=d
this.b=e
this.c=f},
Hf:function Hf(d){this.a=d},
aKy:function aKy(d){var _=this
_.w="All"
_.x=d
_.d=$
_.c=_.a=null},
cty:function cty(d,e){this.a=d
this.b=e},
ctw:function ctw(d){this.a=d},
ctx:function ctx(d){this.a=d},
ctE:function ctE(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
ctD:function ctD(d,e,f,g,h){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h},
ctA:function ctA(d){this.a=d},
ctz:function ctz(){},
ctB:function ctB(d){this.a=d},
ctC:function ctC(d){this.a=d},
ctV:function ctV(d){this.a=d},
ctU:function ctU(d){this.a=d},
ctW:function ctW(){},
cu1:function cu1(d){this.a=d},
ctX:function ctX(d){this.a=d},
ctY:function ctY(d,e){this.a=d
this.b=e},
cu_:function cu_(d){this.a=d},
ctT:function ctT(d,e){this.a=d
this.b=e},
ctZ:function ctZ(){},
cu0:function cu0(d,e,f){this.a=d
this.b=e
this.c=f},
ctS:function ctS(d,e,f){this.a=d
this.b=e
this.c=f},
ctR:function ctR(d,e,f){this.a=d
this.b=e
this.c=f},
ctI:function ctI(){},
ctJ:function ctJ(){},
ctK:function ctK(){},
ctL:function ctL(){},
ctM:function ctM(){},
ctN:function ctN(){},
ctQ:function ctQ(d){this.a=d},
ctF:function ctF(){},
ctP:function ctP(){},
ctO:function ctO(d,e){this.a=d
this.b=e},
ctG:function ctG(d,e,f){this.a=d
this.b=e
this.c=f},
ctH:function ctH(d,e){this.a=d
this.b=e}},D
J=c[1]
A=c[0]
C=c[2]
E=c[19]
B=a.updateHolder(c[14],B)
D=c[25]
B.vB.prototype={
I(){return this.c.$0()},
gad(){return this.a}}
B.Hf.prototype={
a6(){return new B.aKy(A.a(["All","Students","Receipts & Payments","Plans","Sections","Announcements"],y.s))}}
B.aKy.prototype={
A3(d,e){return this.brs(d,e)},
brs(c5,c6){var x=0,w=A.n(y.H),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,c0,c1,c2,c3,c4
var $async$A3=A.j(function(c7,c8){if(c7===1){t.push(c8)
x=u}for(;;)switch(x){case 0:c0=s.gU().G($.aD(),y.T)
c1=c0==null?"":c0
if(J.ab(c1)===0){x=1
break}a5=c6.h(0,"type")
r=J.J(a5==null?"student":a5).toLowerCase()
q=null
switch(r){case"student":q="students"
break
case"receipt":q="receipts"
break
case"payment":q="payments"
break
case"section":q="sections"
break
case"plan":q="plans"
break
case"announcement":q="announcements"
break
default:q="students"}a5=y.f
a6=y.N
a7=y.z
p=A.d2(a5.b(c6.h(0,"originalData"))?A.d2(a5.a(c6.h(0,"originalData")),a6,a7):A.d2(c6,a6,a7),a6,a7)
J.hs(p,"deletedAt")
J.hs(p,"type")
J.hs(p,"libraryId")
J.hs(p,"displayName")
J.hs(p,"expiresAt")
J.hs(p,"deletedBy")
J.hs(p,"originalData")
J.hs(p,"linkedPayments")
if(J.p(r,"plan"))J.U(p,"deletedAt",null)
x=J.p(r,"student")&&J.o(p,"seatId")!=null?3:4
break
case 3:a8=A.b7(J.o(p,"seatId"))
a9=$.h
b0=(a9==null?$.h=$.M():a9).D("[DEFAULT]")
A.G(b0,$.a9(),!0)
x=5
return A.d(A.a4(new A.L(b0)).n("libraries").v(c1).n("students").bq(0,"seatId",a8).bq(0,"membershipStatus","active").a_(),$async$A3)
case 5:b1=c8
x=b1.ga3().length!==0?6:7
break
case 6:b2=C.h.ga5(b1.ga3()).I().h(0,"name")
if(b2==null)b2="another student"
a9=s.c
if(a9==null){x=1
break}x=8
return A.d(A.bM(null,null,!0,null,new B.cty(a8,b2),a9,null,!0,!0,y.y),$async$A3)
case 8:if(c8!==!0){x=1
break}J.U(p,"seatId",null)
case 7:case 4:u=10
a9=$.h
b0=(a9==null?$.h=$.M():a9).D("[DEFAULT]")
a9=$.a9()
A.G(b0,a9,!0)
b3=A.a4(new A.L(b0))
o=A.fl(b3,b3.gcB().e1())
b3=$.h
b0=(b3==null?$.h=$.M():b3).D("[DEFAULT]")
A.G(b0,a9,!0)
n=A.a4(new A.L(b0)).n("libraries").v(c1).n(q).v(c5)
b3=$.h
b0=(b3==null?$.h=$.M():b3).D("[DEFAULT]")
A.G(b0,a9,!0)
m=A.a4(new A.L(b0)).n("libraries").v(c1).n("recycle_bin").v(c5)
b3=y.P
o.i8(n,p,A.dt(!0),b3)
o.b.js(m.gbT())
if(J.p(r,"receipt")){b4=A.bc(c6.h(0,"amount"))
b5=b4==null?null:b4
l=b5==null?0:b5
b4=J.o(p,"status")
k=J.J(b4==null?"active":b4).toLowerCase()
if(l>0&&!J.p(k,"voided")){b4=$.h
b0=(b4==null?$.h=$.M():b4).D("[DEFAULT]")
A.G(b0,a9,!0)
A.axa(o,A.a4(new A.L(b0)),c1,l,1,J.o(p,"createdAt"))}j=c6.h(0,"linkedPayments")
if(y.j.b(j))for(a9=J.bD(j);a9.E();){i=a9.gY()
if(!a5.b(i))continue
h=A.d2(i,a6,a7)
b4=J.o(h,"id")
g=J.J(b4==null?"":b4)
b4=J.ab(g)
b6=$.h
if(b4!==0){b0=(b6==null?$.h=$.M():b6).D("[DEFAULT]")
A.G(b0,$.a9(),!0)
b7=A.a4(new A.L(b0)).n("libraries").v(c1).n("payments").v(g)}else{b0=(b6==null?$.h=$.M():b6).D("[DEFAULT]")
A.G(b0,$.a9(),!0)
b7=A.a4(new A.L(b0)).n("libraries").v(c1).n("payments").fQ()}f=b7
J.U(h,"id",C.h.gam(f.a.b.a))
J.U(h,"aggregateSyncedByClient",!0)
o.i8(f,h,A.dt(!0),b3)}}x=J.p(r,"payment")?13:14
break
case 13:a5=A.bc(c6.h(0,"amount"))
l=a5==null?null:a5
e=l==null?0:l
d=A.D(c6.h(0,"studentId"))
a5=A.D(c6.h(0,"status"))
if(a5==null)a5=""
a0=a5.toLowerCase()
if(e>0&&!J.p(a0,"voided")&&!J.p(a0,"cancelled")&&!J.p(a0,"refunded")){J.U(p,"aggregateSyncedByClient",!0)
o.i8(n,p,A.dt(!0),b3)
a5=$.h
b0=(a5==null?$.h=$.M():a5).D("[DEFAULT]")
A.G(b0,$.a9(),!0)
a5=A.a4(new A.L(b0))
a7=J.o(p,"date")
if(a7==null)a7=J.o(p,"createdAt")
A.axa(o,a5,c1,e,1,a7)}x=e>0&&d!=null&&d.length!==0&&!J.p(a0,"voided")&&!J.p(a0,"refunded")?15:16
break
case 15:u=18
a5=$.h
b0=(a5==null?$.h=$.M():a5).D("[DEFAULT]")
A.G(b0,$.a9(),!0)
x=21
return A.d(A.a4(new A.L(b0)).n("libraries").v(c1).n("students").v(d).a_(),$async$A3)
case 21:a1=c8
if(a1.gb2()){a5=a1.I()
a5=A.bc(a5==null?null:a5.h(0,"pendingDueBalance"))
b8=a5==null?null:a5
a2=b8==null?0:b8
a3=C.l.aa(a2-e,0,1/0)
a5=a1.gc4()
a7=$.aX().aj()
o.dX(a5,A.N(["pendingDueBalance",a3,"updatedAt",new A.ai(a7,a7)],a6,y.K),b3)}u=10
x=20
break
case 18:u=17
c2=t.pop()
x=20
break
case 17:x=10
break
case 20:case 16:case 14:x=22
return A.d(o.b.dE(),$async$A3)
case 22:u=24
a5=$.h
b0=(a5==null?$.h=$.M():a5).D("[DEFAULT]")
A.G(b0,$.a9(),!0)
x=27
return A.d(A.a4(new A.L(b0)).n("recycle_bin").v(c5).a.aG(),$async$A3)
case 27:u=10
x=26
break
case 24:u=23
c3=t.pop()
x=26
break
case 23:x=10
break
case 26:a5=s.c
if(a5!=null)a5.L(y.q).f.a2(A.aR(null,null,null,C.V,C.aa,C.z,null,A.c("Restored "+r.toUpperCase()+" successfully! \u2713",null,null,null,null,null,null,null,null),null,C.L,null,null,null,null,null,null,null,null,null,null))
u=2
x=12
break
case 10:u=9
c4=t.pop()
a4=A.aa(c4)
a5=s.c
if(a5!=null)A.cq(a5,a4,"student")
x=12
break
case 9:x=2
break
case 12:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$A3,w)},
azJ(d,e,f,g){var x=null
return A.bM(x,x,!0,x,new B.ctE(new A.ay(C.at,$.ax()),f,g,e),d,x,!0,!0,y.y)},
Hl(d){return this.b7i(d)},
b7i(d){var x=0,w=A.n(y.H),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i
var $async$Hl=A.j(function(e,f){if(e===1){t.push(f)
x=u}for(;;)switch(x){case 0:l=s.gU().G($.aD(),y.T)
k=l==null?"":l
if(J.ab(k)===0){x=1
break}p=s.c
p.toString
x=3
return A.d(s.azJ(p,"This will permanently destroy this record. This action cannot be undone.","DELETE","Delete Forever?"),$async$Hl)
case 3:if(f!==!0){x=1
break}u=5
p=$.h
o=(p==null?$.h=$.M():p).D("[DEFAULT]")
p=$.a9()
A.G(o,p,!0)
n=A.a4(new A.L(o))
r=A.fl(n,n.gcB().e1())
n=$.h
o=(n==null?$.h=$.M():n).D("[DEFAULT]")
A.G(o,p,!0)
n=A.a4(new A.L(o)).n("libraries").v(k).n("recycle_bin").v(d)
r.b.js(n.gbT())
n=$.h
o=(n==null?$.h=$.M():n).D("[DEFAULT]")
A.G(o,p,!0)
n=A.a4(new A.L(o)).n("libraries").v(k).n("plans").v(d)
r.b.js(n.gbT())
x=8
return A.d(r.b.dE(),$async$Hl)
case 8:u=10
n=$.h
o=(n==null?$.h=$.M():n).D("[DEFAULT]")
A.G(o,p,!0)
x=13
return A.d(A.a4(new A.L(o)).n("recycle_bin").v(d).a.aG(),$async$Hl)
case 13:u=5
x=12
break
case 10:u=9
j=t.pop()
x=12
break
case 9:x=5
break
case 12:p=s.c
if(p!=null)p.L(y.q).f.a2(D.ch6)
u=2
x=7
break
case 5:u=4
i=t.pop()
q=A.aa(i)
p=s.c
if(p!=null)A.Rg(p,q)
x=7
break
case 4:x=2
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Hl,w)},
x_(d){return this.b8S(d)},
b8S(a2){var x=0,w=A.n(y.H),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1
var $async$x_=A.j(function(a3,a4){if(a3===1){t.push(a4)
x=u}for(;;)switch(x){case 0:d=s.c
d.toString
x=3
return A.d(s.azJ(d,"This will permanently destroy ALL items in the recycle bin. No data can be restored afterwards.","EMPTY","Empty Recycle Bin?"),$async$x_)
case 3:if(a4!==!0){x=1
break}u=5
d=$.h
i=(d==null?$.h=$.M():d).D("[DEFAULT]")
d=$.a9()
A.G(i,d,!0)
x=8
return A.d(A.a4(new A.L(i)).n("libraries").v(a2).n("recycle_bin").a_(),$async$x_)
case 8:r=a4
h=$.h
i=(h==null?$.h=$.M():h).D("[DEFAULT]")
A.G(i,d,!0)
d=A.a4(new A.L(i))
q=A.fl(d,d.gcB().e1())
for(d=r.ga3(),h=d.length,g=0;g<d.length;d.length===h||(0,A.a_)(d),++g){p=d[g]
f=p.gc4()
q.b.js(f.gbT())}d=$.h
i=(d==null?$.h=$.M():d).D("[DEFAULT]")
A.G(i,$.a9(),!0)
x=9
return A.d(A.a4(new A.L(i)).n("libraries").v(a2).n("plans").a_(),$async$x_)
case 9:o=a4
for(d=o.ga3(),h=d.length,g=0;g<d.length;d.length===h||(0,A.a_)(d),++g){n=d[g]
if(n.I().h(0,"deletedAt")!=null){f=n.gc4()
q.b.js(f.gbT())}}x=10
return A.d(q.b.dE(),$async$x_)
case 10:u=12
d=$.h
i=(d==null?$.h=$.M():d).D("[DEFAULT]")
d=$.a9()
A.G(i,d,!0)
x=15
return A.d(A.a4(new A.L(i)).n("recycle_bin").bq(0,"libraryId",a2).a_(),$async$x_)
case 15:m=a4
h=$.h
i=(h==null?$.h=$.M():h).D("[DEFAULT]")
A.G(i,d,!0)
d=A.a4(new A.L(i))
l=A.fl(d,d.gcB().e1())
for(d=m.ga3(),h=d.length,g=0;g<d.length;d.length===h||(0,A.a_)(d),++g){k=d[g]
f=k.gc4()
l.b.js(f.gbT())}x=16
return A.d(l.b.dE(),$async$x_)
case 16:u=5
x=14
break
case 12:u=11
a0=t.pop()
x=14
break
case 11:x=5
break
case 14:d=s.c
if(d!=null)d.L(y.q).f.a2(D.chM)
u=2
x=7
break
case 5:u=4
a1=t.pop()
j=A.aa(a1)
d=s.c
if(d!=null)A.cq(d,j,"student")
x=7
break
case 4:x=2
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$x_,w)},
P(d){var x,w,v,u,t,s,r,q,p=this,o=null,n="[DEFAULT]",m="libraries",l="recycle_bin",k=p.gU().a4($.aD(),y.T)
if(k==null)k=""
if(k.length===0)return A.h4(!1,A.ch(A.cv(o,o,o,!0,!0,o,o,1,o,o,o,!1,o,!1,o,o,A.aK(o,o,o,C.bI,o,o,new B.ctU(d),o,o,o,"Back",o),o,!0,o,o,o,o,o,D.Vo,o,o,o,1,o,!0),o,E.RN,o,!1,o,o),new B.ctV(d),y.K)
x=$.h
w=(x==null?$.h=$.M():x).D(n)
x=$.a9()
A.G(w,x,!0)
v=A.a4(new A.L(w)).n(m).v(k).n(l).cQ()
u=$.h
w=(u==null?$.h=$.M():u).D(n)
A.G(w,x,!0)
t=A.a4(new A.L(w)).n(m).v(k).n("plans").cQ()
u=$.h
w=(u==null?$.h=$.M():u).D(n)
A.G(w,x,!0)
s=A.a4(new A.L(w)).n(l).bq(0,"libraryId",k).cQ().EZ(new B.ctW())
x=A.aK(o,o,o,C.bI,o,o,new B.ctX(d),o,o,o,"Back",o)
u=A.a([A.em(D.aVq,D.cOY,new B.ctY(p,k),o)],y.p)
r=p.x
q=A.ac(r).i("X<1,jn>")
r=A.Z(new A.X(r,new B.ctZ(),q),q.i("aJ.E"))
return A.h4(!1,A.aq7(A.ch(A.cv(u,o,o,!0,!0,o,A.xh(o,o,o,2,!0,o,o,o,new B.cu_(p),o,C.kZ,r,o,o),1,o,o,o,!1,o,!1,o,o,x,o,!0,o,o,o,o,o,D.Vo,o,o,o,1,o,!0),o,A.hz(new B.cu0(p,t,s),o,v,y.C),o,!1,o,o),6),new B.cu1(d),y.K)}}
var z=a.updateTypes(["a8(vB)","F(vB,vB)"])
B.cty.prototype={
$1(d){var x=null,w=A.c('Desk "'+this.a+'" is currently assigned to active student "'+A.q(this.b)+'".\n\nTo prevent a double-booking collision, would you like to restore this student with an unassigned seat status?',x,x,x,x,x,x,x,x)
return A.c6(A.a([A.bi(C.b1,x,x,x,new B.ctw(d),x,x),A.ct(D.cvD,new B.ctx(d),x)],y.p),x,x,w,x,x,x,D.cc2,x)},
$S:5}
B.ctw.prototype={
$0(){A.a7(this.a,!1).R(!1)
return null},
$S:0}
B.ctx.prototype={
$0(){A.a7(this.a,!1).R(!0)
return null},
$S:0}
B.ctE.prototype={
$1(d){var x=this
return new A.fJ(new B.ctD(x.a,x.b,x.c,x.d,d),null)},
$S:21}
B.ctD.prototype={
$2(d,e){var x,w,v,u=this,t=null,s=u.a,r=C.d.p(s.a.a),q=u.b,p=A.c(u.c,t,t,t,t,C.bJ,t,t,t),o=y.p
s=A.z(A.a([A.c(u.d,t,t,t,t,t,t,t,t),C.Q,A.c('To confirm, please type "'+q+'" below:',t,t,t,t,A.A(t,t,A.H(d).ax.fy,t,t,t,t,t,t,t,t,t,t,t,C.a1,t,t,!0,t,t,t,t,t,t,t,t),t,t,t),C.O,A.bN(t,C.ah,!0,t,!0,C.z,t,A.bO(),s,t,t,t,t,t,2,A.ca(t,C.T,t,C.cx,t,t,t,t,!0,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,q,t,t,t,t,t,t,t,t,t,!0,!0,!1,t,t,t,t,t,t,t,t,t,t,t,t,t,t),C.H,!0,t,!0,t,!1,t,C.aw,t,t,t,t,t,t,t,t,1,t,t,!1,"\u2022",t,new B.ctA(e),t,t,t,!1,t,t,!1,t,!0,t,C.ac,t,t,t,t,t,t,t,t,t,t,t,t,!0,C.N,t,C.R,t,t,t,t)],o),C.x,t,C.f,C.C,0,C.o)
x=u.e
w=A.bi(C.b1,t,t,t,new B.ctB(x),t,t)
v=A.b3(C.a7,t,t,t,t,t,t,t,t)
return A.c6(A.a([w,A.ct(D.cOu,r.toUpperCase()===q?new B.ctC(x):t,v)],o),t,t,s,t,D.aLr,t,p,t)},
$S:37}
B.ctA.prototype={
$1(d){return this.a.$1(new B.ctz())},
$S:8}
B.ctz.prototype={
$0(){},
$S:0}
B.ctB.prototype={
$0(){A.a7(this.a,!1).R(!1)
return null},
$S:0}
B.ctC.prototype={
$0(){A.a7(this.a,!1).R(!0)
return null},
$S:0}
B.ctV.prototype={
$2(d,e){var x,w
if(d)return
x=this.a
w=A.ae(x).c
w===$&&A.b()
if(w.cs())A.ae(x).R(null)
else A.ae(x).b5("/admin/home",null)},
$S:28}
B.ctU.prototype={
$0(){var x=this.a,w=A.ae(x).c
w===$&&A.b()
return w.cs()?A.ae(x).R(null):A.ae(x).b5("/admin/home",null)},
$S:0}
B.ctW.prototype={
$1(d){A.f5().$1("Global bin query note: "+A.q(d))},
$S:6}
B.cu1.prototype={
$2(d,e){var x,w
if(d)return
x=this.a
w=A.ae(x).c
w===$&&A.b()
if(w.cs())A.ae(x).R(null)
else A.ae(x).b5("/admin/home",null)},
$S:28}
B.ctX.prototype={
$0(){var x=this.a,w=A.ae(x).c
w===$&&A.b()
return w.cs()?A.ae(x).R(null):A.ae(x).b5("/admin/home",null)},
$S:0}
B.ctY.prototype={
$0(){return this.a.x_(this.b)},
$S:0}
B.cu_.prototype={
$1(d){var x=this.a
x.u(new B.ctT(x,d))},
$S:29}
B.ctT.prototype={
$0(){var x=this.a
x.w=x.x[this.b]},
$S:0}
B.ctZ.prototype={
$1(d){return A.pb(null,null,d)},
$S:1863}
B.cu0.prototype={
$2(d,e){var x=null,w=e.c
if(w!=null)return A.aF(new A.S(C.bE,A.z(A.a([D.aT6,C.E,A.c(A.jt(w,x),x,x,x,x,C.Ex,C.aj,x,x)],y.p),C.k,x,C.f,C.C,0,C.o),x),x,x)
return A.hz(new B.ctS(this.a,this.c,e),x,this.b,y.C)},
$S:90}
B.ctS.prototype={
$2(d,e){return A.hz(new B.ctR(this.a,this.c,e),null,this.b,y.C)},
$S:334}
B.ctR.prototype={
$2(d,a0){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j=null,i="originalData",h="type",g="name",f={},e=this.b
if(e.a===C.fa&&e.b==null)return C.ba
x=y.N
w=A.I(x,y.v)
e=e.b
if(e!=null)for(e=e.ga3(),v=e.length,u=y.f,t=y.z,s=0;s<e.length;e.length===v||(0,A.a_)(e),++s){r=e[s]
q=r.I()
if(u.b(q.h(0,i))){p=u.a(q.h(0,i)).fO(0,x,t)
o=A.qO(j,j,x,t)
o.B(0,p)
o.B(0,q)
n=o}else n=q
p=n.h(0,h)
p=J.J(p==null?"student":p)
w.j(0,r.gad(),new B.vB(r.gad(),p.toLowerCase(),n))}e=this.c.b
if(e!=null)for(e=e.ga3(),v=e.length,u=y.z,s=0;s<e.length;e.length===v||(0,A.a_)(e),++s){r=e[s]
m=r.I()
if(m.h(0,"deletedAt")!=null&&!w.au(r.gad())){t=A.qO(j,j,x,u)
t.B(0,m)
t.j(0,"id",r.gad())
t.j(0,h,"plan")
p=m.h(0,g)
t.j(0,g,p==null?"Plan":p)
p=m.h(0,g)
t.j(0,"displayName",p==null?"Plan":p)
w.j(0,r.gad(),new B.vB(r.gad(),"plan",t))}}e=a0.b
if(e!=null)for(e=e.ga3(),v=e.length,u=y.f,t=y.z,s=0;s<e.length;e.length===v||(0,A.a_)(e),++s){r=e[s]
if(!w.au(r.gad())){q=r.I()
if(u.b(q.h(0,i))){p=u.a(q.h(0,i)).fO(0,x,t)
o=A.qO(j,j,x,t)
o.B(0,p)
o.B(0,q)
n=o}else n=q
p=n.h(0,h)
p=J.J(p==null?"student":p)
w.j(0,r.gad(),new B.vB(r.gad(),p.toLowerCase(),n))}}e=w.$ti.i("cR<2>")
l=A.Z(new A.cR(w,e),e.i("P.E"))
C.h.cK(l,new B.ctI())
f.a=null
e=this.a
x=e.w
if(x==="Students"){x=A.ac(l).i("av<1>")
k=A.Z(new A.av(l,new B.ctJ(),x),x.i("P.E"))
f.a=k
x=k}else if(x==="Receipts & Payments"||x==="Receipts"||x==="Payments"){x=A.ac(l).i("av<1>")
k=A.Z(new A.av(l,new B.ctK(),x),x.i("P.E"))
f.a=k
x=k}else if(x==="Plans"){x=A.ac(l).i("av<1>")
k=A.Z(new A.av(l,new B.ctL(),x),x.i("P.E"))
f.a=k
x=k}else if(x==="Sections"){x=A.ac(l).i("av<1>")
k=A.Z(new A.av(l,new B.ctM(),x),x.i("P.E"))
f.a=k
x=k}else if(x==="Announcements"){x=A.ac(l).i("av<1>")
k=A.Z(new A.av(l,new B.ctN(),x),x.i("P.E"))
f.a=k
x=k}else{f.a=l
x=l}x=x.length
if(x===0){e=e.w
return new A.yo(C.kK,"No deleted "+(e==="All"?"items":e.toLowerCase())+" found!","Deleted items appear here for 30 days and can be restored anytime.",j,j,j)}return A.ki(A.lo(j,new B.ctO(f,e),x,C.i_,j,new B.ctP(),!1),new B.ctQ(e))},
$S:90}
B.ctI.prototype={
$2(d,e){var x,w,v,u="deletedAt",t=d.c.h(0,u),s=e.c.h(0,u)
if(t instanceof A.e_)x=A.eH(t.gbg())
else x=typeof t=="string"?A.dC(t):null
if(s instanceof A.e_)w=A.eH(s.gbg())
else w=typeof s=="string"?A.dC(s):null
v=x==null
if(v&&w==null)return 0
if(v)return 1
if(w==null)return-1
return w.b8(0,x)},
$S:z+1}
B.ctJ.prototype={
$1(d){return d.b==="student"},
$S:z+0}
B.ctK.prototype={
$1(d){var x=d.b
return x==="receipt"||x==="payment"},
$S:z+0}
B.ctL.prototype={
$1(d){return d.b==="plan"},
$S:z+0}
B.ctM.prototype={
$1(d){return d.b==="section"},
$S:z+0}
B.ctN.prototype={
$1(d){return d.b==="announcement"},
$S:z+0}
B.ctQ.prototype={
$0(){var x=0,w=A.n(y.H),v=this
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:v.a.u(new B.ctF())
x=2
return A.d(A.hg(C.nN,null,y.z),$async$$0)
case 2:return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
B.ctF.prototype={
$0(){},
$S:0}
B.ctP.prototype={
$2(d,e){return C.c_},
$S:87}
B.ctO.prototype={
$2(a4,a5){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f=null,e="displayName",d="paymentMethod",a0="name",a1=this.a.a[a5],a2=a1.c,a3=a1.b
switch(a3){case"receipt":x=a2.h(0,e)
if(x==null){w=a2.h(0,"receiptNumber")
x="Receipt #"+A.q(w==null?a1.a:w)}w=A.bc(a2.h(0,"amount"))
w=w==null?f:C.l.S(w,0)
w=A.q(w==null?0:w)
v=a2.h(0,d)
u="Amount: \u20b9"+w+" \u2022 Paid via: "+A.q(v==null?"Cash":v)
t=C.de
s=C.bn
break
case"payment":x=a2.h(0,e)
if(x==null){w=A.bc(a2.h(0,"amount"))
w=w==null?f:C.l.S(w,0)
x="Payment: \u20b9"+A.q(w==null?0:w)}w=a2.h(0,d)
if(w==null)w=a2.h(0,"method")
u="Method: "+A.q(w==null?"Cash":w)
t=C.iv
s=C.V
break
case"plan":x=a2.h(0,a0)
if(x==null)x="Plan"
w=A.q(a2.h(0,"price"))
v=A.q(a2.h(0,"duration"))
r=a2.h(0,"durationUnit")
u="Fee: \u20b9"+w+" \u2022 "+v+" "+A.q(r==null?"months":r)
t=C.t2
s=C.eM
break
case"section":x=a2.h(0,a0)
if(x==null)x="Section / Hall"
w=a2.h(0,"totalSeats")
u=A.q(w==null?"Configured":w)+" seats"
t=C.pZ
s=C.cd
break
case"announcement":x=a2.h(0,"title")
if(x==null)x="Announcement"
u=a2.h(0,"message")
if(u==null)u=""
t=C.hE
s=C.eN
break
case"student":default:x=a2.h(0,a0)
if(x==null)x="Student"
q=a2.h(0,"phone")
if(q==null)q=""
p=a2.h(0,"seatId")
if(p==null)p=""
w=J.eG(q)?"Phone: "+A.q(q):""
u=w+(J.eG(p)?" \u2022 Seat: "+A.q(p):"")
t=C.fq
s=C.bw
break}o=a2.h(0,"deletedAt")
n=""
m=30
if(o!=null){l=o instanceof A.e_?A.eH(o.gbg()):f
if(typeof o=="string")l=A.dC(o)
if(l!=null){n=A.aL("dd MMM yyyy",f).a9(l)
m=C.j.aa(30-C.j.af(new A.ad(Date.now(),0,!1).ca(l).a,864e8),0,30)}}w=A.cV(s.m(0.12),f,A.W(t,s,f,f,22),f,f,f)
v=A.c(x,f,f,f,f,C.dL,f,f,f)
r=y.p
k=A.a([],r)
if(u.length!==0)k.push(A.c(u,f,f,f,f,C.un,f,f,f))
k.push(C.d2)
j=s.m(0.15)
i=A.i(4)
i=A.a([A.w(f,A.c(a3.toUpperCase(),f,f,f,f,A.A(f,f,s,f,f,f,f,f,f,f,f,10,f,f,C.w,f,f,!0,f,f,f,f,f,f,f,f),f,f,f),C.n,f,f,new A.x(j,f,f,i,f,f,C.t),f,f,f,f,C.bK,f,f,f),C.D],r)
if(n.length!==0)i.push(A.c("Deleted: "+n,f,f,f,f,C.l0,f,f,f))
i.push(C.c0)
j=m<=5
h=j?C.nD:C.fk
g=A.i(4)
i.push(A.w(f,A.c(""+m+" days left",f,f,f,f,A.A(f,f,j?C.f8:C.bl,f,f,f,f,f,f,f,f,10,f,f,C.w,f,f,!0,f,f,f,f,f,f,f,f),f,f,f),C.n,f,f,new A.x(h,f,f,g,f,f,C.t),f,f,f,f,C.bK,f,f,f))
k.push(A.u(i,C.k,C.f,C.i,0,f,f))
i=this.b
return A.c_(!1,f,f,f,!0,f,f,f,!0,f,f,w,f,f,f,f,f,!1,f,f,f,f,f,A.z(k,C.x,f,C.f,C.i,0,C.o),f,f,v,f,A.u(A.a([A.aK(f,f,f,C.YC,f,f,new B.ctG(i,a1,a2),f,f,f,"Restore "+a3,f),A.aK(f,f,f,C.Yk,f,f,new B.ctH(i,a1),f,f,f,"Delete Forever",f)],r),C.k,C.f,C.C,0,f,f),f)},
$S:86}
B.ctG.prototype={
$0(){return this.a.A3(this.b.a,this.c)},
$S:0}
B.ctH.prototype={
$0(){return this.a.Hl(this.b.a)},
$S:0};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(B.vB,A.Y)
x(B.Hf,A.oD)
x(B.aKy,A.nR)
w(A.mb,[B.cty,B.ctE,B.ctA,B.ctW,B.cu_,B.ctZ,B.ctJ,B.ctK,B.ctL,B.ctM,B.ctN])
w(A.oB,[B.ctw,B.ctx,B.ctz,B.ctB,B.ctC,B.ctU,B.ctX,B.ctY,B.ctT,B.ctQ,B.ctF,B.ctG,B.ctH])
w(A.oC,[B.ctD,B.ctV,B.cu1,B.cu0,B.ctS,B.ctR,B.ctI,B.ctP,B.ctO])})()
A.vI(b.typeUniverse,JSON.parse('{"Hf":{"ak":[],"v":[]},"aKy":{"ap":["Hf"]}}'))
var y=(function rtii(){var x=A.az
return{s:x("a2<f>"),p:x("a2<v>"),j:x("Q<@>"),P:x("af<f,@>"),f:x("af<@,@>"),K:x("Y"),C:x("dl<af<f,@>>"),N:x("f"),v:x("vB"),q:x("ql"),y:x("a8"),z:x("@"),T:x("f?"),H:x("~")}})();(function constants(){var x=a.makeConstList
D.cyI=new A.e("Recycle Bin",null,null,null,null,null,null,null,null,null,null)
D.Vo=new A.lk(C.ci,C.a4,D.cyI,null)
D.aLr=new A.y(C.cV,36,C.a7,null,null)
D.aT6=new A.y(C.j4,48,C.a7,null,null)
D.aVq=new A.y(C.Aq,null,C.a7,null,null)
D.aS4=new A.y(C.cV,null,C.bn,null,null)
D.cD6=new A.e("Seat Already Occupied",null,null,null,null,null,null,null,null,null,null)
D.bOG=x([D.aS4,C.D,D.cD6],y.p)
D.cc2=new A.c1(C.ae,C.f,C.i,C.k,null,C.o,null,0,D.bOG,null)
D.cJY=new A.e("Permanently deleted.",null,null,null,null,null,null,null,null,null,null)
D.ch6=new A.bI(D.cJY,null,null,null,null,null,null,null,null,null,null,null,null,C.L,!1,null,null,null,C.z,null)
D.cuz=new A.e("Recycle bin emptied.",null,null,null,null,null,null,null,null,null,null)
D.chM=new A.bI(D.cuz,null,null,null,null,null,null,null,null,null,null,null,null,C.L,!1,null,null,null,C.z,null)
D.cvD=new A.e("Restore Without Seat",null,null,null,null,null,null,null,null,null,null)
D.cOu=new A.e("Delete Permanently",null,null,null,null,null,null,null,null,null,null)
D.cOY=new A.e("Empty All",null,C.jT,null,null,null,null,null,null,null,null)})()};
(a=>{a["ej7ZKXAY3vu7Co0NQX+Y5Stgdyg="]=a.current})($__dart_deferred_initializers__);