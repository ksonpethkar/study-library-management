((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,C,E,B={
e7l(){return new B.I0(null)},
wf:function wf(d,e,f){this.a=d
this.b=e
this.c=f},
I0:function I0(d){this.a=d},
aRV:function aRV(d){var _=this
_.w="All"
_.x=d
_.d=$
_.c=_.a=null},
cCM:function cCM(d,e){this.a=d
this.b=e},
cCK:function cCK(d){this.a=d},
cCL:function cCL(d){this.a=d},
cCS:function cCS(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
cCR:function cCR(d,e,f,g,h){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h},
cCO:function cCO(d){this.a=d},
cCN:function cCN(){},
cCP:function cCP(d){this.a=d},
cCQ:function cCQ(d){this.a=d},
cD8:function cD8(d){this.a=d},
cD7:function cD7(d){this.a=d},
cD9:function cD9(){},
cDf:function cDf(d){this.a=d},
cDa:function cDa(d){this.a=d},
cDb:function cDb(d,e){this.a=d
this.b=e},
cDd:function cDd(d){this.a=d},
cD6:function cD6(d,e){this.a=d
this.b=e},
cDc:function cDc(){},
cDe:function cDe(d,e,f){this.a=d
this.b=e
this.c=f},
cD5:function cD5(d,e,f){this.a=d
this.b=e
this.c=f},
cD4:function cD4(d,e,f){this.a=d
this.b=e
this.c=f},
cCW:function cCW(){},
cCX:function cCX(){},
cCY:function cCY(){},
cCZ:function cCZ(){},
cD_:function cD_(){},
cD0:function cD0(){},
cD3:function cD3(d){this.a=d},
cCT:function cCT(){},
cD2:function cD2(){},
cD1:function cD1(d,e){this.a=d
this.b=e},
cCU:function cCU(d,e,f){this.a=d
this.b=e
this.c=f},
cCV:function cCV(d,e){this.a=d
this.b=e}},D
J=c[1]
A=c[0]
C=c[2]
E=c[19]
B=a.updateHolder(c[14],B)
D=c[25]
B.wf.prototype={
H(){return this.c.$0()},
gaa(){return this.a}}
B.I0.prototype={
ab(){return new B.aRV(A.a(["All","Students","Receipts & Payments","Plans","Sections","Announcements"],y.s))}}
B.aRV.prototype={
wT(d,e){return this.bAu(d,e)},
bAu(d4,d5){var x=0,w=A.o(y.H),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,d0,d1,d2,d3
var $async$wT=A.k(function(d6,d7){if(d6===1){t.push(d7)
x=u}for(;;)switch(x){case 0:c8=s.gP().F($.aA(),y.T)
c9=c8==null?"":c8
if(J.aa(c9)===0){x=1
break}b0=d5.h(0,"type")
r=J.B(b0==null?"student":b0).toLowerCase()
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
default:q="students"}b0=y.f
b1=y.N
b2=y.z
p=A.d_(b0.b(d5.h(0,"originalData"))?A.d_(b0.a(d5.h(0,"originalData")),b1,b2):A.d_(d5,b1,b2),b1,b2)
J.eW(p,"deletedAt")
J.eW(p,"type")
J.eW(p,"libraryId")
J.eW(p,"displayName")
J.eW(p,"expiresAt")
J.eW(p,"deletedBy")
J.eW(p,"originalData")
J.eW(p,"linkedPayments")
if(J.p(r,"plan"))J.O(p,"deletedAt",null)
x=J.p(r,"student")&&J.j(p,"seatId")!=null?3:4
break
case 3:b3=A.bc(J.j(p,"seatId"))
b4=$.f
b5=(b4==null?$.f=$.J():b4).D("[DEFAULT]")
A.C(b5,$.a7(),!0)
x=5
return A.d(A.a1(new A.I(b5)).m("libraries").v(c9).m("students").bd(0,"seatId",b3).bd(0,"membershipStatus","active").Y(),$async$wT)
case 5:b6=d7
x=b6.ga2().length!==0?6:7
break
case 6:b7=C.h.ga6(b6.ga2()).H().h(0,"name")
if(b7==null)b7="another student"
b4=s.c
if(b4==null){x=1
break}x=8
return A.d(A.bC(null,null,!0,null,new B.cCM(b3,b7),b4,null,!0,!0,y.y),$async$wT)
case 8:if(d7!==!0){x=1
break}J.O(p,"seatId",null)
case 7:case 4:u=10
b4=$.f
b5=(b4==null?$.f=$.J():b4).D("[DEFAULT]")
b4=$.a7()
A.C(b5,b4,!0)
b8=A.a1(new A.I(b5))
o=A.ft(b8,b8.gdZ().eX())
b8=$.f
b5=(b8==null?$.f=$.J():b8).D("[DEFAULT]")
A.C(b5,b4,!0)
n=A.a1(new A.I(b5)).m("libraries").v(c9).m(q).v(d4)
b8=$.f
b5=(b8==null?$.f=$.J():b8).D("[DEFAULT]")
A.C(b5,b4,!0)
m=A.a1(new A.I(b5)).m("libraries").v(c9).m("recycle_bin").v(d4)
b8=y.P
o.j0(n,p,A.dg(!0),b8)
o.b.ko(m.gbY())
if(J.p(r,"receipt")){b9=A.aY(d5.h(0,"amount"))
c0=b9==null?null:b9
l=c0==null?0:c0
b9=J.j(p,"status")
k=J.B(b9==null?"active":b9).toLowerCase()
if(l>0&&!J.p(k,"voided")){b9=$.f
b5=(b9==null?$.f=$.J():b9).D("[DEFAULT]")
A.C(b5,b4,!0)
A.aCx(o,A.a1(new A.I(b5)),c9,l,1,J.j(p,"createdAt"))}j=d5.h(0,"linkedPayments")
if(y.j.b(j))for(b4=J.bJ(j);b4.E();){i=b4.gZ()
if(!b0.b(i))continue
h=A.d_(i,b1,b2)
b9=J.j(h,"id")
g=J.B(b9==null?"":b9)
b9=J.aa(g)
c1=$.f
if(b9!==0){b5=(c1==null?$.f=$.J():c1).D("[DEFAULT]")
A.C(b5,$.a7(),!0)
c2=A.a1(new A.I(b5)).m("libraries").v(c9).m("payments").v(g)}else{b5=(c1==null?$.f=$.J():c1).D("[DEFAULT]")
A.C(b5,$.a7(),!0)
c2=A.a1(new A.I(b5)).m("libraries").v(c9).m("payments").ho()}f=c2
J.O(h,"id",C.h.gal(f.a.b.a))
J.O(h,"aggregateSyncedByClient",!0)
o.j0(f,h,A.dg(!0),b8)}}x=J.p(r,"payment")?13:14
break
case 13:b0=A.aY(J.j(p,"amount"))
if(b0==null)b0=null
if(b0==null){b0=A.aY(d5.h(0,"amount"))
if(b0==null)b0=null
l=b0}else l=b0
e=l==null?0:l
b0=J.j(p,"studentId")
d=A.E(b0==null?d5.h(0,"studentId"):b0)
b0=J.j(p,"status")
if(b0==null)b0=d5.h(0,"status")
a0=J.B(b0==null?"":b0).toLowerCase()
if(e>0&&!J.p(a0,"voided")&&!J.p(a0,"cancelled")&&!J.p(a0,"refunded")){J.O(p,"aggregateSyncedByClient",!0)
o.j0(n,p,A.dg(!0),b8)
b0=$.f
b5=(b0==null?$.f=$.J():b0).D("[DEFAULT]")
A.C(b5,$.a7(),!0)
b0=A.a1(new A.I(b5))
b2=J.j(p,"date")
if(b2==null)b2=J.j(p,"createdAt")
A.aCx(o,b0,c9,e,1,b2)}u=16
b0=$.f
b5=(b0==null?$.f=$.J():b0).D("[DEFAULT]")
A.C(b5,$.a7(),!0)
a1=A.a1(new A.I(b5)).m("libraries").v(c9).m("receipts")
x=19
return A.d(J.b_d(a1,"paymentId",d4).Y(),$async$wT)
case 19:a2=d7
for(b0=a2.ga2(),b2=b0.length,b4=y.K,c3=0;c3<b0.length;b0.length===b2||(0,A.Y)(b0),++c3){a3=b0[c3]
b9=a3.gbV()
c1=$.aM()
c4=c1.aE()
c5=c1.aE()
c1=c1.ac()
o.eB(b9,A.M(["status","active","isDeleted",!1,"deletedAt",new A.a8(c4,c4),"voidReason",new A.a8(c5,c5),"updatedAt",new A.a8(c1,c1)],b1,b4),b8)}b0=J.j(p,"receiptId")
a4=J.B(b0==null?"":b0)
x=J.aa(a4)!==0?20:21
break
case 20:x=22
return A.d(a1.v(a4).Y(),$async$wT)
case 22:a5=d7
if(a5.gaU()){b0=a5.gbV()
b2=$.aM()
b9=b2.aE()
c1=b2.aE()
b2=b2.ac()
o.eB(b0,A.M(["status","active","isDeleted",!1,"deletedAt",new A.a8(b9,b9),"voidReason",new A.a8(c1,c1),"updatedAt",new A.a8(b2,b2)],b1,b4),b8)}case 21:u=10
x=18
break
case 16:u=15
d0=t.pop()
x=18
break
case 15:x=10
break
case 18:x=e>0&&d!=null&&d.length!==0&&!J.p(a0,"voided")&&!J.p(a0,"refunded")?23:24
break
case 23:u=26
b0=$.f
b5=(b0==null?$.f=$.J():b0).D("[DEFAULT]")
A.C(b5,$.a7(),!0)
x=29
return A.d(A.a1(new A.I(b5)).m("libraries").v(c9).m("students").v(d).Y(),$async$wT)
case 29:a6=d7
if(a6.gaU()){b0=a6.H()
b0=A.aY(b0==null?null:b0.h(0,"pendingDueBalance"))
c7=b0==null?null:b0
a7=c7==null?0:c7
a8=C.l.a5(a7-e,0,1/0)
b0=a6.gbV()
b2=$.aM().ac()
o.eB(b0,A.M(["pendingDueBalance",a8,"updatedAt",new A.a8(b2,b2)],b1,y.K),b8)}u=10
x=28
break
case 26:u=25
d1=t.pop()
x=28
break
case 25:x=10
break
case 28:case 24:case 14:x=30
return A.d(o.b.eG(),$async$wT)
case 30:u=32
b0=$.f
b5=(b0==null?$.f=$.J():b0).D("[DEFAULT]")
A.C(b5,$.a7(),!0)
x=35
return A.d(A.a1(new A.I(b5)).m("recycle_bin").v(d4).a.aE(),$async$wT)
case 35:u=10
x=34
break
case 32:u=31
d2=t.pop()
x=34
break
case 31:x=10
break
case 34:b0=s.c
if(b0!=null)b0.K(y.q).f.a0(A.aR(null,null,null,C.V,C.a8,C.y,null,A.c("Restored "+r.toUpperCase()+" successfully! \u2713",null,null,null,null,null,null,null,null,null),null,C.K,null,null,null,null,null,null,null,null,null,null))
u=2
x=12
break
case 10:u=9
d3=t.pop()
a9=A.ac(d3)
b0=s.c
if(b0!=null)A.ct(b0,a9,"student")
x=12
break
case 9:x=2
break
case 12:case 1:return A.m(v,w)
case 2:return A.l(t.at(-1),w)}})
return A.n($async$wT,w)},
aHL(d,e,f,g){var x=null
return A.bC(x,x,!0,x,new B.cCS(new A.ay(C.aw,$.ax()),f,g,e),d,x,!0,!0,y.y)},
Jq(d){return this.bg3(d)},
bg3(d){var x=0,w=A.o(y.H),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i
var $async$Jq=A.k(function(e,f){if(e===1){t.push(f)
x=u}for(;;)switch(x){case 0:l=s.gP().F($.aA(),y.T)
k=l==null?"":l
if(J.aa(k)===0){x=1
break}p=s.c
p.toString
x=3
return A.d(s.aHL(p,"This will permanently destroy this record. This action cannot be undone.","DELETE","Delete Forever?"),$async$Jq)
case 3:if(f!==!0){x=1
break}u=5
p=$.f
o=(p==null?$.f=$.J():p).D("[DEFAULT]")
p=$.a7()
A.C(o,p,!0)
n=A.a1(new A.I(o))
r=A.ft(n,n.gdZ().eX())
n=$.f
o=(n==null?$.f=$.J():n).D("[DEFAULT]")
A.C(o,p,!0)
n=A.a1(new A.I(o)).m("libraries").v(k).m("recycle_bin").v(d)
r.b.ko(n.gbY())
n=$.f
o=(n==null?$.f=$.J():n).D("[DEFAULT]")
A.C(o,p,!0)
n=A.a1(new A.I(o)).m("libraries").v(k).m("plans").v(d)
r.b.ko(n.gbY())
x=8
return A.d(r.b.eG(),$async$Jq)
case 8:u=10
n=$.f
o=(n==null?$.f=$.J():n).D("[DEFAULT]")
A.C(o,p,!0)
x=13
return A.d(A.a1(new A.I(o)).m("recycle_bin").v(d).a.aE(),$async$Jq)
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
if(p!=null)p.K(y.q).f.a0(D.cMe)
u=2
x=7
break
case 5:u=4
i=t.pop()
q=A.ac(i)
p=s.c
if(p!=null)A.Sb(p,q)
x=7
break
case 4:x=2
break
case 7:case 1:return A.m(v,w)
case 2:return A.l(t.at(-1),w)}})
return A.n($async$Jq,w)},
yU(d){return this.bhK(d)},
bhK(a2){var x=0,w=A.o(y.H),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1
var $async$yU=A.k(function(a3,a4){if(a3===1){t.push(a4)
x=u}for(;;)switch(x){case 0:d=s.c
d.toString
x=3
return A.d(s.aHL(d,"This will permanently destroy ALL items in the recycle bin. No data can be restored afterwards.","EMPTY","Empty Recycle Bin?"),$async$yU)
case 3:if(a4!==!0){x=1
break}u=5
d=$.f
i=(d==null?$.f=$.J():d).D("[DEFAULT]")
d=$.a7()
A.C(i,d,!0)
x=8
return A.d(A.a1(new A.I(i)).m("libraries").v(a2).m("recycle_bin").Y(),$async$yU)
case 8:r=a4
h=$.f
i=(h==null?$.f=$.J():h).D("[DEFAULT]")
A.C(i,d,!0)
d=A.a1(new A.I(i))
q=A.ft(d,d.gdZ().eX())
for(d=r.ga2(),h=d.length,g=0;g<d.length;d.length===h||(0,A.Y)(d),++g){p=d[g]
f=p.gbV()
q.b.ko(f.gbY())}d=$.f
i=(d==null?$.f=$.J():d).D("[DEFAULT]")
A.C(i,$.a7(),!0)
x=9
return A.d(A.a1(new A.I(i)).m("libraries").v(a2).m("plans").Y(),$async$yU)
case 9:o=a4
for(d=o.ga2(),h=d.length,g=0;g<d.length;d.length===h||(0,A.Y)(d),++g){n=d[g]
if(n.H().h(0,"deletedAt")!=null){f=n.gbV()
q.b.ko(f.gbY())}}x=10
return A.d(q.b.eG(),$async$yU)
case 10:u=12
d=$.f
i=(d==null?$.f=$.J():d).D("[DEFAULT]")
d=$.a7()
A.C(i,d,!0)
x=15
return A.d(A.a1(new A.I(i)).m("recycle_bin").bd(0,"libraryId",a2).Y(),$async$yU)
case 15:m=a4
h=$.f
i=(h==null?$.f=$.J():h).D("[DEFAULT]")
A.C(i,d,!0)
d=A.a1(new A.I(i))
l=A.ft(d,d.gdZ().eX())
for(d=m.ga2(),h=d.length,g=0;g<d.length;d.length===h||(0,A.Y)(d),++g){k=d[g]
f=k.gbV()
l.b.ko(f.gbY())}x=16
return A.d(l.b.eG(),$async$yU)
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
if(d!=null)d.K(y.q).f.a0(D.cN1)
u=2
x=7
break
case 5:u=4
a1=t.pop()
j=A.ac(a1)
d=s.c
if(d!=null)A.ct(d,j,"student")
x=7
break
case 4:x=2
break
case 7:case 1:return A.m(v,w)
case 2:return A.l(t.at(-1),w)}})
return A.n($async$yU,w)},
T(d){var x,w,v,u,t,s,r,q,p,o=this,n=null,m="Recycle Bin",l="[DEFAULT]",k="libraries",j="recycle_bin",i=o.gP().a1($.aA(),y.T)
if(i==null)i=""
if(i.length===0){x=A.aO(n,n,n,C.bS,n,n,new B.cD7(d),n,n,n,"Back",n)
w=A.aC(d,C.ab,y.J)
w=w==null?n:w.gW_()
return A.h3(!1,A.cm(A.cH(n,n,n,!0,!0,n,n,1,n,n,n,!1,n,!1,n,n,x,n,!0,n,n,n,n,n,A.id(C.a3,A.c(w==null?m:w,n,n,n,n,n,n,n,n,n),C.cq),n,n,n,1,n,!0),n,E.Uw,n,!1,n,n),new B.cD8(d),y.K)}x=$.f
v=(x==null?$.f=$.J():x).D(l)
x=$.a7()
A.C(v,x,!0)
u=A.a1(new A.I(v)).m(k).v(i).m(j).dU()
w=$.f
v=(w==null?$.f=$.J():w).D(l)
A.C(v,x,!0)
t=A.a1(new A.I(v)).m(k).v(i).m("plans").dU()
w=$.f
v=(w==null?$.f=$.J():w).D(l)
A.C(v,x,!0)
s=A.a1(new A.I(v)).m(j).bd(0,"libraryId",i).dU().iv(new B.cD9())
x=A.aO(n,n,n,C.bS,n,n,new B.cDa(d),n,n,n,"Back",n)
w=A.aC(d,C.ab,y.J)
w=w==null?n:w.gW_()
w=A.id(C.a3,A.c(w==null?m:w,n,n,n,n,n,n,n,n,n),C.cq)
r=A.a([A.e2(D.aYu,D.dk5,new B.cDb(o,i),n)],y.p)
q=o.x
p=A.af(q).i("W<1,kq>")
q=A.Z(new A.W(q,new B.cDc(),p),p.i("aN.E"))
return A.h3(!1,A.atF(A.cm(A.cH(r,n,n,!0,!0,n,A.xY(n,n,n,2,!0,n,n,n,new B.cDd(o),n,C.lS,q,n,n),1,n,n,n,!1,n,!1,n,n,x,n,!0,n,n,n,n,n,w,n,n,n,1,n,!0),n,A.h5(new B.cDe(o,t,s),n,u,y.C),n,!1,n,n),0,6),new B.cDf(d),y.K)}}
var z=a.updateTypes(["a9(wf)","N(wf,wf)"])
B.cCM.prototype={
$1(d){var x=null,w=A.c('Desk "'+this.a+'" is currently assigned to active student "'+A.q(this.b)+'".\n\nTo prevent a double-booking collision, would you like to restore this student with an unassigned seat status?',x,x,x,x,x,x,x,x,x)
return A.bX(A.a([A.bb(C.b0,x,x,x,new B.cCK(d),x,x),A.cd(D.d06,new B.cCL(d),x)],y.p),x,x,w,x,x,x,x,D.cG7,x)},
$S:6}
B.cCK.prototype={
$0(){A.a4(this.a,!1).O(!1)
return null},
$S:0}
B.cCL.prototype={
$0(){A.a4(this.a,!1).O(!0)
return null},
$S:0}
B.cCS.prototype={
$1(d){var x=this
return new A.eY(new B.cCR(x.a,x.b,x.c,x.d,d),null)},
$S:16}
B.cCR.prototype={
$2(d,e){var x,w,v,u=this,t=null,s=u.a,r=C.d.p(s.a.a),q=u.b,p=A.c(u.c,t,t,t,t,t,C.bT,t,t,t),o=y.p
s=A.y(A.a([A.c(u.d,t,t,t,t,t,t,t,t,t),C.Q,A.c('To confirm, please type "'+q+'" below:',t,t,t,t,t,A.z(t,t,A.G(d).ax.fy,t,t,t,t,t,t,t,t,t,t,t,C.Y,t,t,!0,t,t,t,t,t,t,t,t),t,t,t),C.N,A.bB(t,C.ae,!0,t,!0,C.y,t,A.bE(),s,t,t,t,t,t,2,A.c6(t,C.T,t,C.cD,t,t,t,t,!0,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,q,t,t,t,t,t,t,t,t,t,!0,!0,!1,t,t,t,t,t,t,t,t,t,t,t,t,t,t),C.G,!0,t,!0,t,!1,t,C.as,t,t,t,t,t,t,t,t,1,t,t,!1,"\u2022",t,new B.cCO(e),t,t,t,!1,t,t,!1,t,!0,t,C.aa,t,t,t,t,t,t,t,t,t,t,t,t,!0,C.M,t,C.P,t,t,t,t)],o),C.x,t,C.f,C.C,0,C.o)
x=u.e
w=A.bb(C.b0,t,t,t,new B.cCP(x),t,t)
v=A.b3(C.a7,t,t,t,t,t,t,t,t)
return A.bX(A.a([w,A.cd(D.djC,r.toUpperCase()===q?new B.cCQ(x):t,v)],o),t,t,s,t,D.aVU,t,t,p,t)},
$S:30}
B.cCO.prototype={
$1(d){return this.a.$1(new B.cCN())},
$S:7}
B.cCN.prototype={
$0(){},
$S:0}
B.cCP.prototype={
$0(){A.a4(this.a,!1).O(!1)
return null},
$S:0}
B.cCQ.prototype={
$0(){A.a4(this.a,!1).O(!0)
return null},
$S:0}
B.cD8.prototype={
$2(d,e){var x,w
if(d)return
x=this.a
w=A.ag(x).c
w===$&&A.b()
if(w.de())A.ag(x).O(null)
else A.ag(x).b9("/admin/home",null)},
$S:27}
B.cD7.prototype={
$0(){var x=this.a,w=A.ag(x).c
w===$&&A.b()
return w.de()?A.ag(x).O(null):A.ag(x).b9("/admin/home",null)},
$S:0}
B.cD9.prototype={
$1(d){A.f4().$1("Global bin query note: "+A.q(d))},
$S:4}
B.cDf.prototype={
$2(d,e){var x,w
if(d)return
x=this.a
w=A.ag(x).c
w===$&&A.b()
if(w.de())A.ag(x).O(null)
else A.ag(x).b9("/admin/home",null)},
$S:27}
B.cDa.prototype={
$0(){var x=this.a,w=A.ag(x).c
w===$&&A.b()
return w.de()?A.ag(x).O(null):A.ag(x).b9("/admin/home",null)},
$S:0}
B.cDb.prototype={
$0(){return this.a.yU(this.b)},
$S:0}
B.cDd.prototype={
$1(d){var x=this.a
x.u(new B.cD6(x,d))},
$S:29}
B.cD6.prototype={
$0(){var x=this.a
x.w=x.x[this.b]},
$S:0}
B.cDc.prototype={
$1(d){return A.mK(null,null,d)},
$S:1918}
B.cDe.prototype={
$2(d,e){var x=null,w=e.c
if(w!=null)return A.aF(new A.R(C.bs,A.y(A.a([D.b_p,C.E,A.c(A.jd(w,x),x,x,x,x,x,C.GT,C.al,x,x)],y.p),C.k,x,C.f,C.C,0,C.o),x),x,x)
return A.h5(new B.cD5(this.a,this.c,e),x,this.b,y.C)},
$S:90}
B.cD5.prototype={
$2(d,e){return A.h5(new B.cD4(this.a,this.c,e),null,this.b,y.C)},
$S:344}
B.cD4.prototype={
$2(d,a0){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j=null,i="originalData",h="type",g="name",f={},e=this.b
if(e.a===C.fc&&e.b==null)return C.bi
x=y.N
w=A.H(x,y.v)
e=e.b
if(e!=null)for(e=e.ga2(),v=e.length,u=y.f,t=y.z,s=0;s<e.length;e.length===v||(0,A.Y)(e),++s){r=e[s]
q=r.H()
if(u.b(q.h(0,i))){p=u.a(q.h(0,i)).ii(0,x,t)
o=A.qq(j,j,x,t)
o.B(0,p)
o.B(0,q)
n=o}else n=q
p=n.h(0,h)
p=J.B(p==null?"student":p)
w.j(0,r.gaa(),new B.wf(r.gaa(),p.toLowerCase(),n))}e=this.c.b
if(e!=null)for(e=e.ga2(),v=e.length,u=y.z,s=0;s<e.length;e.length===v||(0,A.Y)(e),++s){r=e[s]
m=r.H()
if(m.h(0,"deletedAt")!=null&&!w.ar(r.gaa())){t=A.qq(j,j,x,u)
t.B(0,m)
t.j(0,"id",r.gaa())
t.j(0,h,"plan")
p=m.h(0,g)
t.j(0,g,p==null?"Plan":p)
p=m.h(0,g)
t.j(0,"displayName",p==null?"Plan":p)
w.j(0,r.gaa(),new B.wf(r.gaa(),"plan",t))}}e=a0.b
if(e!=null)for(e=e.ga2(),v=e.length,u=y.f,t=y.z,s=0;s<e.length;e.length===v||(0,A.Y)(e),++s){r=e[s]
if(!w.ar(r.gaa())){q=r.H()
if(u.b(q.h(0,i))){p=u.a(q.h(0,i)).ii(0,x,t)
o=A.qq(j,j,x,t)
o.B(0,p)
o.B(0,q)
n=o}else n=q
p=n.h(0,h)
p=J.B(p==null?"student":p)
w.j(0,r.gaa(),new B.wf(r.gaa(),p.toLowerCase(),n))}}e=w.$ti.i("cX<2>")
l=A.Z(new A.cX(w,e),e.i("P.E"))
C.h.e5(l,new B.cCW())
f.a=null
e=this.a
x=e.w
if(x==="Students"){x=A.af(l).i("ap<1>")
k=A.Z(new A.ap(l,new B.cCX(),x),x.i("P.E"))
f.a=k
x=k}else if(x==="Receipts & Payments"||x==="Receipts"||x==="Payments"){x=A.af(l).i("ap<1>")
k=A.Z(new A.ap(l,new B.cCY(),x),x.i("P.E"))
f.a=k
x=k}else if(x==="Plans"){x=A.af(l).i("ap<1>")
k=A.Z(new A.ap(l,new B.cCZ(),x),x.i("P.E"))
f.a=k
x=k}else if(x==="Sections"){x=A.af(l).i("ap<1>")
k=A.Z(new A.ap(l,new B.cD_(),x),x.i("P.E"))
f.a=k
x=k}else if(x==="Announcements"){x=A.af(l).i("ap<1>")
k=A.Z(new A.ap(l,new B.cD0(),x),x.i("P.E"))
f.a=k
x=k}else{f.a=l
x=l}x=x.length
if(x===0){e=e.w
return new A.z9(C.jF,"No deleted "+(e==="All"?"items":e.toLowerCase())+" found!","Deleted items appear here for 30 days and can be restored anytime.",j,j,j)}return A.kA(A.lK(j,new B.cD1(f,e),x,C.hP,j,new B.cD2(),!1),new B.cD3(e))},
$S:90}
B.cCW.prototype={
$2(d,e){var x,w,v,u="deletedAt",t=d.c.h(0,u),s=e.c.h(0,u)
if(t instanceof A.dL)x=A.eB(t.gbk())
else x=typeof t=="string"?A.dr(t):null
if(s instanceof A.dL)w=A.eB(s.gbk())
else w=typeof s=="string"?A.dr(s):null
v=x==null
if(v&&w==null)return 0
if(v)return 1
if(w==null)return-1
return w.bj(0,x)},
$S:z+1}
B.cCX.prototype={
$1(d){return d.b==="student"},
$S:z+0}
B.cCY.prototype={
$1(d){var x=d.b
return x==="receipt"||x==="payment"},
$S:z+0}
B.cCZ.prototype={
$1(d){return d.b==="plan"},
$S:z+0}
B.cD_.prototype={
$1(d){return d.b==="section"},
$S:z+0}
B.cD0.prototype={
$1(d){return d.b==="announcement"},
$S:z+0}
B.cD3.prototype={
$0(){var x=0,w=A.o(y.H),v=this
var $async$$0=A.k(function(d,e){if(d===1)return A.l(e,w)
for(;;)switch(x){case 0:v.a.u(new B.cCT())
x=2
return A.d(A.h0(C.oT,null,y.z),$async$$0)
case 2:return A.m(null,w)}})
return A.n($async$$0,w)},
$S:1}
B.cCT.prototype={
$0(){},
$S:0}
B.cD2.prototype={
$2(d,e){return C.c1},
$S:97}
B.cD1.prototype={
$2(a4,a5){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f=null,e="displayName",d="paymentMethod",a0="name",a1=this.a.a[a5],a2=a1.c,a3=a1.b
switch(a3){case"receipt":x=a2.h(0,e)
if(x==null){w=a2.h(0,"receiptNumber")
x="Receipt #"+A.q(w==null?a1.a:w)}w=A.aY(a2.h(0,"amount"))
w=w==null?f:C.l.N(w,0)
w=A.q(w==null?0:w)
v=a2.h(0,d)
u="Amount: \u20b9"+w+" \u2022 Paid via: "+A.q(v==null?"Cash":v)
t=C.df
s=C.bn
break
case"payment":x=a2.h(0,e)
if(x==null){w=A.aY(a2.h(0,"amount"))
w=w==null?f:C.l.N(w,0)
x="Payment: \u20b9"+A.q(w==null?0:w)}w=a2.h(0,d)
if(w==null)w=a2.h(0,"method")
u="Method: "+A.q(w==null?"Cash":w)
t=C.iG
s=C.V
break
case"plan":x=a2.h(0,a0)
if(x==null)x="Plan"
w=A.q(a2.h(0,"price"))
v=A.q(a2.h(0,"duration"))
r=a2.h(0,"durationUnit")
u="Fee: \u20b9"+w+" \u2022 "+v+" "+A.q(r==null?"months":r)
t=C.mw
s=C.fg
break
case"section":x=a2.h(0,a0)
if(x==null)x="Section / Hall"
w=a2.h(0,"totalSeats")
u=A.q(w==null?"Configured":w)+" seats"
t=C.r3
s=C.cn
break
case"announcement":x=a2.h(0,"title")
if(x==null)x="Announcement"
u=a2.h(0,"message")
if(u==null)u=""
t=C.hS
s=C.eJ
break
case"student":default:x=a2.h(0,a0)
if(x==null)x="Student"
q=a2.h(0,"phone")
if(q==null)q=""
p=a2.h(0,"seatId")
if(p==null)p=""
w=J.fd(q)?"Phone: "+A.q(q):""
u=w+(J.fd(p)?" \u2022 Seat: "+A.q(p):"")
t=C.fv
s=C.bx
break}o=a2.h(0,"deletedAt")
n=""
m=30
if(o!=null){l=o instanceof A.dL?A.eB(o.gbk()):f
if(typeof o=="string")l=A.dr(o)
if(l!=null){n=A.aG("dd MMM yyyy",f).a7(l)
m=C.j.a5(30-C.j.af(new A.ae(Date.now(),0,!1).cO(l).a,864e8),0,30)}}w=A.dh(s.l(0.12),f,A.X(t,s,f,f,f,22),f,f,f)
v=A.c(x,f,f,f,f,f,C.dX,f,f,f)
r=y.p
k=A.a([],r)
if(u.length!==0)k.push(A.c(u,f,f,f,f,f,C.of,f,f,f))
k.push(C.d7)
j=s.l(0.15)
i=A.i(4)
i=A.a([A.u(f,A.c(a3.toUpperCase(),f,f,f,f,f,A.z(f,f,s,f,f,f,f,f,f,f,f,10,f,f,C.w,f,f,!0,f,f,f,f,f,f,f,f),f,f,f),C.m,f,f,new A.w(j,f,f,i,f,f,C.q),f,f,f,f,C.bG,f,f,f),C.D],r)
if(n.length!==0)i.push(A.c("Deleted: "+n,f,f,f,f,f,C.kB,f,f,f))
i.push(C.cj)
j=m<=5
h=j?C.oI:C.fo
g=A.i(4)
i.push(A.u(f,A.c(""+m+" days left",f,f,f,f,f,A.z(f,f,j?C.fp:C.bo,f,f,f,f,f,f,f,f,10,f,f,C.w,f,f,!0,f,f,f,f,f,f,f,f),f,f,f),C.m,f,f,new A.w(h,f,f,g,f,f,C.q),f,f,f,f,C.bG,f,f,f))
k.push(A.r(i,C.k,C.f,C.i,0,f,f))
i=this.b
return A.c2(!1,f,f,f,!0,f,f,f,!0,f,f,w,f,f,f,f,f,!1,f,f,f,f,f,A.y(k,C.x,f,C.f,C.i,0,C.o),f,f,v,f,A.r(A.a([A.aO(f,f,f,C.a_m,f,f,new B.cCU(i,a1,a2),f,f,f,"Restore "+a3,f),A.aO(f,f,f,C.a0r,f,f,new B.cCV(i,a1),f,f,f,"Delete Forever",f)],r),C.k,C.f,C.C,0,f,f),f)},
$S:93}
B.cCU.prototype={
$0(){return this.a.wT(this.b.a,this.c)},
$S:0}
B.cCV.prototype={
$0(){return this.a.Jq(this.b.a)},
$S:0};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(B.wf,A.a0)
x(B.I0,A.p7)
x(B.aRV,A.on)
w(A.my,[B.cCM,B.cCS,B.cCO,B.cD9,B.cDd,B.cDc,B.cCX,B.cCY,B.cCZ,B.cD_,B.cD0])
w(A.p5,[B.cCK,B.cCL,B.cCN,B.cCP,B.cCQ,B.cD7,B.cDa,B.cDb,B.cD6,B.cD3,B.cCT,B.cCU,B.cCV])
w(A.p6,[B.cCR,B.cD8,B.cDf,B.cDe,B.cD5,B.cD4,B.cCW,B.cD2,B.cD1])})()
A.wm(b.typeUniverse,JSON.parse('{"I0":{"ak":[],"x":[]},"aRV":{"ao":["I0"]}}'))
var y=(function rtii(){var x=A.aB
return{J:x("mx"),s:x("a5<e>"),p:x("a5<x>"),j:x("T<@>"),P:x("ad<e,@>"),f:x("ad<@,@>"),K:x("a0"),C:x("de<ad<e,@>>"),N:x("e"),v:x("wf"),q:x("pJ"),y:x("a9"),z:x("@"),T:x("e?"),H:x("~")}})();(function constants(){var x=a.makeConstList
D.aVU=new A.A(C.dg,36,C.a7,null,null,null)
D.aYu=new A.A(C.C3,null,C.a7,null,null,null)
D.b_p=new A.A(C.j6,48,C.a7,null,null,null)
D.aV_=new A.A(C.dg,null,C.bn,null,null,null)
D.d7S=new A.h("Seat Already Occupied",null,null,null,null,null,null,null,null,null,null)
D.c3h=x([D.aV_,C.D,D.d7S],y.p)
D.cG7=new A.c7(C.ah,C.f,C.i,C.k,null,C.o,null,0,D.c3h,null)
D.deM=new A.h("Permanently deleted.",null,null,null,null,null,null,null,null,null,null)
D.cMe=new A.bK(D.deM,null,null,null,null,null,null,null,null,null,null,null,null,C.K,!1,null,null,null,C.y,null)
D.cZZ=new A.h("Recycle bin emptied.",null,null,null,null,null,null,null,null,null,null)
D.cN1=new A.bK(D.cZZ,null,null,null,null,null,null,null,null,null,null,null,null,C.K,!1,null,null,null,C.y,null)
D.d06=new A.h("Restore Without Seat",null,null,null,null,null,null,null,null,null,null)
D.djC=new A.h("Delete Permanently",null,null,null,null,null,null,null,null,null,null)
D.dk5=new A.h("Empty All",null,C.jY,null,null,null,null,null,null,null,null)})()};
(a=>{a["KvBisc/K4l1XKGlz+xKnbTGsNCk="]=a.current})($__dart_deferred_initializers__);