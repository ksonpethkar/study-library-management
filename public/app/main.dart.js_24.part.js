((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,B,A,C={
e53(){return new C.Fu(null)},
Fu:function Fu(d){this.a=d},
aLw:function aLw(d){var _=this
_.x=_.w="all"
_.y=""
_.z=100
_.Q=d
_.d=$
_.c=_.a=null},
c10:function c10(){},
c19:function c19(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i
_.r=j
_.w=k
_.x=l
_.y=m
_.z=n
_.Q=o
_.as=p
_.at=q
_.ax=r
_.ay=s
_.ch=t},
c18:function c18(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i
_.r=j
_.w=k
_.x=l
_.y=m
_.z=n
_.Q=o
_.as=p
_.at=q
_.ax=r
_.ay=s
_.ch=t
_.CW=u},
c14:function c14(d,e){this.a=d
this.b=e},
c15:function c15(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
c12:function c12(){},
c13:function c13(d){this.a=d},
c16:function c16(d,e,f){this.a=d
this.b=e
this.c=f},
c17:function c17(d){this.a=d},
c11:function c11(){},
c1o:function c1o(d){this.a=d},
c1p:function c1p(d,e,f){this.a=d
this.b=e
this.c=f},
c1h:function c1h(){},
c1i:function c1i(d){this.a=d},
c1j:function c1j(d){this.a=d},
c1k:function c1k(d,e){this.a=d
this.b=e},
c1l:function c1l(d){this.a=d},
c1g:function c1g(d){this.a=d},
c1m:function c1m(d){this.a=d},
c1f:function c1f(d,e){this.a=d
this.b=e},
c1n:function c1n(d,e,f,g,h,i){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i},
c1e:function c1e(){},
c1d:function c1d(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
c1b:function c1b(d){this.a=d},
c1a:function c1a(d){this.a=d},
c1c:function c1c(d,e,f){this.a=d
this.b=e
this.c=f},
c1_:function c1_(d,e){this.a=d
this.b=e},
c0Z:function c0Z(d,e){this.a=d
this.b=e},
c0Y:function c0Y(d,e){this.a=d
this.b=e},
c0X:function c0X(d,e){this.a=d
this.b=e}},D,E
J=c[1]
B=c[0]
A=c[2]
C=a.updateHolder(c[11],C)
D=c[16]
E=c[17]
C.Fu.prototype={
aa(){return new C.aLw(new B.ax(A.at,$.ay()))}}
C.aLw.prototype={
u(){var x=this.Q
x.U$=$.ay()
x.Z$=0
this.az()},
aef(d){d=d.toLowerCase()
if(d==="created"||d==="add")return"CREATED"
if(d==="deleted"||d==="remove")return"DELETED"
if(d==="updated"||d==="edit")return"UPDATED"
if(d==="restored")return"RESTORED"
if(d==="login")return"LOGIN"
if(d==="logout")return"LOGOUT"
if(d==="approved")return"APPROVED"
if(d==="rejected")return"REJECTED"
if(d==="voided")return"VOIDED"
if(d==="exported")return"EXPORT"
if(d==="imported")return"RESTORE"
return d.toUpperCase()},
aeg(d,e){d=d.toLowerCase()
if(d==="created"||d==="add"||d==="approved")return e?A.i0:A.cq
if(d==="deleted"||d==="remove"||d==="rejected"||d==="voided")return e?A.jb:A.ha
if(d==="updated"||d==="edit")return e?A.oT:A.f5
if(d==="restored")return e?A.VA:A.VF
if(d==="login"||d==="logout")return e?A.tL:A.kk
if(d==="exported"||d==="imported")return e?A.B3:A.WI
return e?A.c5:A.lj},
aB5(d,e){var x=this.aeg(d,e)
return x.k(e?0.2:0.12)},
a1q(d){if(d instanceof B.dZ)return B.fh(d.gbo())
if(typeof d=="string")return B.dO(d)
if(y.k.b(d))return d
return null},
aAQ(d){var x,w,v,u,t,s=d.h(0,"actorName")
if(s==null)s=d.h(0,"userName")
x=A.c.n(J.B(s==null?"":s))
s=d.h(0,"actorRole")
w=A.c.n(J.B(s==null?"":s))
s=d.h(0,"userEmail")
v=A.c.n(J.B(s==null?"":s))
s=d.h(0,"platform")
u=A.c.n(J.B(s==null?"":s))
if(x.length!==0)t=w.length!==0?x+" ("+w+")":x
else t=v.length!==0?v:"Admin"
return u.length!==0?t+" \u2022 "+u:t},
a_y(a4){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d=null,a0="amount",a1="studentName",a2=a4.h(0,"summary"),a3=a2==null?d:A.c.n(J.B(a2))
if(a3!=null&&a3.length!==0)return a3
a2=a4.h(0,"action")
x=J.B(a2==null?"":a2).toLowerCase()
a2=a4.h(0,"entityType")
w=J.B(a2==null?"":a2).toLowerCase()
a2=a4.h(0,"entityName")
v=a2==null?d:A.c.n(J.B(a2))
a2=y.P
u=a2.b(a4.h(0,"details"))?a2.a(a4.h(0,"details")):B.J(y.N,y.z)
if(w==="receipt"){a2=u.h(0,"receiptNumber")
if(a2==null)a2=v
t=J.B(a2==null?"":a2)
s=u.h(0,a0)!=null?"\u20b9"+B.q(u.h(0,a0)):""
if(x==="voided"){a2=t.length!==0?t:""
r=s.length!==0?"("+s+")":""
return A.c.n("Voided Receipt #"+a2+" "+r)}if(x==="deleted"){a2=t.length!==0?t:""
r=s.length!==0?"("+s+")":""
return A.c.n("Deleted Fee Receipt #"+a2+" "+r)}if(x==="created"){a2=t.length!==0?t:""
r=s.length!==0?"("+s+")":""
return A.c.n("Generated Fee Receipt #"+a2+" "+r)}return A.c.n("Receipt #"+(t.length!==0?t:"")+" ("+x+")")}if(w==="payment"){a2=v==null?u.h(0,a1):v
q=J.B(a2==null?"":a2)
a2=u.h(0,a0)
if(a2==null)a2=u.h(0,"voidedAmount")
s=a2==null?u.h(0,"deletedAmount"):a2
if(s==null)s=""
p=J.B(s).length!==0?"\u20b9"+B.q(s):""
a2=u.h(0,"event")
o=a2==null?d:J.B(a2)
if(o==null)o=x
n=q.length!==0?" for "+q:""
if(x==="voided"||o==="payment_voided")return A.c.n("Voided Payment "+p+n)
if(x==="deleted")return A.c.n("Deleted Payment Record "+p+n)
if(x==="created")return A.c.n("Recorded Payment "+p+n)
return A.c.n("Payment Updated "+p+n)}if(w==="expense"){a2=v==null?u.h(0,"title"):v
m=J.B(a2==null?"Expense":a2)
s=u.h(0,a0)!=null?" (\u20b9"+B.q(u.h(0,a0))+")":""
if(x==="created")return"Added Expense: "+m+s
if(x==="deleted")return"Deleted Expense: "+m+s
return"Updated Expense: "+m+s}if(w==="recyclebin"){a2=v==null?u.h(0,"displayName"):v
return"Permanently Deleted "+J.B(a2==null?"Item":a2)+" from Recycle Bin"}if(w==="student"){if((v==null?d:v.length!==0)===!0)a2=v
else{a2=u.h(0,"name")
if(a2==null)a2=u.h(0,a1)
if(a2==null)a2="Student"}l=J.B(a2)
if(x==="created")return"Enrolled Student: "+l
if(x==="deleted")return"Moved Student to Recycle Bin: "+l
if(x==="restored")return"Restored Student from Bin: "+l
if(J.p(u.h(0,"seatAssigned"),!0))return"Assigned Seat to "+l
return"Updated Student: "+l}if(w==="seat"||w==="section"){a2=v==null?u.h(0,"seatId"):v
if(a2==null)a2=u.h(0,"sectionName")
k=A.c.n(A.c.hY(A.c.n(J.B(a2==null?"":a2)),B.ag("^(Seat\\s*#*|#)+",!1,!1,!1),""))
if(x==="updated")return"Updated Seat / Layout "+(k.length!==0?"#"+k:"")
if(x==="created")return"Created Seat / Section "+(k.length!==0?k:"")
return A.c.n(x+" Seat "+k)}if(x==="login"){a2=u.h(0,"email")
j=a2==null?a4.h(0,"userEmail"):a2
return"Admin Login: "+B.q(j==null?"Admin":j)}if(w==="request"){a2=v==null?u.h(0,a1):v
q=J.B(a2==null?"Student":a2)
a2=u.h(0,"requestType")
if(a2==null)a2=u.h(0,"type")
i=J.B(a2==null?"":a2)
h=i.length!==0?" ("+i+")":""
if(x==="approved")return"Approved Request"+h+" for "+q
if(x==="rejected")return"Rejected Request"+h+" for "+q
return"Request"+h+": "+q+" ("+x+")"}if(x==="exported"){a2=u.h(0,"type")
return"Exported "+J.B(a2==null?"Backup":a2)}if(x==="imported")return"Restored Data from Backup File"
a2=a4.h(0,"message")
g=a2==null?d:J.B(a2)
if(g!=null&&g.length!==0)return g
f=x.length!==0?x[0].toUpperCase()+A.c.bp(x,1):"Action"
e=w.length!==0?w[0].toUpperCase()+A.c.bp(w,1):""
a2=v==null?"":v
return A.c.n(f+" "+e+" "+a2)},
bBQ(d){var x,w,v,u,t,s=null,r="entityId",q=d.h(0,"action")
q=J.B(q==null?"":q)
x=d.h(0,"entityType")
w=J.B(x==null?"":x).toLowerCase()
if(q.toLowerCase()==="deleted")q=w==="student"||w==="recyclebin"
else q=!1
if(q)return s
q=y.P
v=q.b(d.h(0,"details"))?q.a(d.h(0,"details")):A.fG
if(w==="student"){q=d.h(0,r)
q=q==null?s:J.B(q).length!==0
q=q===!0}else q=!1
if(q)return J.B(d.h(0,r))
q=v.h(0,"createdStudentId")
u=q==null?s:J.B(q)
if(u!=null&&u.length!==0)return u
q=v.h(0,"studentId")
t=q==null?s:J.B(q)
if(t!=null&&t.length!==0)return t
return s},
a_l(d){return this.bjx(d)},
bjx(a2){var x=0,w=B.n(y.H),v,u=this,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1
var $async$a_l=B.j(function(a3,a4){if(a3===1)return B.k(a4,w)
for(;;)switch(x){case 0:a1=u.c
a1.toString
a1=B.aK(a1,A.ah,y.J)
t=a2.length
if(t===0){t=u.c.K(y.q).f
a1=a1==null?null:a1.gTu()
t.a0(B.aI(null,null,null,null,null,A.y,null,B.c(a1==null?"No audit records found":a1,null,null,null,null,null,null,null,null,null),null,A.H,null,null,null,null,null,null,null,null,null,null))
x=1
break}s=new C.c10()
for(a1=y.s,r=0,q="Timestamp,Action,Category,Summary,Actor,Role,Email,Platform,RecordId,Reason\n";r<a2.length;a2.length===t||(0,B.Z)(a2),++r){p=a2[r]
o=u.a1q(p.h(0,"timestamp"))
n=o!=null?B.aB("yyyy-MM-dd HH:mm:ss",null).a3(o):""
m=p.h(0,"action")
l=u.aef(J.B(m==null?"":m))
m=p.h(0,"entityType")
m=J.B(m==null?"":m)
k=u.a_y(p)
j=p.h(0,"actorName")
i=J.B(j==null?"":j)
j=p.h(0,"actorRole")
h=J.B(j==null?"":j)
j=p.h(0,"userEmail")
g=J.B(j==null?"":j)
j=p.h(0,"platform")
f=J.B(j==null?"":j)
j=p.h(0,"entityId")
e=J.B(j==null?"":j)
j=p.h(0,"reason")
if(j==null){j=p.h(0,"details")
j=j==null?null:J.o(j,"reason")}d=J.B(j==null?"":j)
q+=A.h.aW(B.a([s.$1(n),s.$1(l),s.$1(m.toUpperCase()),s.$1(k),s.$1(i),s.$1(h),s.$1(g),s.$1(f),s.$1(e),s.$1(d)],a1),",")+"\n"}a0="audit_log_"+B.aB("yyyyMMdd_HHmm",null).a3(new B.ad(Date.now(),0,!1))+".csv"
x=3
return B.d(B.lT(A.cv.bw(q.charCodeAt(0)==0?q:q),a0,"text/csv"),$async$a_l)
case 3:a1=u.c
if(a1!=null)a1.K(y.q).f.a0(B.aI(null,null,null,null,null,A.y,null,B.c("Exported "+a2.length+" audit records ("+a0+")",null,null,null,null,null,null,null,null,null),null,A.H,null,null,null,null,null,null,null,null,null,null))
case 1:return B.l(v,w)}})
return B.m($async$a_l,w)},
bFC(a3,a4){var x,w,v,u,t,s,r,q,p,o,n,m,l=this,k=null,j="details",i=B.aK(a3,A.ah,y.J),h=B.I(a3).ax.a===A.ax,g=a4.h(0,"action"),f=J.B(g==null?"":g),e=l.aeg(f,h),d=l.aB5(f,h),a0=l.a_y(a4),a1=l.a1q(a4.h(0,"timestamp")),a2=a1!=null?B.aB("dd MMMM yyyy, hh:mm:ss a",k).a3(a1):"Unknown date"
g=a4.h(0,"actorName")
x=A.c.n(J.B(g==null?"":g))
g=a4.h(0,"actorRole")
w=A.c.n(J.B(g==null?"":g))
g=a4.h(0,"userEmail")
if(g==null)g=a4.h(0,"userName")
v=A.c.n(J.B(g==null?"Admin":g))
if(x.length!==0){g=w.length!==0?" ("+w+")":""
u=v.length!==0?"\n"+v:""
t=x+g+u}else t=v
g=a4.h(0,"platform")
s=A.c.n(J.B(g==null?"":g))
g=a4.h(0,"entityType")
r=J.B(g==null?"":g)
g=a4.h(0,"entityId")
q=J.B(g==null?"":g)
g=a4.h(0,"reason")
if(g==null){g=a4.h(0,j)
g=g==null?k:J.o(g,"reason")}p=A.c.n(J.B(g==null?"":g))
g=y.f
o=g.b(a4.h(0,"changes"))?B.d1(g.a(a4.h(0,"changes")),y.N,y.z):k
g=y.P
n=g.b(a4.h(0,j))?g.a(a4.h(0,j)):k
m=l.bBQ(a4)
g=h?D.aH7:A.B
B.dH(g,new C.c19(l,d,e,f,a2,s,h,a0,p,i,t,r,q,o,n,m,a3),a3,!0,A.ee,!1,!1,y.z)},
aAU(d){var x,w
if(d==null)return"\u2014"
x=A.c.n(J.B(d))
if(x.length===0)return"\u2014"
w=B.dO(x)
if(w!=null&&A.c.l(x,"T"))return B.aB("dd MMM yyyy",null).a3(w)
return x},
aAT(d){var x,w
if(D.akm.ap(d)){x=D.akm.h(0,d)
x.toString
return x}x=B.n8(d,B.ag("([A-Z])",!0,!1,!1),new C.c11(),null)
w=A.c.n(B.az(x,"_"," "))
if(w.length===0)return d
return w[0].toUpperCase()+A.c.bp(w,1)},
abS(d,e,f){var x=null,w=y.p,v=B.a([],w)
A.h.B(v,B.a([new B.P(A.xn,B.Y(f,A.aC,x,x,x,16),x),A.D],w))
v.push(B.F(B.y(B.a([B.c(d,x,x,x,x,x,B.A(x,x,A.aC,x,x,x,x,x,x,x,x,11.5,x,x,x,x,x,!0,x,x,x,x,x,x,x,x),x,x,x),A.aQ,B.c(e,x,x,x,x,x,A.h3,x,x,x)],w),A.x,x,A.f,A.i,0,A.o),1,x))
return new B.P(A.Bx,B.r(v,A.x,A.f,A.i,0,x,x),x)},
bu8(d){var x,w
if(this.x==="all")return!0
if(d==null)return!1
x=new B.ad(Date.now(),0,!1)
w=this.x
if(w==="today")return d.gbn()===B.bb(x)&&d.gbk()===B.bz(x)&&d.gbB()===B.ch(x)
if(w==="7d")return d.f6(x.da(-6048e8))
if(w==="month")return d.gbn()===B.bb(x)&&d.gbk()===B.bz(x)
return!0},
b9w(d){var x,w,v=d.h(0,"action"),u=J.B(v==null?"":v).toLowerCase()
v=d.h(0,"entityType")
x=J.B(v==null?"":v).toLowerCase()
switch(this.w){case"student":return x==="student"||A.c.l(u,"student")
case"receipt":return x==="receipt"||x==="payment"||x==="expense"||A.c.l(u,"receipt")
case"seat":v=!0
if(x!=="seat")if(x!=="section")if(!A.c.l(u,"seat")){w=d.h(0,"details")
if((w==null?null:J.o(w,"seatId"))==null){v=d.h(0,"details")
v=(v==null?null:J.o(v,"sectionId"))!=null}}return v
case"request":return x==="request"
case"staff":return x==="staff"||u==="login"||u==="logout"
case"system":return u==="exported"||u==="imported"||x==="settings"||x==="recyclebin"||x==="plan"||x==="announcement"
default:return!0}},
bu9(d){var x,w,v,u,t,s,r,q,p,o,n=this
if(n.y.length===0)return!0
x=n.a_y(d)
w=n.aAQ(d)
v=d.h(0,"userEmail")
v=J.B(v==null?"":v)
u=d.h(0,"action")
u=J.B(u==null?"":u)
t=d.h(0,"entityType")
t=J.B(t==null?"":t)
s=d.h(0,"entityId")
s=J.B(s==null?"":s)
r=d.h(0,"reason")
r=J.B(r==null?"":r)
q=d.h(0,"details")
q=q==null?null:J.B(q)
if(q==null)q=""
p=d.h(0,"changes")
p=p==null?null:J.B(p)
if(p==null)p=""
o=n.y
return A.c.l(x.toLowerCase(),o)||A.c.l(w.toLowerCase(),o)||A.c.l(v.toLowerCase(),o)||A.c.l(u.toLowerCase(),o)||A.c.l(t.toLowerCase(),o)||A.c.l(s.toLowerCase(),o)||A.c.l(r.toLowerCase(),o)||A.c.l(q.toLowerCase(),o)||A.c.l(p.toLowerCase(),o)},
R(d){var x,w,v=null,u=y.J,t=B.aK(d,A.ah,u),s=this.gN().a_($.aA(),y.T)
if(s==null)s=""
x=B.I(d)
if(s.length===0){t=B.aO(v,v,v,A.c0,v,v,new C.c1o(d),v,v,v,"Back",v)
u=B.aK(d,A.ah,u)
u=u==null?v:u.gLB()
return B.ck(B.cO(v,v,v,!0,!0,v,v,1,v,v,v,!1,v,!1,v,v,t,v,!0,v,v,v,v,v,B.c(u==null?"Audit Trail & Activity Log":u,v,v,v,v,v,v,v,v,v),v,v,v,1,v,!0),v,E.Vq,v,!1,v,v)}u=$.e
w=(u==null?$.e=$.G():u).D("[DEFAULT]")
B.C(w,$.a5(),!0)
return B.fY(new C.c1p(this,t,x.ax.a===A.ax),v,B.a_(new B.E(w)).m("libraries").v(s).m("audit_log").nB("timestamp",!0).cF(this.z).df(),y.C)},
EJ(d,e){var x=null,w=this.w
return B.eo(x,x,x,B.c(d,x,x,x,x,x,x,x,x,x),x,x,new C.c1_(this,e),x,w===e,x,x,A.af)},
Zn(d,e){var x=null,w=this.x
return B.iR(x,x,x,B.c(d,x,x,x,x,x,A.cO,x,x,x),x,new C.c0Y(this,e),w===e,x,x,!1,x,A.af)}}
var z=a.updateTypes([])
C.c10.prototype={
$1(d){return'"'+B.az(d,'"','""')+'"'},
$S:14}
C.c19.prototype={
$1(d){var x=this
return B.aD(new B.cy(A.qE,B.nZ(new C.c18(x.a,x.b,x.c,x.d,x.e,x.f,x.r,x.w,x.x,x.y,x.z,x.Q,x.as,x.at,x.ax,x.ay,d,x.ch),!1,0.65,0.92,0.4),null),null,null)},
$S:598}
C.c18.prototype={
$2(d,e){var x,w,v,u,t,s,r=this,q=null,p=B.aD(B.t(q,q,A.m,q,q,new B.u(A.c5,q,q,B.i(2),q,q,A.p),q,4,q,A.em,q,q,q,40),q,q),o=B.i(6),n=r.c,m=B.a1(n,1.2),l=r.a,k=y.p
o=B.a([B.t(q,B.c(l.aef(r.d),q,q,q,q,q,B.A(q,q,n,q,q,q,q,q,q,q,q,11,q,q,A.w,q,q,!0,q,0.8,q,q,q,q,q,q),q,q,q),A.m,q,q,new B.u(r.b,q,m,o,q,q,A.p),q,q,q,q,A.d6,q,q,q),A.ai,B.F(B.c(r.e,q,q,q,q,q,B.A(q,q,A.aC,q,q,q,q,q,q,q,q,12,q,q,q,q,q,!0,q,q,q,q,q,q,q,q),q,q,q),1,q)],k)
m=r.f
if(m.length!==0){x=r.r?A.hD:A.eD
w=B.i(6)
o.push(B.t(q,B.c(m,q,q,q,q,q,D.cWu,q,q,q),A.m,q,q,new B.u(x,q,q,w,q,q,A.p),q,q,q,q,A.cw,q,q,q))}p=B.a([p,B.r(o,A.k,A.f,A.i,0,q,q),A.E,B.c(r.w,q,q,q,q,q,D.cVf,q,q,q)],k)
o=r.x
if(o.length!==0){m=n.k(0.08)
x=B.i(8)
w=B.a1(n.k(0.3),1)
n=B.Y(A.uB,n,q,q,q,16)
v=r.y
v=v==null?q:v.gajX()
A.h.B(p,B.a([A.a7,B.t(q,B.r(B.a([n,A.D,B.F(B.c((v==null?"Reason / Note":v)+": "+o,q,q,q,q,q,A.S7,q,q,q),1,q)],k),A.x,A.f,A.i,0,q,q),A.m,q,q,new B.u(m,q,w,x,q,q,A.p),q,q,q,q,A.ch,q,q,q)],k))}p.push(A.ab)
p.push(A.fA)
p.push(A.av)
o=r.y
n=o==null
m=n?q:o.gajW()
if(m==null)m="Performed By"
p.push(l.abS(m,r.z,A.M8))
m=r.Q
if(m.length!==0){x=n?q:o.gajE()
if(x==null)x="Entity Category"
p.push(l.abS(x,m.toUpperCase(),A.ZQ))}m=r.as
if(m.length!==0){x=n?q:o.gajY()
p.push(l.abS(x==null?"Entity Record ID":x,m,A.rv))}m=r.at
if(m!=null&&m.a!==0){x=n?q:o.gajF()
x=B.c(x==null?"Changes (Before \u2192 After)":x,q,q,q,q,q,A.bE,q,q,q)
w=r.r
v=w?D.WJ:D.aHl
u=B.i(10)
t=B.a1(w?A.eS:A.bO,1)
s=B.D(m).i("df<1,2>")
s=B.h0(new B.df(m,s),new C.c14(l,w),s.i("O.E"),y.D)
m=B.X(s,B.D(s).i("O.E"))
A.h.B(p,B.a([A.E,x,A.N,B.t(q,B.y(m,A.x,q,A.f,A.i,0,A.o),A.m,q,q,new B.u(v,q,t,u,q,q,A.p),q,q,q,q,A.aK,q,q,1/0)],k))}p.push(new B.cZ(new C.c15(l,r.ax,o,r.r),q))
p.push(A.bn)
m=r.ay
if(m!=null){l=n?q:o.gajV()
A.h.B(p,B.a([B.bl(D.b6V,B.c(l==null?"Open Student Profile":l,q,q,q,q,q,q,q,q,q),new C.c16(r.ch,r.CW,m),q),A.N],k))}o=n?q:o.gq5()
p.push(B.iq(D.b3G,B.c(o==null?"Close":o,q,q,q,q,q,q,q,q,q),new C.c17(r.ch),q))
return B.fe(p,e,q,D.aNN,q,q,!1)},
$S:608}
C.c14.prototype={
$1(d){var x,w,v,u,t,s,r=null,q=d.b,p=y.f.b(q)?B.d1(q,y.N,y.z):A.fG
q=this.a
x=q.aAU(p.h(0,"from"))
w=q.aAU(p.h(0,"to"))
q=B.c(q.aAT(d.a),r,r,r,r,r,B.A(r,r,A.aC,r,r,r,r,r,r,r,r,11.5,r,r,A.w,r,r,!0,r,r,r,r,r,r,r,r),r,r,r)
v=A.a4.k(0.12)
u=B.i(6)
u=B.t(r,B.c(x,r,r,r,r,r,D.cX0,r,r,r),A.m,r,r,new B.u(v,r,r,u,r,r,A.p),r,r,r,r,A.cw,r,r,r)
v=A.X.k(0.14)
t=B.i(6)
s=y.p
return new B.P(A.hI,B.y(B.a([q,A.aE,B.r(B.a([new B.da(1,A.bf,u,r),D.cBk,new B.da(1,A.bf,B.t(r,B.c(w,r,r,r,r,r,B.A(r,r,this.b?A.vg:A.cq,r,r,r,r,r,r,r,r,11.5,r,r,A.W,r,r,!0,r,r,r,r,r,r,r,r),r,r,r),A.m,r,r,new B.u(v,r,r,t,r,r,A.p),r,r,r,r,A.cw,r,r,r),r)],s),A.k,A.f,A.i,0,r,r)],s),A.x,r,A.f,A.i,0,A.o),r)},
$S:631}
C.c15.prototype={
$1(d){var x,w,v,u,t,s,r=this,q=null,p=r.b
p=p==null?q:p.geY()
if(p==null)p=D.aBm
x=p.eI(p,new C.c12()).e_(0)
if(x.length===0)return A.aP
p=r.c
p=p==null?q:p.gajK()
p=B.c(p==null?"Operation Summary & Details":p,q,q,q,q,q,A.bE,q,q,q)
w=r.d
v=w?D.WJ:A.hn
u=B.i(10)
t=B.a1(w?A.eS:A.bO,1)
s=B.ae(x).i("U<1,P>")
w=B.X(new B.U(x,new C.c13(r.a),s),s.i("aF.E"))
return B.y(B.a([A.E,p,A.N,B.t(q,B.y(w,A.x,q,A.f,A.i,0,A.o),A.m,q,q,new B.u(v,q,t,u,q,q,A.p),q,q,q,q,A.aK,q,q,1/0)],y.p),A.x,q,A.f,A.i,0,A.o)},
$S:135}
C.c12.prototype={
$1(d){var x
if(d.a!=="libraryId"){x=d.b
x=x!=null&&A.c.n(B.q(x)).length!==0}else x=!1
return x},
$S:360}
C.c13.prototype={
$1(d){var x,w=null,v=this.a.aAT(d.a),u=d.b
if(B.kX(u))x=u?"Yes":"No"
else x=B.q(u)
return new B.P(A.hI,B.r(B.a([B.bi(B.c(v,w,w,w,w,w,B.A(w,w,A.aC,w,w,w,w,w,w,w,w,12,w,w,A.W,w,w,!0,w,w,w,w,w,w,w,w),w,w,w),w,124),A.D,B.F(B.c(x,w,w,w,w,w,A.att,w,w,w),1,w)],y.p),A.x,A.f,A.i,0,w,w),w)},
$S:631}
C.c16.prototype={
$0(){B.a4(this.a,!1).P(null)
B.ah(this.b).b6("/admin/students/"+this.c,null,y.X)},
$S:0}
C.c17.prototype={
$0(){B.a4(this.a,!1).P(null)
return null},
$S:0}
C.c11.prototype={
$1(d){return" "+B.q(d.fE(1))},
$S:37}
C.c1o.prototype={
$0(){var x=this.a,w=B.ah(x).c
w===$&&B.b()
return w.dW()?B.ah(x).P(null):B.ah(x).b3("/admin/home",null)},
$S:0}
C.c1p.prototype={
$2(d,e){var x,w,v,u,t,s,r,q,p,o,n,m,l,k=null,j=e.b,i=j==null?k:j.ga2()
if(i==null)i=B.a([],y.G)
j=B.ae(i).i("U<1,ab<f,@>>")
x=B.X(new B.U(i,new C.c1h(),j),j.i("aF.E"))
j=this.a
w=B.ae(x).i("al<1>")
v=B.X(new B.al(x,new C.c1i(j),w),w.i("O.E"))
w=B.aO(k,k,k,A.c0,k,k,new C.c1j(d),k,k,k,"Back",k)
u=B.aK(d,A.ah,y.J)
u=u==null?k:u.gLB()
u=B.c(u==null?"Audit Trail & Activity Log":u,k,k,k,k,k,k,k,k,k)
t=this.b
s=t==null
r=s?k:t.gajL()
if(r==null)r="Export CSV"
q=y.p
r=B.a([B.aO(k,k,k,A.y6,k,k,new C.c1k(j,v),k,k,k,r,k)],q)
p=s?k:t.gajZ()
if(p==null)p="Search student, phone, receipt, desk, or staff..."
o=j.y.length!==0?B.aO(k,k,k,A.ye,k,k,new C.c1l(j),k,k,k,k,k):k
u=B.cO(r,k,k,!0,!0,k,new B.Xi(new B.P(A.Y_,B.bo(k,A.a8,!1,k,!0,A.y,k,B.bq(),j.Q,k,k,k,k,k,2,B.c4(k,new B.eC(4,B.i(10),A.G),k,A.fC,k,k,k,k,!0,k,k,k,k,k,k,k,!0,k,k,k,k,k,k,k,k,k,k,k,k,k,k,p,k,k,k,k,k,!0,k,k,k,!0,!0,!1,k,A.Nx,k,k,k,k,k,k,o,k,k,k,k,k),A.F,!0,k,!0,k,!1,k,A.an,k,k,k,k,k,k,k,k,1,k,k,!1,"\u2022",k,new C.c1m(j),k,k,k,!1,k,k,!1,k,!0,k,A.a5,k,k,k,k,k,k,k,k,k,k,k,k,!0,A.M,k,A.P,k,k,k,k),k),D.cPx,k),1,k,k,k,!1,k,!1,k,k,w,k,!0,k,k,k,k,k,u,k,k,k,1,k,!0)
w=s?k:t.gajM()
w=j.EJ(w==null?"All Events":w,"all")
r=s?k:t.gajR()
r=j.EJ(r==null?"Students":r,"student")
p=s?k:t.gajN()
p=j.EJ(p==null?"Receipts & Fees":p,"receipt")
o=s?k:t.gajP()
o=j.EJ(o==null?"Seats & Layout":o,"seat")
n=s?k:t.gajO()
n=j.EJ(n==null?"Requests":n,"request")
m=s?k:t.gajQ()
m=j.EJ(m==null?"Staff & Security":m,"staff")
l=s?k:t.gajS()
w=B.bQ(B.r(B.a([w,A.D,r,A.D,p,A.D,o,A.D,n,A.D,m,A.D,j.EJ(l==null?"System & Backup":l,"system")],q),A.k,A.f,A.i,0,k,k),k,A.F,k,A.BD,k,k,A.ak)
r=s?k:t.gajH()
r=j.Zn(r==null?"All Dates":r,"all")
p=s?k:t.gajJ()
p=j.Zn(p==null?"Today":p,"today")
o=s?k:t.gajG()
o=j.Zn(o==null?"Last 7 Days":o,"7d")
s=s?k:t.gajI()
return B.ck(u,k,B.y(B.a([w,B.bQ(B.r(B.a([r,A.aq,p,A.aq,o,A.aq,j.Zn(s==null?"This Month":s,"month")],q),A.k,A.f,A.i,0,k,k),k,A.F,k,A.Y4,k,k,A.ak),A.c6,B.F(new B.cZ(new C.c1n(j,e,i,t,v,this.c),k),1,k)],q),A.k,k,A.f,A.i,0,A.o),k,!1,k,k)},
$S:1970}
C.c1h.prototype={
$1(d){return d.G()},
$S:115}
C.c1i.prototype={
$1(d){var x=this.a
return x.bu8(x.a1q(d.h(0,"timestamp")))&&x.b9w(d)&&x.bu9(d)},
$S:22}
C.c1j.prototype={
$0(){var x=this.a,w=B.ah(x).c
w===$&&B.b()
return w.dW()?B.ah(x).P(null):B.ah(x).b3("/admin/home",null)},
$S:0}
C.c1k.prototype={
$0(){return this.a.a_l(this.b)},
$S:0}
C.c1l.prototype={
$0(){var x=this.a
x.q(new C.c1g(x))},
$S:0}
C.c1g.prototype={
$0(){var x=this.a
x.y=""
x.Q.hS(A.fd)},
$S:0}
C.c1m.prototype={
$1(d){var x=this.a
return x.q(new C.c1f(x,d))},
$S:7}
C.c1f.prototype={
$0(){return this.a.y=A.c.n(this.b).toLowerCase()},
$S:0}
C.c1n.prototype={
$1(d){var x,w,v,u,t=this,s=null
if(t.b.a===A.f7&&t.c.length===0)return A.bi
x=t.c.length
if(x===0){x=t.d
w=x==null
v=w?s:x.gTu()
if(v==null)v="No audit records found"
x=w?s:x.gajU()
return new B.zA(D.aSX,v,x==null?"All administrative actions, fee receipts, expenses, and seat changes appear here in real-time.":x,s,s,s)}w=t.e
v=w.length
if(v===0){x=t.d
x=x==null?s:x.gTu()
return B.aD(new B.P(A.fm,B.c(x==null?"No matching audit records for this filter.":x,s,s,s,s,s,A.jv,s,s,s),s),s,s)}u=t.a
x=x>=u.z?1:0
return B.lv(s,new C.c1d(u,w,t.d,t.f),v+x,A.i2,s,new C.c1e(),!1)},
$S:24}
C.c1e.prototype={
$2(d,e){return A.c6},
$S:94}
C.c1d.prototype={
$2(d,e){var x,w,v,u,t,s,r,q,p,o,n,m,l=this,k=null,j=l.b
if(e===j.length){j=l.c
j=j==null?k:j.gajT()
return new B.P(A.aw,B.aD(B.bO(A.a2y,B.c(j==null?"Load older logs":j,k,k,k,k,k,k,k,k,k),new C.c1b(l.a),k),k,k),k)}x=j[e]
j=x.h(0,"action")
w=J.B(j==null?"":j)
j=l.a
v=j.a_y(x)
u=j.aAQ(x)
t=j.a1q(x.h(0,"timestamp"))
s=t!=null?B.aB("dd MMM yyyy, hh:mm a",k).a3(t):""
r=l.d
q=j.aeg(w,r)
p=j.aB5(w,r)
r=B.i(6)
o=B.a1(q,1.2)
r=B.t(k,B.c(j.aef(w),k,k,k,k,k,B.A(k,k,q,k,k,k,k,k,k,k,k,10,k,k,A.w,k,k,!0,k,0.6,k,k,k,k,k,k),k,k,k),A.m,k,k,new B.u(p,k,o,r,k,k,A.p),k,k,k,k,A.cY,k,k,k)
o=B.c(v,k,k,k,k,k,A.hx,k,k,k)
n=y.p
m=B.a([B.Y(A.M8,A.aC,k,k,k,13),A.ay,B.F(B.c(u,k,1,A.U,k,k,B.A(k,k,A.aC,k,k,k,k,k,k,k,k,11.5,k,k,k,k,k,!0,k,k,k,k,k,k,k,k),k,k,k),1,k)],n)
if(s.length!==0)A.h.B(m,B.a([A.D,B.c(s,k,k,k,k,k,B.A(k,k,A.e8,k,k,k,k,k,k,k,k,11,k,k,k,k,k,!0,k,k,k,k,k,k,k,k),k,k,k)],n))
return B.bf(!1,k,!0,new B.P(A.iP,B.r(B.a([r,A.a6,B.F(B.y(B.a([o,A.aE,B.r(m,A.k,A.f,A.i,0,k,k)],n),A.x,k,A.f,A.i,0,A.o),1,k),A.aq,A.Nj],n),A.x,A.f,A.i,0,k,k),k),k,!0,k,k,k,k,k,k,k,k,k,k,k,new C.c1c(j,d,x),k,k,k,k,k,k,k)},
$S:63}
C.c1b.prototype={
$0(){var x=this.a
return x.q(new C.c1a(x))},
$S:0}
C.c1a.prototype={
$0(){return this.a.z+=100},
$S:0}
C.c1c.prototype={
$0(){return this.a.bFC(this.b,this.c)},
$S:0}
C.c1_.prototype={
$1(d){var x=this.a
return x.q(new C.c0Z(x,this.b))},
$S:2}
C.c0Z.prototype={
$0(){return this.a.w=this.b},
$S:0}
C.c0Y.prototype={
$1(d){var x=this.a
return x.q(new C.c0X(x,this.b))},
$S:2}
C.c0X.prototype={
$0(){return this.a.x=this.b},
$S:0};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(C.Fu,B.rw)
x(C.aLw,B.qi)
w(B.nW,[C.c10,C.c19,C.c14,C.c15,C.c12,C.c13,C.c11,C.c1h,C.c1i,C.c1m,C.c1n,C.c1_,C.c0Y])
w(B.rv,[C.c18,C.c1p,C.c1e,C.c1d])
w(B.ru,[C.c16,C.c17,C.c1o,C.c1j,C.c1k,C.c1l,C.c1g,C.c1f,C.c1b,C.c1a,C.c1c,C.c0Z,C.c0X])})()
B.Bj(b.typeUniverse,JSON.parse('{"Fu":{"ak":[],"v":[]},"aLw":{"am":["Fu"]}}'))
var y=(function rtii(){var x=B.aC
return{J:x("ow"),k:x("ad"),G:x("a7<eI<ab<f,@>>>"),s:x("a7<f>"),p:x("a7<v>"),P:x("ab<f,@>"),f:x("ab<@,@>"),D:x("P"),C:x("cX<ab<f,@>>"),N:x("f"),q:x("rc"),z:x("@"),X:x("a3?"),T:x("f?"),H:x("~")}})();(function constants(){D.aBm=new B.oI(B.aC("oI<bn<f,@>>"))
D.aH7=new B.V(1,0.11764705882352941,0.11764705882352941,0.11764705882352941,A.A)
D.aHl=new B.V(1,0.9686274509803922,0.9686274509803922,0.9686274509803922,A.A)
D.WJ=new B.V(1,0.1568627450980392,0.1568627450980392,0.1568627450980392,A.A)
D.aNN=new B.ai(20,16,20,32)
D.aSX=new B.a2(61509,"MaterialIcons",null,!1)
D.b3G=new B.z(A.o_,18,null,null,null,null)
D.b6V=new B.z(A.uC,18,null,null,null,null)
D.cA0={studentName:0,studentId:1,createdStudentId:2,phone:3,email:4,membershipNumber:5,releasedSeat:6,seatId:7,movedToRecycleBin:8,permanentDelete:9,amount:10,voidedAmount:11,oldAmount:12,newAmount:13,receiptNumber:14,paymentMethod:15,method:16,requestType:17,rejectionReason:18,planName:19,planStartDate:20,planEndDate:21,membershipStatus:22,pendingDueBalance:23,walletBalance:24,title:25,category:26,itemType:27,displayName:28}
D.akm=new B.aQ(D.cA0,["Student Name","Student ID","Student ID","Phone","Email","Membership #","Released Seat","Desk / Seat","Moved to Recycle Bin","Permanent Delete","Amount (\u20b9)","Voided Amount (\u20b9)","Previous Amount (\u20b9)","New Amount (\u20b9)","Receipt #","Payment Method","Payment Method","Request Type","Rejection Reason","Plan Name","Plan Start","Plan End","Status","Pending Dues (\u20b9)","Wallet Credit (\u20b9)","Title","Category","Item Type","Item Name"],B.aC("aQ<f,f>"))
D.b71=new B.z(A.ks,14,A.aO,null,null,null)
D.cBk=new B.P(A.BF,D.b71,null)
D.cPx=new B.ao(1/0,60)
D.cVf=new B.S(!0,null,null,null,null,null,17.5,A.w,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.cWu=new B.S(!0,null,null,null,null,null,10.5,A.W,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.cX0=new B.S(!0,A.hN,null,null,null,null,11.5,null,null,null,null,null,null,null,null,null,null,A.hw,null,null,null,null,null,null,null,null)})()};
(a=>{a["dgBNJg87YfoJ19TqtZy7i3dYfiM="]=a.current})($__dart_deferred_initializers__);