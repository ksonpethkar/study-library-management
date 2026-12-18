((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,C,E,B={
ein(){return new B.IN(null)},
wV:function wV(d,e,f){this.a=d
this.b=e
this.c=f},
IN:function IN(d){this.a=d},
aU_:function aU_(d){var _=this
_.w="All"
_.x=d
_.d=$
_.c=_.a=null},
cKX:function cKX(d,e){this.a=d
this.b=e},
cKV:function cKV(d){this.a=d},
cKW:function cKW(d){this.a=d},
cL2:function cL2(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
cL1:function cL1(d,e,f,g,h){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h},
cKZ:function cKZ(d){this.a=d},
cKY:function cKY(){},
cL_:function cL_(d){this.a=d},
cL0:function cL0(d){this.a=d},
cLj:function cLj(d){this.a=d},
cLi:function cLi(d){this.a=d},
cLk:function cLk(){},
cLq:function cLq(d){this.a=d},
cLl:function cLl(d){this.a=d},
cLm:function cLm(d,e){this.a=d
this.b=e},
cLo:function cLo(d){this.a=d},
cLh:function cLh(d,e){this.a=d
this.b=e},
cLn:function cLn(){},
cLp:function cLp(d,e,f){this.a=d
this.b=e
this.c=f},
cLg:function cLg(d,e,f){this.a=d
this.b=e
this.c=f},
cLf:function cLf(d,e,f){this.a=d
this.b=e
this.c=f},
cL6:function cL6(){},
cL7:function cL7(){},
cL8:function cL8(){},
cL9:function cL9(){},
cLa:function cLa(){},
cLb:function cLb(){},
cLe:function cLe(d){this.a=d},
cL3:function cL3(){},
cLd:function cLd(){},
cLc:function cLc(d,e){this.a=d
this.b=e},
cL4:function cL4(d,e,f){this.a=d
this.b=e
this.c=f},
cL5:function cL5(d,e){this.a=d
this.b=e}},D
J=c[1]
A=c[0]
C=c[2]
E=c[17]
B=a.updateHolder(c[12],B)
D=c[23]
B.wV.prototype={
G(){return this.c.$0()},
ga9(){return this.a}}
B.IN.prototype={
ab(){return new B.aU_(A.a(["All","Students","Receipts & Payments","Plans","Sections","Announcements"],y.s))}}
B.aU_.prototype={
x5(d,e){return this.bCm(d,e)},
bCm(d4,d5){var x=0,w=A.n(y.H),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,d0,d1,d2,d3
var $async$x5=A.j(function(d6,d7){if(d6===1){t.push(d7)
x=u}for(;;)switch(x){case 0:c8=s.gN().E($.aA(),y.T)
c9=c8==null?"":c8
if(J.ab(c9)===0){x=1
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
p=A.cF(b0.b(d5.h(0,"originalData"))?A.cF(b0.a(d5.h(0,"originalData")),b1,b2):A.cF(d5,b1,b2),b1,b2)
J.f4(p,"deletedAt")
J.f4(p,"type")
J.f4(p,"libraryId")
J.f4(p,"displayName")
J.f4(p,"expiresAt")
J.f4(p,"deletedBy")
J.f4(p,"originalData")
J.f4(p,"linkedPayments")
if(J.p(r,"plan"))J.N(p,"deletedAt",null)
x=J.p(r,"student")&&J.o(p,"seatId")!=null?3:4
break
case 3:b3=A.bi(J.o(p,"seatId"))
b4=$.f
b5=(b4==null?$.f=$.G():b4).D("[DEFAULT]")
A.C(b5,$.a5(),!0)
x=5
return A.d(A.a0(new A.F(b5)).n("libraries").v(c9).n("students").b7(0,"seatId",b3).b7(0,"membershipStatus","active").W(),$async$x5)
case 5:b6=d7
x=b6.ga3().length!==0?6:7
break
case 6:b7=C.h.ga6(b6.ga3()).G().h(0,"name")
if(b7==null)b7="another student"
b4=s.c
if(b4==null){x=1
break}x=8
return A.d(A.bA(null,null,!0,null,new B.cKX(b3,b7),b4,null,!0,!0,y.y),$async$x5)
case 8:if(d7!==!0){x=1
break}J.N(p,"seatId",null)
case 7:case 4:u=10
b4=$.f
b5=(b4==null?$.f=$.G():b4).D("[DEFAULT]")
b4=$.a5()
A.C(b5,b4,!0)
b8=A.a0(new A.F(b5))
o=A.ff(b8,b8.gdA().eN())
b8=$.f
b5=(b8==null?$.f=$.G():b8).D("[DEFAULT]")
A.C(b5,b4,!0)
n=A.a0(new A.F(b5)).n("libraries").v(c9).n(q).v(d4)
b8=$.f
b5=(b8==null?$.f=$.G():b8).D("[DEFAULT]")
A.C(b5,b4,!0)
m=A.a0(new A.F(b5)).n("libraries").v(c9).n("recycle_bin").v(d4)
b8=y.P
o.iz(n,p,A.de(!0),b8)
o.b.ki(m.gbZ())
if(J.p(r,"receipt")){b9=A.b2(d5.h(0,"amount"))
c0=b9==null?null:b9
l=c0==null?0:c0
b9=J.o(p,"status")
k=J.B(b9==null?"active":b9).toLowerCase()
if(l>0&&!J.p(k,"voided")){b9=$.f
b5=(b9==null?$.f=$.G():b9).D("[DEFAULT]")
A.C(b5,b4,!0)
A.aEj(o,A.a0(new A.F(b5)),c9,l,1,J.o(p,"createdAt"))}j=d5.h(0,"linkedPayments")
if(y.j.b(j))for(b4=J.bF(j);b4.F();){i=b4.ga1()
if(!b0.b(i))continue
h=A.cF(i,b1,b2)
b9=J.o(h,"id")
g=J.B(b9==null?"":b9)
b9=J.ab(g)
c1=$.f
if(b9!==0){b5=(c1==null?$.f=$.G():c1).D("[DEFAULT]")
A.C(b5,$.a5(),!0)
c2=A.a0(new A.F(b5)).n("libraries").v(c9).n("payments").v(g)}else{b5=(c1==null?$.f=$.G():c1).D("[DEFAULT]")
A.C(b5,$.a5(),!0)
c2=A.a0(new A.F(b5)).n("libraries").v(c9).n("payments").fU()}f=c2
J.N(h,"id",C.h.gak(f.a.b.a))
J.N(h,"aggregateSyncedByClient",!0)
o.iz(f,h,A.de(!0),b8)}}x=J.p(r,"payment")?13:14
break
case 13:b0=A.b2(J.o(p,"amount"))
if(b0==null)b0=null
if(b0==null){b0=A.b2(d5.h(0,"amount"))
if(b0==null)b0=null
l=b0}else l=b0
e=l==null?0:l
b0=J.o(p,"studentId")
d=A.Q(b0==null?d5.h(0,"studentId"):b0)
b0=J.o(p,"status")
if(b0==null)b0=d5.h(0,"status")
a0=J.B(b0==null?"":b0).toLowerCase()
if(e>0&&!J.p(a0,"voided")&&!J.p(a0,"cancelled")&&!J.p(a0,"refunded")){J.N(p,"aggregateSyncedByClient",!0)
o.iz(n,p,A.de(!0),b8)
b0=$.f
b5=(b0==null?$.f=$.G():b0).D("[DEFAULT]")
A.C(b5,$.a5(),!0)
b0=A.a0(new A.F(b5))
b2=J.o(p,"date")
if(b2==null)b2=J.o(p,"createdAt")
A.aEj(o,b0,c9,e,1,b2)}u=16
b0=$.f
b5=(b0==null?$.f=$.G():b0).D("[DEFAULT]")
A.C(b5,$.a5(),!0)
a1=A.a0(new A.F(b5)).n("libraries").v(c9).n("receipts")
x=19
return A.d(J.aqv(a1,"paymentId",d4).W(),$async$x5)
case 19:a2=d7
for(b0=a2.ga3(),b2=b0.length,b4=y.K,c3=0;c3<b0.length;b0.length===b2||(0,A.Z)(b0),++c3){a3=b0[c3]
b9=a3.gbL()
c1=$.aG()
c4=c1.aA()
c5=c1.aA()
c1=c1.a8()
o.ex(b9,A.I(["status","active","isDeleted",!1,"deletedAt",new A.a7(c4,c4),"voidReason",new A.a7(c5,c5),"updatedAt",new A.a7(c1,c1)],b1,b4),b8)}b0=J.o(p,"receiptId")
a4=J.B(b0==null?"":b0)
x=J.ab(a4)!==0?20:21
break
case 20:x=22
return A.d(a1.v(a4).W(),$async$x5)
case 22:a5=d7
if(a5.gaU()){b0=a5.gbL()
b2=$.aG()
b9=b2.aA()
c1=b2.aA()
b2=b2.a8()
o.ex(b0,A.I(["status","active","isDeleted",!1,"deletedAt",new A.a7(b9,b9),"voidReason",new A.a7(c1,c1),"updatedAt",new A.a7(b2,b2)],b1,b4),b8)}case 21:u=10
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
b5=(b0==null?$.f=$.G():b0).D("[DEFAULT]")
A.C(b5,$.a5(),!0)
x=29
return A.d(A.a0(new A.F(b5)).n("libraries").v(c9).n("students").v(d).W(),$async$x5)
case 29:a6=d7
if(a6.gaU()){b0=a6.G()
b0=A.b2(b0==null?null:b0.h(0,"pendingDueBalance"))
c7=b0==null?null:b0
a7=c7==null?0:c7
a8=C.l.a5(a7-e,0,1/0)
b0=a6.gbL()
b2=$.aG().a8()
o.ex(b0,A.I(["pendingDueBalance",a8,"updatedAt",new A.a7(b2,b2)],b1,y.K),b8)}u=10
x=28
break
case 26:u=25
d1=t.pop()
x=28
break
case 25:x=10
break
case 28:case 24:case 14:x=30
return A.d(o.b.eu(),$async$x5)
case 30:u=32
b0=$.f
b5=(b0==null?$.f=$.G():b0).D("[DEFAULT]")
A.C(b5,$.a5(),!0)
x=35
return A.d(A.a0(new A.F(b5)).n("recycle_bin").v(d4).a.aA(),$async$x5)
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
if(b0!=null)b0.K(y.q).f.a0(A.aI(null,null,null,C.X,C.aa,C.y,null,A.c("Restored "+r.toUpperCase()+" successfully! \u2713",null,null,null,null,null,null,null,null,null),null,C.H,null,null,null,null,null,null,null,null,null,null))
u=2
x=12
break
case 10:u=9
d3=t.pop()
a9=A.ad(d3)
b0=s.c
if(b0!=null)A.ct(b0,a9,"student")
x=12
break
case 9:x=2
break
case 12:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$x5,w)},
aIG(d,e,f,g){var x=null
return A.bA(x,x,!0,x,new B.cL2(new A.ax(C.at,$.ay()),f,g,e),d,x,!0,!0,y.y)},
JP(d){return this.bhH(d)},
bhH(d){var x=0,w=A.n(y.H),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i
var $async$JP=A.j(function(e,f){if(e===1){t.push(f)
x=u}for(;;)switch(x){case 0:l=s.gN().E($.aA(),y.T)
k=l==null?"":l
if(J.ab(k)===0){x=1
break}p=s.c
p.toString
x=3
return A.d(s.aIG(p,"This will permanently destroy this record. This action cannot be undone.","DELETE","Delete Forever?"),$async$JP)
case 3:if(f!==!0){x=1
break}u=5
p=$.f
o=(p==null?$.f=$.G():p).D("[DEFAULT]")
p=$.a5()
A.C(o,p,!0)
n=A.a0(new A.F(o))
r=A.ff(n,n.gdA().eN())
n=$.f
o=(n==null?$.f=$.G():n).D("[DEFAULT]")
A.C(o,p,!0)
n=A.a0(new A.F(o)).n("libraries").v(k).n("recycle_bin").v(d)
r.b.ki(n.gbZ())
n=$.f
o=(n==null?$.f=$.G():n).D("[DEFAULT]")
A.C(o,p,!0)
n=A.a0(new A.F(o)).n("libraries").v(k).n("plans").v(d)
r.b.ki(n.gbZ())
x=8
return A.d(r.b.eu(),$async$JP)
case 8:u=10
n=$.f
o=(n==null?$.f=$.G():n).D("[DEFAULT]")
A.C(o,p,!0)
x=13
return A.d(A.a0(new A.F(o)).n("recycle_bin").v(d).a.aA(),$async$JP)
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
if(p!=null)p.K(y.q).f.a0(D.cSD)
u=2
x=7
break
case 5:u=4
i=t.pop()
q=A.ad(i)
p=s.c
if(p!=null)A.Tf(p,q)
x=7
break
case 4:x=2
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$JP,w)},
za(d){return this.bjm(d)},
bjm(a2){var x=0,w=A.n(y.H),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1
var $async$za=A.j(function(a3,a4){if(a3===1){t.push(a4)
x=u}for(;;)switch(x){case 0:d=s.c
d.toString
x=3
return A.d(s.aIG(d,"This will permanently destroy ALL items in the recycle bin. No data can be restored afterwards.","EMPTY","Empty Recycle Bin?"),$async$za)
case 3:if(a4!==!0){x=1
break}u=5
d=$.f
i=(d==null?$.f=$.G():d).D("[DEFAULT]")
d=$.a5()
A.C(i,d,!0)
x=8
return A.d(A.a0(new A.F(i)).n("libraries").v(a2).n("recycle_bin").W(),$async$za)
case 8:r=a4
h=$.f
i=(h==null?$.f=$.G():h).D("[DEFAULT]")
A.C(i,d,!0)
d=A.a0(new A.F(i))
q=A.ff(d,d.gdA().eN())
for(d=r.ga3(),h=d.length,g=0;g<d.length;d.length===h||(0,A.Z)(d),++g){p=d[g]
f=p.gbL()
q.b.ki(f.gbZ())}d=$.f
i=(d==null?$.f=$.G():d).D("[DEFAULT]")
A.C(i,$.a5(),!0)
x=9
return A.d(A.a0(new A.F(i)).n("libraries").v(a2).n("plans").W(),$async$za)
case 9:o=a4
for(d=o.ga3(),h=d.length,g=0;g<d.length;d.length===h||(0,A.Z)(d),++g){n=d[g]
if(n.G().h(0,"deletedAt")!=null){f=n.gbL()
q.b.ki(f.gbZ())}}x=10
return A.d(q.b.eu(),$async$za)
case 10:u=12
d=$.f
i=(d==null?$.f=$.G():d).D("[DEFAULT]")
d=$.a5()
A.C(i,d,!0)
x=15
return A.d(A.a0(new A.F(i)).n("recycle_bin").b7(0,"libraryId",a2).W(),$async$za)
case 15:m=a4
h=$.f
i=(h==null?$.f=$.G():h).D("[DEFAULT]")
A.C(i,d,!0)
d=A.a0(new A.F(i))
l=A.ff(d,d.gdA().eN())
for(d=m.ga3(),h=d.length,g=0;g<d.length;d.length===h||(0,A.Z)(d),++g){k=d[g]
f=k.gbL()
l.b.ki(f.gbZ())}x=16
return A.d(l.b.eu(),$async$za)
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
if(d!=null)d.K(y.q).f.a0(D.cTt)
u=2
x=7
break
case 5:u=4
a1=t.pop()
j=A.ad(a1)
d=s.c
if(d!=null)A.ct(d,j,"student")
x=7
break
case 4:x=2
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$za,w)},
R(d){var x,w,v,u,t,s,r,q,p,o=this,n=null,m="Recycle Bin",l="[DEFAULT]",k="libraries",j="recycle_bin",i=o.gN().a_($.aA(),y.T)
if(i==null)i=""
if(i.length===0){x=A.aN(n,n,n,C.c1,n,n,new B.cLi(d),n,n,n,"Back",n)
w=A.aL(d,C.ah,y.J)
w=w==null?n:w.gWR()
return A.hB(!1,A.cj(A.cO(n,n,n,!0,!0,n,n,1,n,n,n,!1,n,!1,n,n,x,n,!0,n,n,n,n,n,A.iH(C.a1,A.c(w==null?m:w,n,n,n,n,n,n,n,n,n),C.cx),n,n,n,1,n,!0),n,E.VK,n,!1,n,n),new B.cLj(d),y.K)}x=$.f
v=(x==null?$.f=$.G():x).D(l)
x=$.a5()
A.C(v,x,!0)
u=A.a0(new A.F(v)).n(k).v(i).n(j).dc()
w=$.f
v=(w==null?$.f=$.G():w).D(l)
A.C(v,x,!0)
t=A.a0(new A.F(v)).n(k).v(i).n("plans").dc()
w=$.f
v=(w==null?$.f=$.G():w).D(l)
A.C(v,x,!0)
s=A.a0(new A.F(v)).n(j).b7(0,"libraryId",i).dc().hX(new B.cLk())
x=A.aN(n,n,n,C.c1,n,n,new B.cLl(d),n,n,n,"Back",n)
w=A.aL(d,C.ah,y.J)
w=w==null?n:w.gWR()
w=A.iH(C.a1,A.c(w==null?m:w,n,n,n,n,n,n,n,n,n),C.cx)
r=A.a([A.dO(D.b13,D.dt7,new B.cLm(o,i),n)],y.p)
q=o.x
p=A.ac(q).i("T<1,hD>")
q=A.V(new A.T(q,new B.cLn(),p),p.i("aE.E"))
return A.hB(!1,A.a51(A.cj(A.cO(r,n,n,!0,!0,n,A.ti(n,n,n,2,!0,n,n,n,new B.cLo(o),n,C.lr,q,n,n),1,n,n,n,!1,n,!1,n,n,x,n,!0,n,n,n,n,n,w,n,n,n,1,n,!0),n,A.fZ(new B.cLp(o,t,s),n,u,y.C),n,!1,n,n),0,6),new B.cLq(d),y.K)}}
var z=a.updateTypes(["a8(wV)","L(wV,wV)"])
B.cKX.prototype={
$1(d){var x=null,w=A.c('Desk "'+this.a+'" is currently assigned to active student "'+A.q(this.b)+'".\n\nTo prevent a double-booking collision, would you like to restore this student with an unassigned seat status?',x,x,x,x,x,x,x,x,x)
return A.bR(A.a([A.b5(C.aY,x,x,x,new B.cKV(d),x,x),A.c2(D.d7r,new B.cKW(d),x)],y.p),x,x,w,x,x,x,x,D.cLP,x)},
$S:6}
B.cKV.prototype={
$0(){A.a3(this.a,!1).P(!1)
return null},
$S:0}
B.cKW.prototype={
$0(){A.a3(this.a,!1).P(!0)
return null},
$S:0}
B.cL2.prototype={
$1(d){var x=this
return new A.f1(new B.cL1(x.a,x.b,x.c,x.d,d),null)},
$S:16}
B.cL1.prototype={
$2(d,e){var x,w,v,u=this,t=null,s=u.a,r=C.c.m(s.a.a),q=u.b,p=A.c(u.c,t,t,t,t,t,C.bE,t,t,t),o=y.p
s=A.y(A.a([A.c(u.d,t,t,t,t,t,t,t,t,t),C.Q,A.c('To confirm, please type "'+q+'" below:',t,t,t,t,t,A.A(t,t,A.J(d).ax.fy,t,t,t,t,t,t,t,t,t,t,t,C.W,t,t,!0,t,t,t,t,t,t,t,t),t,t,t),C.M,A.bl(t,C.a7,!0,t,!0,C.y,t,A.bn(),s,t,t,t,t,t,2,A.c4(t,C.S,t,C.cB,t,t,t,t,!0,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,q,t,t,t,t,t,t,t,t,t,!0,!0,!1,t,t,t,t,t,t,t,t,t,t,t,t,t,t),C.F,!0,t,!0,t,!1,t,C.am,t,t,t,t,t,t,t,t,1,t,t,!1,"\u2022",t,new B.cKZ(e),t,t,t,!1,t,t,!1,t,!0,t,C.a4,t,t,t,t,t,t,t,t,t,t,t,t,!0,C.N,t,C.P,t,t,t,t)],o),C.x,t,C.f,C.C,0,C.n)
x=u.e
w=A.b5(C.aY,t,t,t,new B.cL_(x),t,t)
v=A.b_(C.a5,t,t,t,t,t,t,t,t)
return A.bR(A.a([w,A.c2(D.dsD,r.toUpperCase()===q?new B.cL0(x):t,v)],o),t,t,s,t,D.aZj,t,t,p,t)},
$S:29}
B.cKZ.prototype={
$1(d){return this.a.$1(new B.cKY())},
$S:7}
B.cKY.prototype={
$0(){},
$S:0}
B.cL_.prototype={
$0(){A.a3(this.a,!1).P(!1)
return null},
$S:0}
B.cL0.prototype={
$0(){A.a3(this.a,!1).P(!0)
return null},
$S:0}
B.cLj.prototype={
$2(d,e){var x,w
if(d)return
x=this.a
w=A.ah(x).c
w===$&&A.b()
if(w.dN())A.ah(x).P(null)
else A.ah(x).b_("/admin/home",null)},
$S:31}
B.cLi.prototype={
$0(){var x=this.a,w=A.ah(x).c
w===$&&A.b()
return w.dN()?A.ah(x).P(null):A.ah(x).b_("/admin/home",null)},
$S:0}
B.cLk.prototype={
$1(d){A.fc().$1("Global bin query note: "+A.q(d))},
$S:4}
B.cLq.prototype={
$2(d,e){var x,w
if(d)return
x=this.a
w=A.ah(x).c
w===$&&A.b()
if(w.dN())A.ah(x).P(null)
else A.ah(x).b_("/admin/home",null)},
$S:31}
B.cLl.prototype={
$0(){var x=this.a,w=A.ah(x).c
w===$&&A.b()
return w.dN()?A.ah(x).P(null):A.ah(x).b_("/admin/home",null)},
$S:0}
B.cLm.prototype={
$0(){return this.a.za(this.b)},
$S:0}
B.cLo.prototype={
$1(d){var x=this.a
x.q(new B.cLh(x,d))},
$S:25}
B.cLh.prototype={
$0(){var x=this.a
x.w=x.x[this.b]},
$S:0}
B.cLn.prototype={
$1(d){return A.n4(null,null,d)},
$S:2005}
B.cLp.prototype={
$2(d,e){var x=null,w=e.c
if(w!=null)return A.aF(new A.P(C.bu,A.y(A.a([D.b35,C.E,A.c(A.iS(w,x),x,x,x,x,x,C.Ho,C.an,x,x)],y.p),C.k,x,C.f,C.C,0,C.n),x),x,x)
return A.fZ(new B.cLg(this.a,this.c,e),x,this.b,y.C)},
$S:69}
B.cLg.prototype={
$2(d,e){return A.fZ(new B.cLf(this.a,this.c,e),null,this.b,y.C)},
$S:347}
B.cLf.prototype={
$2(d,a0){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j=null,i="originalData",h="type",g="name",f={},e=this.b
if(e.a===C.fb&&e.b==null)return C.bj
x=y.N
w=A.K(x,y.v)
e=e.b
if(e!=null)for(e=e.ga3(),v=e.length,u=y.f,t=y.z,s=0;s<e.length;e.length===v||(0,A.Z)(e),++s){r=e[s]
q=r.G()
if(u.b(q.h(0,i))){p=u.a(q.h(0,i)).ie(0,x,t)
o=A.qJ(j,j,x,t)
o.B(0,p)
o.B(0,q)
n=o}else n=q
p=n.h(0,h)
p=J.B(p==null?"student":p)
w.j(0,r.ga9(),new B.wV(r.ga9(),p.toLowerCase(),n))}e=this.c.b
if(e!=null)for(e=e.ga3(),v=e.length,u=y.z,s=0;s<e.length;e.length===v||(0,A.Z)(e),++s){r=e[s]
m=r.G()
if(m.h(0,"deletedAt")!=null&&!w.ap(r.ga9())){t=A.qJ(j,j,x,u)
t.B(0,m)
t.j(0,"id",r.ga9())
t.j(0,h,"plan")
p=m.h(0,g)
t.j(0,g,p==null?"Plan":p)
p=m.h(0,g)
t.j(0,"displayName",p==null?"Plan":p)
w.j(0,r.ga9(),new B.wV(r.ga9(),"plan",t))}}e=a0.b
if(e!=null)for(e=e.ga3(),v=e.length,u=y.f,t=y.z,s=0;s<e.length;e.length===v||(0,A.Z)(e),++s){r=e[s]
if(!w.ap(r.ga9())){q=r.G()
if(u.b(q.h(0,i))){p=u.a(q.h(0,i)).ie(0,x,t)
o=A.qJ(j,j,x,t)
o.B(0,p)
o.B(0,q)
n=o}else n=q
p=n.h(0,h)
p=J.B(p==null?"student":p)
w.j(0,r.ga9(),new B.wV(r.ga9(),p.toLowerCase(),n))}}e=w.$ti.i("d2<2>")
l=A.V(new A.d2(w,e),e.i("O.E"))
C.h.dk(l,new B.cL6())
f.a=null
e=this.a
x=e.w
if(x==="Students"){x=A.ac(l).i("al<1>")
k=A.V(new A.al(l,new B.cL7(),x),x.i("O.E"))
f.a=k
x=k}else if(x==="Receipts & Payments"||x==="Receipts"||x==="Payments"){x=A.ac(l).i("al<1>")
k=A.V(new A.al(l,new B.cL8(),x),x.i("O.E"))
f.a=k
x=k}else if(x==="Plans"){x=A.ac(l).i("al<1>")
k=A.V(new A.al(l,new B.cL9(),x),x.i("O.E"))
f.a=k
x=k}else if(x==="Sections"){x=A.ac(l).i("al<1>")
k=A.V(new A.al(l,new B.cLa(),x),x.i("O.E"))
f.a=k
x=k}else if(x==="Announcements"){x=A.ac(l).i("al<1>")
k=A.V(new A.al(l,new B.cLb(),x),x.i("O.E"))
f.a=k
x=k}else{f.a=l
x=l}x=x.length
if(x===0){e=e.w
return new A.zL(C.jj,"No deleted "+(e==="All"?"items":e.toLowerCase())+" found!","Deleted items appear here for 30 days and can be restored anytime.",j,j,j)}return A.kT(A.lA(j,new B.cLc(f,e),x,C.i9,j,new B.cLd(),!1),new B.cLe(e))},
$S:69}
B.cL6.prototype={
$2(d,e){var x,w,v,u="deletedAt",t=d.c.h(0,u),s=e.c.h(0,u)
if(t instanceof A.e0)x=A.fi(t.gbq())
else x=typeof t=="string"?A.dQ(t):null
if(s instanceof A.e0)w=A.fi(s.gbq())
else w=typeof s=="string"?A.dQ(s):null
v=x==null
if(v&&w==null)return 0
if(v)return 1
if(w==null)return-1
return w.bh(0,x)},
$S:z+1}
B.cL7.prototype={
$1(d){return d.b==="student"},
$S:z+0}
B.cL8.prototype={
$1(d){var x=d.b
return x==="receipt"||x==="payment"},
$S:z+0}
B.cL9.prototype={
$1(d){return d.b==="plan"},
$S:z+0}
B.cLa.prototype={
$1(d){return d.b==="section"},
$S:z+0}
B.cLb.prototype={
$1(d){return d.b==="announcement"},
$S:z+0}
B.cLe.prototype={
$0(){var x=0,w=A.n(y.H),v=this
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:v.a.q(new B.cL3())
x=2
return A.d(A.h5(C.pe,null,y.z),$async$$0)
case 2:return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
B.cL3.prototype={
$0(){},
$S:0}
B.cLd.prototype={
$2(d,e){return C.c6},
$S:95}
B.cLc.prototype={
$2(a4,a5){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f=null,e="displayName",d="paymentMethod",a0="name",a1=this.a.a[a5],a2=a1.c,a3=a1.b
switch(a3){case"receipt":x=a2.h(0,e)
if(x==null){w=a2.h(0,"receiptNumber")
x="Receipt #"+A.q(w==null?a1.a:w)}w=A.b2(a2.h(0,"amount"))
w=w==null?f:C.l.O(w,0)
w=A.q(w==null?0:w)
v=a2.h(0,d)
u="Amount: \u20b9"+w+" \u2022 Paid via: "+A.q(v==null?"Cash":v)
t=C.d0
s=C.bn
break
case"payment":x=a2.h(0,e)
if(x==null){w=A.b2(a2.h(0,"amount"))
w=w==null?f:C.l.O(w,0)
x="Payment: \u20b9"+A.q(w==null?0:w)}w=a2.h(0,d)
if(w==null)w=a2.h(0,"method")
u="Method: "+A.q(w==null?"Cash":w)
t=C.iB
s=C.X
break
case"plan":x=a2.h(0,a0)
if(x==null)x="Plan"
w=A.q(a2.h(0,"price"))
v=A.q(a2.h(0,"duration"))
r=a2.h(0,"durationUnit")
u="Fee: \u20b9"+w+" \u2022 "+v+" "+A.q(r==null?"months":r)
t=C.mS
s=C.f_
break
case"section":x=a2.h(0,a0)
if(x==null)x="Section / Hall"
w=a2.h(0,"totalSeats")
u=A.q(w==null?"Configured":w)+" seats"
t=C.rx
s=C.cp
break
case"announcement":x=a2.h(0,"title")
if(x==null)x="Announcement"
u=a2.h(0,"message")
if(u==null)u=""
t=C.hP
s=C.f0
break
case"student":default:x=a2.h(0,a0)
if(x==null)x="Student"
q=a2.h(0,"phone")
if(q==null)q=""
p=a2.h(0,"seatId")
if(p==null)p=""
w=J.eG(q)?"Phone: "+A.q(q):""
u=w+(J.eG(p)?" \u2022 Seat: "+A.q(p):"")
t=C.fs
s=C.bz
break}o=a2.h(0,"deletedAt")
n=""
m=30
if(o!=null){l=o instanceof A.e0?A.fi(o.gbq()):f
if(typeof o=="string")l=A.dQ(o)
if(l!=null){n=A.aB("dd MMM yyyy",f).a2(l)
m=C.j.a5(30-C.j.ad(new A.ae(Date.now(),0,!1).ci(l).a,864e8),0,30)}}w=A.dk(s.k(0.12),f,A.Y(t,s,f,f,f,22),f,f,f)
v=A.c(x,f,f,f,f,f,C.dX,f,f,f)
r=y.p
k=A.a([],r)
if(u.length!==0)k.push(A.c(u,f,f,f,f,f,C.jw,f,f,f))
k.push(C.da)
j=s.k(0.15)
i=A.i(4)
i=A.a([A.t(f,A.c(a3.toUpperCase(),f,f,f,f,f,A.A(f,f,s,f,f,f,f,f,f,f,f,10,f,f,C.w,f,f,!0,f,f,f,f,f,f,f,f),f,f,f),C.m,f,f,new A.u(j,f,f,i,f,f,C.p),f,f,f,f,C.bB,f,f,f),C.D],r)
if(n.length!==0)i.push(A.c("Deleted: "+n,f,f,f,f,f,C.kP,f,f,f))
i.push(C.cn)
j=m<=5
h=j?C.p2:C.f8
g=A.i(4)
i.push(A.t(f,A.c(""+m+" days left",f,f,f,f,f,A.A(f,f,j?C.fz:C.bd,f,f,f,f,f,f,f,f,10,f,f,C.w,f,f,!0,f,f,f,f,f,f,f,f),f,f,f),C.m,f,f,new A.u(h,f,f,g,f,f,C.p),f,f,f,f,C.bB,f,f,f))
k.push(A.r(i,C.k,C.f,C.i,0,f,f))
i=this.b
return A.bZ(!1,f,f,f,!0,f,f,f,!0,f,f,w,f,f,f,f,f,!1,f,f,f,f,f,A.y(k,C.x,f,C.f,C.i,0,C.n),f,f,v,f,A.r(A.a([A.aN(f,f,f,C.a0R,f,f,new B.cL4(i,a1,a2),f,f,f,"Restore "+a3,f),A.aN(f,f,f,C.a21,f,f,new B.cL5(i,a1),f,f,f,"Delete Forever",f)],r),C.k,C.f,C.C,0,f,f),f)},
$S:97}
B.cL4.prototype={
$0(){return this.a.x5(this.b.a,this.c)},
$S:0}
B.cL5.prototype={
$0(){return this.a.JP(this.b.a)},
$S:0};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(B.wV,A.a4)
x(B.IN,A.rE)
x(B.aU_,A.qq)
w(A.o0,[B.cKX,B.cL2,B.cKZ,B.cLk,B.cLo,B.cLn,B.cL7,B.cL8,B.cL9,B.cLa,B.cLb])
w(A.rC,[B.cKV,B.cKW,B.cKY,B.cL_,B.cL0,B.cLi,B.cLl,B.cLm,B.cLh,B.cLe,B.cL3,B.cL4,B.cL5])
w(A.rD,[B.cL1,B.cLj,B.cLq,B.cLp,B.cLg,B.cLf,B.cL6,B.cLd,B.cLc])})()
A.Bw(b.typeUniverse,JSON.parse('{"IN":{"ak":[],"v":[]},"aU_":{"am":["IN"]}}'))
var y=(function rtii(){var x=A.aD
return{J:x("oB"),s:x("a6<e>"),p:x("a6<v>"),j:x("U<@>"),P:x("aa<e,@>"),f:x("aa<@,@>"),K:x("a4"),C:x("d_<aa<e,@>>"),N:x("e"),v:x("wV"),q:x("rk"),y:x("a8"),z:x("@"),T:x("e?"),H:x("~")}})();(function constants(){var x=a.makeConstList
D.aZj=new A.z(C.cJ,36,C.a5,null,null,null)
D.b13=new A.z(C.Cm,null,C.a5,null,null,null)
D.b35=new A.z(C.iA,48,C.a5,null,null,null)
D.aYj=new A.z(C.cJ,null,C.bn,null,null,null)
D.dg0=new A.h("Seat Already Occupied",null,null,null,null,null,null,null,null,null,null)
D.c7X=x([D.aYj,C.D,D.dg0],y.p)
D.cLP=new A.c8(C.ak,C.f,C.i,C.k,null,C.n,null,0,D.c7X,null)
D.dns=new A.h("Permanently deleted.",null,null,null,null,null,null,null,null,null,null)
D.cSD=new A.bL(D.dns,null,null,null,null,null,null,null,null,null,null,null,null,C.H,!1,null,null,null,C.y,null)
D.d6a=new A.h("Recycle bin emptied.",null,null,null,null,null,null,null,null,null,null)
D.cTt=new A.bL(D.d6a,null,null,null,null,null,null,null,null,null,null,null,null,C.H,!1,null,null,null,C.y,null)
D.d7r=new A.h("Restore Without Seat",null,null,null,null,null,null,null,null,null,null)
D.dsD=new A.h("Delete Permanently",null,null,null,null,null,null,null,null,null,null)
D.dt7=new A.h("Empty All",null,C.j4,null,null,null,null,null,null,null,null)})()};
(a=>{a["gQO2f7az0A6Vy4kXtNh/74TeRgs="]=a.current})($__dart_deferred_initializers__);