((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,C,E,B={
dXx(){return new B.Hw(null)},
vP:function vP(d,e,f){this.a=d
this.b=e
this.c=f},
Hw:function Hw(d){this.a=d},
aQH:function aQH(d){var _=this
_.w="All"
_.x=d
_.d=$
_.c=_.a=null},
czZ:function czZ(d,e){this.a=d
this.b=e},
czX:function czX(d){this.a=d},
czY:function czY(d){this.a=d},
cA4:function cA4(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
cA3:function cA3(d,e,f,g,h){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h},
cA0:function cA0(d){this.a=d},
cA_:function cA_(){},
cA1:function cA1(d){this.a=d},
cA2:function cA2(d){this.a=d},
cAl:function cAl(d){this.a=d},
cAk:function cAk(d){this.a=d},
cAm:function cAm(){},
cAs:function cAs(d){this.a=d},
cAn:function cAn(d){this.a=d},
cAo:function cAo(d,e){this.a=d
this.b=e},
cAq:function cAq(d){this.a=d},
cAj:function cAj(d,e){this.a=d
this.b=e},
cAp:function cAp(){},
cAr:function cAr(d,e,f){this.a=d
this.b=e
this.c=f},
cAi:function cAi(d,e,f){this.a=d
this.b=e
this.c=f},
cAh:function cAh(d,e,f){this.a=d
this.b=e
this.c=f},
cA8:function cA8(){},
cA9:function cA9(){},
cAa:function cAa(){},
cAb:function cAb(){},
cAc:function cAc(){},
cAd:function cAd(){},
cAg:function cAg(d){this.a=d},
cA5:function cA5(){},
cAf:function cAf(){},
cAe:function cAe(d,e){this.a=d
this.b=e},
cA6:function cA6(d,e,f){this.a=d
this.b=e
this.c=f},
cA7:function cA7(d,e){this.a=d
this.b=e}},D
J=c[1]
A=c[0]
C=c[2]
E=c[19]
B=a.updateHolder(c[14],B)
D=c[25]
B.vP.prototype={
I(){return this.c.$0()},
gae(){return this.a}}
B.Hw.prototype={
a9(){return new B.aQH(A.a(["All","Students","Receipts & Payments","Plans","Sections","Announcements"],y.s))}}
B.aQH.prototype={
Bv(d,e){return this.btd(d,e)},
btd(c5,c6){var x=0,w=A.n(y.H),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,c0,c1,c2,c3,c4
var $async$Bv=A.j(function(c7,c8){if(c7===1){t.push(c8)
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
p=A.d8(a5.b(c6.h(0,"originalData"))?A.d8(a5.a(c6.h(0,"originalData")),a6,a7):A.d8(c6,a6,a7),a6,a7)
J.hy(p,"deletedAt")
J.hy(p,"type")
J.hy(p,"libraryId")
J.hy(p,"displayName")
J.hy(p,"expiresAt")
J.hy(p,"deletedBy")
J.hy(p,"originalData")
J.hy(p,"linkedPayments")
if(J.p(r,"plan"))J.U(p,"deletedAt",null)
x=J.p(r,"student")&&J.o(p,"seatId")!=null?3:4
break
case 3:a8=A.b8(J.o(p,"seatId"))
a9=$.h
b0=(a9==null?$.h=$.M():a9).D("[DEFAULT]")
A.G(b0,$.a9(),!0)
x=5
return A.d(A.a4(new A.L(b0)).n("libraries").v(c1).n("students").bx(0,"seatId",a8).bx(0,"membershipStatus","active").a_(),$async$Bv)
case 5:b1=c8
x=b1.ga4().length!==0?6:7
break
case 6:b2=C.h.ga5(b1.ga4()).I().h(0,"name")
if(b2==null)b2="another student"
a9=s.c
if(a9==null){x=1
break}x=8
return A.d(A.bM(null,null,!0,null,new B.czZ(a8,b2),a9,null,!0,!0,y.y),$async$Bv)
case 8:if(c8!==!0){x=1
break}J.U(p,"seatId",null)
case 7:case 4:u=10
a9=$.h
b0=(a9==null?$.h=$.M():a9).D("[DEFAULT]")
a9=$.a9()
A.G(b0,a9,!0)
b3=A.a4(new A.L(b0))
o=A.fr(b3,b3.ge1().fm())
b3=$.h
b0=(b3==null?$.h=$.M():b3).D("[DEFAULT]")
A.G(b0,a9,!0)
n=A.a4(new A.L(b0)).n("libraries").v(c1).n(q).v(c5)
b3=$.h
b0=(b3==null?$.h=$.M():b3).D("[DEFAULT]")
A.G(b0,a9,!0)
m=A.a4(new A.L(b0)).n("libraries").v(c1).n("recycle_bin").v(c5)
b3=y.P
o.jy(n,p,A.du(!0),b3)
o.b.kV(m.gc6())
if(J.p(r,"receipt")){b4=A.bd(c6.h(0,"amount"))
b5=b4==null?null:b4
l=b5==null?0:b5
b4=J.o(p,"status")
k=J.J(b4==null?"active":b4).toLowerCase()
if(l>0&&!J.p(k,"voided")){b4=$.h
b0=(b4==null?$.h=$.M():b4).D("[DEFAULT]")
A.G(b0,a9,!0)
A.aBu(o,A.a4(new A.L(b0)),c1,l,1,J.o(p,"createdAt"))}j=c6.h(0,"linkedPayments")
if(y.j.b(j))for(a9=J.bE(j);a9.E();){i=a9.gY()
if(!a5.b(i))continue
h=A.d8(i,a6,a7)
b4=J.o(h,"id")
g=J.J(b4==null?"":b4)
b4=J.ab(g)
b6=$.h
if(b4!==0){b0=(b6==null?$.h=$.M():b6).D("[DEFAULT]")
A.G(b0,$.a9(),!0)
b7=A.a4(new A.L(b0)).n("libraries").v(c1).n("payments").v(g)}else{b0=(b6==null?$.h=$.M():b6).D("[DEFAULT]")
A.G(b0,$.a9(),!0)
b7=A.a4(new A.L(b0)).n("libraries").v(c1).n("payments").ib()}f=b7
J.U(h,"id",C.h.gap(f.a.b.a))
J.U(h,"aggregateSyncedByClient",!0)
o.jy(f,h,A.du(!0),b3)}}x=J.p(r,"payment")?13:14
break
case 13:a5=A.bd(c6.h(0,"amount"))
l=a5==null?null:a5
e=l==null?0:l
d=A.D(c6.h(0,"studentId"))
a5=A.D(c6.h(0,"status"))
if(a5==null)a5=""
a0=a5.toLowerCase()
if(e>0&&!J.p(a0,"voided")&&!J.p(a0,"cancelled")&&!J.p(a0,"refunded")){J.U(p,"aggregateSyncedByClient",!0)
o.jy(n,p,A.du(!0),b3)
a5=$.h
b0=(a5==null?$.h=$.M():a5).D("[DEFAULT]")
A.G(b0,$.a9(),!0)
a5=A.a4(new A.L(b0))
a7=J.o(p,"date")
if(a7==null)a7=J.o(p,"createdAt")
A.aBu(o,a5,c1,e,1,a7)}x=e>0&&d!=null&&d.length!==0&&!J.p(a0,"voided")&&!J.p(a0,"refunded")?15:16
break
case 15:u=18
a5=$.h
b0=(a5==null?$.h=$.M():a5).D("[DEFAULT]")
A.G(b0,$.a9(),!0)
x=21
return A.d(A.a4(new A.L(b0)).n("libraries").v(c1).n("students").v(d).a_(),$async$Bv)
case 21:a1=c8
if(a1.gb8()){a5=a1.I()
a5=A.bd(a5==null?null:a5.h(0,"pendingDueBalance"))
b8=a5==null?null:a5
a2=b8==null?0:b8
a3=C.l.af(a2-e,0,1/0)
a5=a1.gcL()
a7=$.aY().am()
o.fi(a5,A.N(["pendingDueBalance",a3,"updatedAt",new A.ai(a7,a7)],a6,y.K),b3)}u=10
x=20
break
case 18:u=17
c2=t.pop()
x=20
break
case 17:x=10
break
case 20:case 16:case 14:x=22
return A.d(o.b.f0(),$async$Bv)
case 22:u=24
a5=$.h
b0=(a5==null?$.h=$.M():a5).D("[DEFAULT]")
A.G(b0,$.a9(),!0)
x=27
return A.d(A.a4(new A.L(b0)).n("recycle_bin").v(c5).a.aJ(),$async$Bv)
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
if(a5!=null)a5.L(y.q).f.a2(A.aS(null,null,null,C.V,C.aa,C.z,null,A.c("Restored "+r.toUpperCase()+" successfully! \u2713",null,null,null,null,null,null,null,null),null,C.L,null,null,null,null,null,null,null,null,null,null))
u=2
x=12
break
case 10:u=9
c4=t.pop()
a4=A.aa(c4)
a5=s.c
if(a5!=null)A.ct(a5,a4,"student")
x=12
break
case 9:x=2
break
case 12:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Bv,w)},
aBA(d,e,f,g){var x=null
return A.bM(x,x,!0,x,new B.cA4(new A.ay(C.au,$.ax()),f,g,e),d,x,!0,!0,y.y)},
IP(d){return this.b9c(d)},
b9c(d){var x=0,w=A.n(y.H),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i
var $async$IP=A.j(function(e,f){if(e===1){t.push(f)
x=u}for(;;)switch(x){case 0:l=s.gU().G($.aD(),y.T)
k=l==null?"":l
if(J.ab(k)===0){x=1
break}p=s.c
p.toString
x=3
return A.d(s.aBA(p,"This will permanently destroy this record. This action cannot be undone.","DELETE","Delete Forever?"),$async$IP)
case 3:if(f!==!0){x=1
break}u=5
p=$.h
o=(p==null?$.h=$.M():p).D("[DEFAULT]")
p=$.a9()
A.G(o,p,!0)
n=A.a4(new A.L(o))
r=A.fr(n,n.ge1().fm())
n=$.h
o=(n==null?$.h=$.M():n).D("[DEFAULT]")
A.G(o,p,!0)
n=A.a4(new A.L(o)).n("libraries").v(k).n("recycle_bin").v(d)
r.b.kV(n.gc6())
n=$.h
o=(n==null?$.h=$.M():n).D("[DEFAULT]")
A.G(o,p,!0)
n=A.a4(new A.L(o)).n("libraries").v(k).n("plans").v(d)
r.b.kV(n.gc6())
x=8
return A.d(r.b.f0(),$async$IP)
case 8:u=10
n=$.h
o=(n==null?$.h=$.M():n).D("[DEFAULT]")
A.G(o,p,!0)
x=13
return A.d(A.a4(new A.L(o)).n("recycle_bin").v(d).a.aJ(),$async$IP)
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
if(p!=null)p.L(y.q).f.a2(D.cwG)
u=2
x=7
break
case 5:u=4
i=t.pop()
q=A.aa(i)
p=s.c
if(p!=null)A.RA(p,q)
x=7
break
case 4:x=2
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$IP,w)},
yu(d){return this.baM(d)},
baM(a2){var x=0,w=A.n(y.H),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1
var $async$yu=A.j(function(a3,a4){if(a3===1){t.push(a4)
x=u}for(;;)switch(x){case 0:d=s.c
d.toString
x=3
return A.d(s.aBA(d,"This will permanently destroy ALL items in the recycle bin. No data can be restored afterwards.","EMPTY","Empty Recycle Bin?"),$async$yu)
case 3:if(a4!==!0){x=1
break}u=5
d=$.h
i=(d==null?$.h=$.M():d).D("[DEFAULT]")
d=$.a9()
A.G(i,d,!0)
x=8
return A.d(A.a4(new A.L(i)).n("libraries").v(a2).n("recycle_bin").a_(),$async$yu)
case 8:r=a4
h=$.h
i=(h==null?$.h=$.M():h).D("[DEFAULT]")
A.G(i,d,!0)
d=A.a4(new A.L(i))
q=A.fr(d,d.ge1().fm())
for(d=r.ga4(),h=d.length,g=0;g<d.length;d.length===h||(0,A.a_)(d),++g){p=d[g]
f=p.gcL()
q.b.kV(f.gc6())}d=$.h
i=(d==null?$.h=$.M():d).D("[DEFAULT]")
A.G(i,$.a9(),!0)
x=9
return A.d(A.a4(new A.L(i)).n("libraries").v(a2).n("plans").a_(),$async$yu)
case 9:o=a4
for(d=o.ga4(),h=d.length,g=0;g<d.length;d.length===h||(0,A.a_)(d),++g){n=d[g]
if(n.I().h(0,"deletedAt")!=null){f=n.gcL()
q.b.kV(f.gc6())}}x=10
return A.d(q.b.f0(),$async$yu)
case 10:u=12
d=$.h
i=(d==null?$.h=$.M():d).D("[DEFAULT]")
d=$.a9()
A.G(i,d,!0)
x=15
return A.d(A.a4(new A.L(i)).n("recycle_bin").bx(0,"libraryId",a2).a_(),$async$yu)
case 15:m=a4
h=$.h
i=(h==null?$.h=$.M():h).D("[DEFAULT]")
A.G(i,d,!0)
d=A.a4(new A.L(i))
l=A.fr(d,d.ge1().fm())
for(d=m.ga4(),h=d.length,g=0;g<d.length;d.length===h||(0,A.a_)(d),++g){k=d[g]
f=k.gcL()
l.b.kV(f.gc6())}x=16
return A.d(l.b.f0(),$async$yu)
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
if(d!=null)d.L(y.q).f.a2(D.cxl)
u=2
x=7
break
case 5:u=4
a1=t.pop()
j=A.aa(a1)
d=s.c
if(d!=null)A.ct(d,j,"student")
x=7
break
case 4:x=2
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$yu,w)},
P(d){var x,w,v,u,t,s,r,q,p=this,o=null,n="[DEFAULT]",m="libraries",l="recycle_bin",k=p.gU().a3($.aD(),y.T)
if(k==null)k=""
if(k.length===0)return A.h9(!1,A.ck(A.cz(o,o,o,!0,!0,o,o,1,o,o,o,!1,o,!1,o,o,A.aK(o,o,o,C.bL,o,o,new B.cAk(d),o,o,o,"Back",o),o,!0,o,o,o,o,o,D.Xf,o,o,o,1,o,!0),o,E.TE,o,!1,o,o),new B.cAl(d),y.K)
x=$.h
w=(x==null?$.h=$.M():x).D(n)
x=$.a9()
A.G(w,x,!0)
v=A.a4(new A.L(w)).n(m).v(k).n(l).eg()
u=$.h
w=(u==null?$.h=$.M():u).D(n)
A.G(w,x,!0)
t=A.a4(new A.L(w)).n(m).v(k).n("plans").eg()
u=$.h
w=(u==null?$.h=$.M():u).D(n)
A.G(w,x,!0)
s=A.a4(new A.L(w)).n(l).bx(0,"libraryId",k).eg().Gr(new B.cAm())
x=A.aK(o,o,o,C.bL,o,o,new B.cAn(d),o,o,o,"Back",o)
u=A.a([A.es(D.b1U,D.d3v,new B.cAo(p,k),o)],y.p)
r=p.x
q=A.ac(r).i("X<1,js>")
r=A.Z(new A.X(r,new B.cAp(),q),q.i("aJ.E"))
return A.h9(!1,A.asD(A.ck(A.cz(u,o,o,!0,!0,o,A.xv(o,o,o,2,!0,o,o,o,new B.cAq(p),o,C.lx,r,o,o),1,o,o,o,!1,o,!1,o,o,x,o,!0,o,o,o,o,o,D.Xf,o,o,o,1,o,!0),o,A.hD(new B.cAr(p,t,s),o,v,y.C),o,!1,o,o),6),new B.cAs(d),y.K)}}
var z=a.updateTypes(["a8(vP)","F(vP,vP)"])
B.czZ.prototype={
$1(d){var x=null,w=A.c('Desk "'+this.a+'" is currently assigned to active student "'+A.q(this.b)+'".\n\nTo prevent a double-booking collision, would you like to restore this student with an unassigned seat status?',x,x,x,x,x,x,x,x)
return A.c9(A.a([A.bj(C.b2,x,x,x,new B.czX(d),x,x),A.cx(D.cLa,new B.czY(d),x)],y.p),x,x,w,x,x,x,D.crD,x)},
$S:5}
B.czX.prototype={
$0(){A.a7(this.a,!1).R(!1)
return null},
$S:0}
B.czY.prototype={
$0(){A.a7(this.a,!1).R(!0)
return null},
$S:0}
B.cA4.prototype={
$1(d){var x=this
return new A.fN(new B.cA3(x.a,x.b,x.c,x.d,d),null)},
$S:20}
B.cA3.prototype={
$2(d,e){var x,w,v,u=this,t=null,s=u.a,r=C.d.p(s.a.a),q=u.b,p=A.c(u.c,t,t,t,t,C.bM,t,t,t),o=y.p
s=A.z(A.a([A.c(u.d,t,t,t,t,t,t,t,t),C.Q,A.c('To confirm, please type "'+q+'" below:',t,t,t,t,A.A(t,t,A.H(d).ax.fy,t,t,t,t,t,t,t,t,t,t,t,C.a1,t,t,!0,t,t,t,t,t,t,t,t),t,t,t),C.N,A.bN(t,C.ag,!0,t,!0,C.z,t,A.bO(),s,t,t,t,t,t,2,A.cd(t,C.T,t,C.cA,t,t,t,t,!0,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,q,t,t,t,t,t,t,t,t,t,!0,!0,!1,t,t,t,t,t,t,t,t,t,t,t,t,t,t),C.H,!0,t,!0,t,!1,t,C.ax,t,t,t,t,t,t,t,t,1,t,t,!1,"\u2022",t,new B.cA0(e),t,t,t,!1,t,t,!1,t,!0,t,C.ac,t,t,t,t,t,t,t,t,t,t,t,t,!0,C.O,t,C.R,t,t,t,t)],o),C.x,t,C.f,C.C,0,C.o)
x=u.e
w=A.bj(C.b2,t,t,t,new B.cA1(x),t,t)
v=A.b4(C.a7,t,t,t,t,t,t,t,t)
return A.c9(A.a([w,A.cx(D.d31,r.toUpperCase()===q?new B.cA2(x):t,v)],o),t,t,s,t,D.aSV,t,p,t)},
$S:38}
B.cA0.prototype={
$1(d){return this.a.$1(new B.cA_())},
$S:8}
B.cA_.prototype={
$0(){},
$S:0}
B.cA1.prototype={
$0(){A.a7(this.a,!1).R(!1)
return null},
$S:0}
B.cA2.prototype={
$0(){A.a7(this.a,!1).R(!0)
return null},
$S:0}
B.cAl.prototype={
$2(d,e){var x,w
if(d)return
x=this.a
w=A.ad(x).c
w===$&&A.b()
if(w.dD())A.ad(x).R(null)
else A.ad(x).be("/admin/home",null)},
$S:28}
B.cAk.prototype={
$0(){var x=this.a,w=A.ad(x).c
w===$&&A.b()
return w.dD()?A.ad(x).R(null):A.ad(x).be("/admin/home",null)},
$S:0}
B.cAm.prototype={
$1(d){A.fa().$1("Global bin query note: "+A.q(d))},
$S:6}
B.cAs.prototype={
$2(d,e){var x,w
if(d)return
x=this.a
w=A.ad(x).c
w===$&&A.b()
if(w.dD())A.ad(x).R(null)
else A.ad(x).be("/admin/home",null)},
$S:28}
B.cAn.prototype={
$0(){var x=this.a,w=A.ad(x).c
w===$&&A.b()
return w.dD()?A.ad(x).R(null):A.ad(x).be("/admin/home",null)},
$S:0}
B.cAo.prototype={
$0(){return this.a.yu(this.b)},
$S:0}
B.cAq.prototype={
$1(d){var x=this.a
x.u(new B.cAj(x,d))},
$S:29}
B.cAj.prototype={
$0(){var x=this.a
x.w=x.x[this.b]},
$S:0}
B.cAp.prototype={
$1(d){return A.po(null,null,d)},
$S:1871}
B.cAr.prototype={
$2(d,e){var x=null,w=e.c
if(w!=null)return A.aF(new A.S(C.bH,A.z(A.a([D.b_A,C.E,A.c(A.jz(w,x),x,x,x,x,C.Gf,C.ak,x,x)],y.p),C.k,x,C.f,C.C,0,C.o),x),x,x)
return A.hD(new B.cAi(this.a,this.c,e),x,this.b,y.C)},
$S:98}
B.cAi.prototype={
$2(d,e){return A.hD(new B.cAh(this.a,this.c,e),null,this.b,y.C)},
$S:334}
B.cAh.prototype={
$2(d,a0){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j=null,i="originalData",h="type",g="name",f={},e=this.b
if(e.a===C.fo&&e.b==null)return C.be
x=y.N
w=A.I(x,y.v)
e=e.b
if(e!=null)for(e=e.ga4(),v=e.length,u=y.f,t=y.z,s=0;s<e.length;e.length===v||(0,A.a_)(e),++s){r=e[s]
q=r.I()
if(u.b(q.h(0,i))){p=u.a(q.h(0,i)).i9(0,x,t)
o=A.r1(j,j,x,t)
o.B(0,p)
o.B(0,q)
n=o}else n=q
p=n.h(0,h)
p=J.J(p==null?"student":p)
w.j(0,r.gae(),new B.vP(r.gae(),p.toLowerCase(),n))}e=this.c.b
if(e!=null)for(e=e.ga4(),v=e.length,u=y.z,s=0;s<e.length;e.length===v||(0,A.a_)(e),++s){r=e[s]
m=r.I()
if(m.h(0,"deletedAt")!=null&&!w.au(r.gae())){t=A.r1(j,j,x,u)
t.B(0,m)
t.j(0,"id",r.gae())
t.j(0,h,"plan")
p=m.h(0,g)
t.j(0,g,p==null?"Plan":p)
p=m.h(0,g)
t.j(0,"displayName",p==null?"Plan":p)
w.j(0,r.gae(),new B.vP(r.gae(),"plan",t))}}e=a0.b
if(e!=null)for(e=e.ga4(),v=e.length,u=y.f,t=y.z,s=0;s<e.length;e.length===v||(0,A.a_)(e),++s){r=e[s]
if(!w.au(r.gae())){q=r.I()
if(u.b(q.h(0,i))){p=u.a(q.h(0,i)).i9(0,x,t)
o=A.r1(j,j,x,t)
o.B(0,p)
o.B(0,q)
n=o}else n=q
p=n.h(0,h)
p=J.J(p==null?"student":p)
w.j(0,r.gae(),new B.vP(r.gae(),p.toLowerCase(),n))}}e=w.$ti.i("cW<2>")
l=A.Z(new A.cW(w,e),e.i("P.E"))
C.h.e8(l,new B.cA8())
f.a=null
e=this.a
x=e.w
if(x==="Students"){x=A.ac(l).i("av<1>")
k=A.Z(new A.av(l,new B.cA9(),x),x.i("P.E"))
f.a=k
x=k}else if(x==="Receipts & Payments"||x==="Receipts"||x==="Payments"){x=A.ac(l).i("av<1>")
k=A.Z(new A.av(l,new B.cAa(),x),x.i("P.E"))
f.a=k
x=k}else if(x==="Plans"){x=A.ac(l).i("av<1>")
k=A.Z(new A.av(l,new B.cAb(),x),x.i("P.E"))
f.a=k
x=k}else if(x==="Sections"){x=A.ac(l).i("av<1>")
k=A.Z(new A.av(l,new B.cAc(),x),x.i("P.E"))
f.a=k
x=k}else if(x==="Announcements"){x=A.ac(l).i("av<1>")
k=A.Z(new A.av(l,new B.cAd(),x),x.i("P.E"))
f.a=k
x=k}else{f.a=l
x=l}x=x.length
if(x===0){e=e.w
return new A.yE(C.lf,"No deleted "+(e==="All"?"items":e.toLowerCase())+" found!","Deleted items appear here for 30 days and can be restored anytime.",j,j,j)}return A.kq(A.ly(j,new B.cAe(f,e),x,C.ik,j,new B.cAf(),!1),new B.cAg(e))},
$S:98}
B.cA8.prototype={
$2(d,e){var x,w,v,u="deletedAt",t=d.c.h(0,u),s=e.c.h(0,u)
if(t instanceof A.e4)x=A.eM(t.gbo())
else x=typeof t=="string"?A.dH(t):null
if(s instanceof A.e4)w=A.eM(s.gbo())
else w=typeof s=="string"?A.dH(s):null
v=x==null
if(v&&w==null)return 0
if(v)return 1
if(w==null)return-1
return w.bf(0,x)},
$S:z+1}
B.cA9.prototype={
$1(d){return d.b==="student"},
$S:z+0}
B.cAa.prototype={
$1(d){var x=d.b
return x==="receipt"||x==="payment"},
$S:z+0}
B.cAb.prototype={
$1(d){return d.b==="plan"},
$S:z+0}
B.cAc.prototype={
$1(d){return d.b==="section"},
$S:z+0}
B.cAd.prototype={
$1(d){return d.b==="announcement"},
$S:z+0}
B.cAg.prototype={
$0(){var x=0,w=A.n(y.H),v=this
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:v.a.u(new B.cA5())
x=2
return A.d(A.hm(C.oo,null,y.z),$async$$0)
case 2:return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
B.cA5.prototype={
$0(){},
$S:0}
B.cAf.prototype={
$2(d,e){return C.c3},
$S:86}
B.cAe.prototype={
$2(a4,a5){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f=null,e="displayName",d="paymentMethod",a0="name",a1=this.a.a[a5],a2=a1.c,a3=a1.b
switch(a3){case"receipt":x=a2.h(0,e)
if(x==null){w=a2.h(0,"receiptNumber")
x="Receipt #"+A.q(w==null?a1.a:w)}w=A.bd(a2.h(0,"amount"))
w=w==null?f:C.l.T(w,0)
w=A.q(w==null?0:w)
v=a2.h(0,d)
u="Amount: \u20b9"+w+" \u2022 Paid via: "+A.q(v==null?"Cash":v)
t=C.dn
s=C.bq
break
case"payment":x=a2.h(0,e)
if(x==null){w=A.bd(a2.h(0,"amount"))
w=w==null?f:C.l.T(w,0)
x="Payment: \u20b9"+A.q(w==null?0:w)}w=a2.h(0,d)
if(w==null)w=a2.h(0,"method")
u="Method: "+A.q(w==null?"Cash":w)
t=C.iQ
s=C.V
break
case"plan":x=a2.h(0,a0)
if(x==null)x="Plan"
w=A.q(a2.h(0,"price"))
v=A.q(a2.h(0,"duration"))
r=a2.h(0,"durationUnit")
u="Fee: \u20b9"+w+" \u2022 "+v+" "+A.q(r==null?"months":r)
t=C.tO
s=C.f0
break
case"section":x=a2.h(0,a0)
if(x==null)x="Section / Hall"
w=a2.h(0,"totalSeats")
u=A.q(w==null?"Configured":w)+" seats"
t=C.qH
s=C.ch
break
case"announcement":x=a2.h(0,"title")
if(x==null)x="Announcement"
u=a2.h(0,"message")
if(u==null)u=""
t=C.hZ
s=C.f1
break
case"student":default:x=a2.h(0,a0)
if(x==null)x="Student"
q=a2.h(0,"phone")
if(q==null)q=""
p=a2.h(0,"seatId")
if(p==null)p=""
w=J.eL(q)?"Phone: "+A.q(q):""
u=w+(J.eL(p)?" \u2022 Seat: "+A.q(p):"")
t=C.fG
s=C.bz
break}o=a2.h(0,"deletedAt")
n=""
m=30
if(o!=null){l=o instanceof A.e4?A.eM(o.gbo()):f
if(typeof o=="string")l=A.dH(o)
if(l!=null){n=A.aL("dd MMM yyyy",f).a7(l)
m=C.j.af(30-C.j.aj(new A.af(Date.now(),0,!1).dc(l).a,864e8),0,30)}}w=A.d_(s.m(0.12),f,A.W(t,s,f,f,22),f,f,f)
v=A.c(x,f,f,f,f,C.dW,f,f,f)
r=y.p
k=A.a([],r)
if(u.length!==0)k.push(A.c(u,f,f,f,f,C.vk,f,f,f))
k.push(C.da)
j=s.m(0.15)
i=A.i(4)
i=A.a([A.w(f,A.c(a3.toUpperCase(),f,f,f,f,A.A(f,f,s,f,f,f,f,f,f,f,f,10,f,f,C.w,f,f,!0,f,f,f,f,f,f,f,f),f,f,f),C.n,f,f,new A.x(j,f,f,i,f,f,C.t),f,f,f,f,C.bN,f,f,f),C.D],r)
if(n.length!==0)i.push(A.c("Deleted: "+n,f,f,f,f,C.lz,f,f,f))
i.push(C.c4)
j=m<=5
h=j?C.oe:C.fA
g=A.i(4)
i.push(A.w(f,A.c(""+m+" days left",f,f,f,f,A.A(f,f,j?C.fm:C.bo,f,f,f,f,f,f,f,f,10,f,f,C.w,f,f,!0,f,f,f,f,f,f,f,f),f,f,f),C.n,f,f,new A.x(h,f,f,g,f,f,C.t),f,f,f,f,C.bN,f,f,f))
k.push(A.u(i,C.k,C.f,C.i,0,f,f))
i=this.b
return A.c2(!1,f,f,f,!0,f,f,f,!0,f,f,w,f,f,f,f,f,!1,f,f,f,f,f,A.z(k,C.x,f,C.f,C.i,0,C.o),f,f,v,f,A.u(A.a([A.aK(f,f,f,C.a_t,f,f,new B.cA6(i,a1,a2),f,f,f,"Restore "+a3,f),A.aK(f,f,f,C.a_b,f,f,new B.cA7(i,a1),f,f,f,"Delete Forever",f)],r),C.k,C.f,C.C,0,f,f),f)},
$S:87}
B.cA6.prototype={
$0(){return this.a.Bv(this.b.a,this.c)},
$S:0}
B.cA7.prototype={
$0(){return this.a.IP(this.b.a)},
$S:0};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(B.vP,A.Y)
x(B.Hw,A.oP)
x(B.aQH,A.o3)
w(A.mo,[B.czZ,B.cA4,B.cA0,B.cAm,B.cAq,B.cAp,B.cA9,B.cAa,B.cAb,B.cAc,B.cAd])
w(A.oN,[B.czX,B.czY,B.cA_,B.cA1,B.cA2,B.cAk,B.cAn,B.cAo,B.cAj,B.cAg,B.cA5,B.cA6,B.cA7])
w(A.oO,[B.cA3,B.cAl,B.cAs,B.cAr,B.cAi,B.cAh,B.cA8,B.cAf,B.cAe])})()
A.vW(b.typeUniverse,JSON.parse('{"Hw":{"ak":[],"v":[]},"aQH":{"ap":["Hw"]}}'))
var y=(function rtii(){var x=A.az
return{s:x("a2<e>"),p:x("a2<v>"),j:x("Q<@>"),P:x("ae<e,@>"),f:x("ae<@,@>"),K:x("Y"),C:x("dq<ae<e,@>>"),N:x("e"),v:x("vP"),q:x("qx"),y:x("a8"),z:x("@"),T:x("e?"),H:x("~")}})();(function constants(){var x=a.makeConstList
D.cOe=new A.f("Recycle Bin",null,null,null,null,null,null,null,null,null,null)
D.Xf=new A.lv(C.cm,C.a4,D.cOe,null)
D.aSV=new A.y(C.d2,36,C.a7,null,null)
D.b_A=new A.y(C.jq,48,C.a7,null,null)
D.b1U=new A.y(C.Bs,null,C.a7,null,null)
D.aZy=new A.y(C.d2,null,C.bq,null,null)
D.cSE=new A.f("Seat Already Occupied",null,null,null,null,null,null,null,null,null,null)
D.bZE=x([D.aZy,C.D,D.cSE],y.p)
D.crD=new A.c4(C.ae,C.f,C.i,C.k,null,C.o,null,0,D.bZE,null)
D.cZw=new A.f("Permanently deleted.",null,null,null,null,null,null,null,null,null,null)
D.cwG=new A.bI(D.cZw,null,null,null,null,null,null,null,null,null,null,null,null,C.L,!1,null,null,null,C.z,null)
D.cK6=new A.f("Recycle bin emptied.",null,null,null,null,null,null,null,null,null,null)
D.cxl=new A.bI(D.cK6,null,null,null,null,null,null,null,null,null,null,null,null,C.L,!1,null,null,null,C.z,null)
D.cLa=new A.f("Restore Without Seat",null,null,null,null,null,null,null,null,null,null)
D.d31=new A.f("Delete Permanently",null,null,null,null,null,null,null,null,null,null)
D.d3v=new A.f("Empty All",null,C.kl,null,null,null,null,null,null,null,null)})()};
(a=>{a["xY5KkI+dWhounWosMn7JHE0BQ8M="]=a.current})($__dart_deferred_initializers__);