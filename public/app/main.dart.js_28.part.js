((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,B,A,C={
e_N(){return new C.F6(null)},
F6:function F6(d){this.a=d},
aKC:function aKC(d){var _=this
_.x=_.w="all"
_.y=""
_.z=100
_.Q=d
_.d=$
_.c=_.a=null},
c_2:function c_2(){},
c_b:function c_b(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t){var _=this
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
c_a:function c_a(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u){var _=this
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
c_6:function c_6(d,e){this.a=d
this.b=e},
c_7:function c_7(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
c_4:function c_4(){},
c_5:function c_5(d){this.a=d},
c_8:function c_8(d,e,f){this.a=d
this.b=e
this.c=f},
c_9:function c_9(d){this.a=d},
c_3:function c_3(){},
c_q:function c_q(d){this.a=d},
c_r:function c_r(d,e,f){this.a=d
this.b=e
this.c=f},
c_j:function c_j(){},
c_k:function c_k(d){this.a=d},
c_l:function c_l(d){this.a=d},
c_m:function c_m(d,e){this.a=d
this.b=e},
c_n:function c_n(d){this.a=d},
c_i:function c_i(d){this.a=d},
c_o:function c_o(d){this.a=d},
c_h:function c_h(d,e){this.a=d
this.b=e},
c_p:function c_p(d,e,f,g,h,i){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i},
c_g:function c_g(){},
c_f:function c_f(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
c_d:function c_d(d){this.a=d},
c_c:function c_c(d){this.a=d},
c_e:function c_e(d,e,f){this.a=d
this.b=e
this.c=f},
c_1:function c_1(d,e){this.a=d
this.b=e},
c_0:function c_0(d,e){this.a=d
this.b=e},
c__:function c__(d,e){this.a=d
this.b=e},
bZZ:function bZZ(d,e){this.a=d
this.b=e}},D,E
J=c[1]
B=c[0]
A=c[2]
C=a.updateHolder(c[13],C)
D=c[18]
E=c[19]
C.F6.prototype={
ab(){return new C.aKC(new B.ay(A.au,$.ax()))}}
C.aKC.prototype={
u(){var x=this.Q
x.W$=$.ax()
x.a_$=0
this.aA()},
adP(d){d=d.toLowerCase()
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
adQ(d,e){d=d.toLowerCase()
if(d==="created"||d==="add"||d==="approved")return e?A.hR:A.cr
if(d==="deleted"||d==="remove"||d==="rejected"||d==="voided")return e?A.j2:A.hd
if(d==="updated"||d==="edit")return e?A.oL:A.fT
if(d==="restored")return e?A.V2:A.V6
if(d==="login"||d==="logout")return e?A.tz:A.kb
if(d==="exported"||d==="imported")return e?A.AX:A.Wb
return e?A.c6:A.lb},
aAT(d,e){var x=this.adQ(d,e)
return x.k(e?0.2:0.12)},
a0W(d){if(d instanceof B.dM)return B.eD(d.gbm())
if(typeof d=="string")return B.ds(d)
if(y.k.b(d))return d
return null},
aAD(d){var x,w,v,u,t,s=d.h(0,"actorName")
if(s==null)s=d.h(0,"userName")
x=A.d.n(J.B(s==null?"":s))
s=d.h(0,"actorRole")
w=A.d.n(J.B(s==null?"":s))
s=d.h(0,"userEmail")
v=A.d.n(J.B(s==null?"":s))
s=d.h(0,"platform")
u=A.d.n(J.B(s==null?"":s))
if(x.length!==0)t=w.length!==0?x+" ("+w+")":x
else t=v.length!==0?v:"Admin"
return u.length!==0?t+" \u2022 "+u:t},
a_4(a4){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d=null,a0="amount",a1="studentName",a2=a4.h(0,"summary"),a3=a2==null?d:A.d.n(J.B(a2))
if(a3!=null&&a3.length!==0)return a3
a2=a4.h(0,"action")
x=J.B(a2==null?"":a2).toLowerCase()
a2=a4.h(0,"entityType")
w=J.B(a2==null?"":a2).toLowerCase()
a2=a4.h(0,"entityName")
v=a2==null?d:A.d.n(J.B(a2))
a2=y.P
u=a2.b(a4.h(0,"details"))?a2.a(a4.h(0,"details")):B.H(y.N,y.z)
if(w==="receipt"){a2=u.h(0,"receiptNumber")
if(a2==null)a2=v
t=J.B(a2==null?"":a2)
s=u.h(0,a0)!=null?"\u20b9"+B.q(u.h(0,a0)):""
if(x==="voided"){a2=t.length!==0?t:""
r=s.length!==0?"("+s+")":""
return A.d.n("Voided Receipt #"+a2+" "+r)}if(x==="deleted"){a2=t.length!==0?t:""
r=s.length!==0?"("+s+")":""
return A.d.n("Deleted Fee Receipt #"+a2+" "+r)}if(x==="created"){a2=t.length!==0?t:""
r=s.length!==0?"("+s+")":""
return A.d.n("Generated Fee Receipt #"+a2+" "+r)}return A.d.n("Receipt #"+(t.length!==0?t:"")+" ("+x+")")}if(w==="payment"){a2=v==null?u.h(0,a1):v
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
if(x==="voided"||o==="payment_voided")return A.d.n("Voided Payment "+p+n)
if(x==="deleted")return A.d.n("Deleted Payment Record "+p+n)
if(x==="created")return A.d.n("Recorded Payment "+p+n)
return A.d.n("Payment Updated "+p+n)}if(w==="expense"){a2=v==null?u.h(0,"title"):v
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
k=A.d.n(A.d.il(A.d.n(J.B(a2==null?"":a2)),B.ah("^(Seat\\s*#*|#)+",!1,!1,!1),""))
if(x==="updated")return"Updated Seat / Layout "+(k.length!==0?"#"+k:"")
if(x==="created")return"Created Seat / Section "+(k.length!==0?k:"")
return A.d.n(x+" Seat "+k)}if(x==="login"){a2=u.h(0,"email")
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
f=x.length!==0?x[0].toUpperCase()+A.d.bq(x,1):"Action"
e=w.length!==0?w[0].toUpperCase()+A.d.bq(w,1):""
a2=v==null?"":v
return A.d.n(f+" "+e+" "+a2)},
bBl(d){var x,w,v,u,t,s=null,r="entityId",q=d.h(0,"action")
q=J.B(q==null?"":q)
x=d.h(0,"entityType")
w=J.B(x==null?"":x).toLowerCase()
if(q.toLowerCase()==="deleted")q=w==="student"||w==="recyclebin"
else q=!1
if(q)return s
q=y.P
v=q.b(d.h(0,"details"))?q.a(d.h(0,"details")):A.hm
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
ZT(d){return this.bja(d)},
bja(a2){var x=0,w=B.o(y.H),v,u=this,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1
var $async$ZT=B.j(function(a3,a4){if(a3===1)return B.l(a4,w)
for(;;)switch(x){case 0:a1=u.c
a1.toString
a1=B.aD(a1,A.ac,y.J)
t=a2.length
if(t===0){t=u.c.K(y.q).f
a1=a1==null?null:a1.gT5()
t.a1(B.aR(null,null,null,null,null,A.y,null,B.c(a1==null?"No audit records found":a1,null,null,null,null,null,null,null,null,null),null,A.K,null,null,null,null,null,null,null,null,null,null))
x=1
break}s=new C.c_2()
for(a1=y.s,r=0,q="Timestamp,Action,Category,Summary,Actor,Role,Email,Platform,RecordId,Reason\n";r<a2.length;a2.length===t||(0,B.Z)(a2),++r){p=a2[r]
o=u.a0W(p.h(0,"timestamp"))
n=o!=null?B.aC("yyyy-MM-dd HH:mm:ss",null).a3(o):""
m=p.h(0,"action")
l=u.adP(J.B(m==null?"":m))
m=p.h(0,"entityType")
m=J.B(m==null?"":m)
k=u.a_4(p)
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
j=j==null?null:J.k(j,"reason")}d=J.B(j==null?"":j)
q+=A.h.aZ(B.a([s.$1(n),s.$1(l),s.$1(m.toUpperCase()),s.$1(k),s.$1(i),s.$1(h),s.$1(g),s.$1(f),s.$1(e),s.$1(d)],a1),",")+"\n"}a0="audit_log_"+B.aC("yyyyMMdd_HHmm",null).a3(new B.ac(Date.now(),0,!1))+".csv"
x=3
return B.d(B.nS(A.cD.by(q.charCodeAt(0)==0?q:q),a0,"text/csv"),$async$ZT)
case 3:a1=u.c
if(a1!=null)a1.K(y.q).f.a1(B.aR(null,null,null,null,null,A.y,null,B.c("Exported "+a2.length+" audit records ("+a0+")",null,null,null,null,null,null,null,null,null),null,A.K,null,null,null,null,null,null,null,null,null,null))
case 1:return B.m(v,w)}})
return B.n($async$ZT,w)},
bF0(a3,a4){var x,w,v,u,t,s,r,q,p,o,n,m,l=this,k=null,j="details",i=B.aD(a3,A.ac,y.J),h=B.G(a3).ax.a===A.aw,g=a4.h(0,"action"),f=J.B(g==null?"":g),e=l.adQ(f,h),d=l.aAT(f,h),a0=l.a_4(a4),a1=l.a0W(a4.h(0,"timestamp")),a2=a1!=null?B.aC("dd MMMM yyyy, hh:mm:ss a",k).a3(a1):"Unknown date"
g=a4.h(0,"actorName")
x=A.d.n(J.B(g==null?"":g))
g=a4.h(0,"actorRole")
w=A.d.n(J.B(g==null?"":g))
g=a4.h(0,"userEmail")
if(g==null)g=a4.h(0,"userName")
v=A.d.n(J.B(g==null?"Admin":g))
if(x.length!==0){g=w.length!==0?" ("+w+")":""
u=v.length!==0?"\n"+v:""
t=x+g+u}else t=v
g=a4.h(0,"platform")
s=A.d.n(J.B(g==null?"":g))
g=a4.h(0,"entityType")
r=J.B(g==null?"":g)
g=a4.h(0,"entityId")
q=J.B(g==null?"":g)
g=a4.h(0,"reason")
if(g==null){g=a4.h(0,j)
g=g==null?k:J.k(g,"reason")}p=A.d.n(J.B(g==null?"":g))
g=y.f
o=g.b(a4.h(0,"changes"))?B.d1(g.a(a4.h(0,"changes")),y.N,y.z):k
g=y.P
n=g.b(a4.h(0,j))?g.a(a4.h(0,j)):k
m=l.bBl(a4)
g=h?D.aFO:A.B
B.dO(g,new C.c_b(l,d,e,f,a2,s,h,a0,p,i,t,r,q,o,n,m,a3),a3,!0,A.ek,!1,!1,y.z)},
aAH(d){var x,w
if(d==null)return"\u2014"
x=A.d.n(J.B(d))
if(x.length===0)return"\u2014"
w=B.ds(x)
if(w!=null&&A.d.l(x,"T"))return B.aC("dd MMM yyyy",null).a3(w)
return x},
aAG(d){var x,w
if(D.aju.aq(d)){x=D.aju.h(0,d)
x.toString
return x}x=B.mY(d,B.ah("([A-Z])",!0,!1,!1),new C.c_3(),null)
w=A.d.n(B.az(x,"_"," "))
if(w.length===0)return d
return w[0].toUpperCase()+A.d.bq(w,1)},
abs(d,e,f){var x=null,w=y.p,v=B.a([],w)
A.h.B(v,B.a([new B.R(A.xh,B.X(f,A.aD,x,x,x,16),x),A.D],w))
v.push(B.I(B.y(B.a([B.c(d,x,x,x,x,x,B.z(x,x,A.aD,x,x,x,x,x,x,x,x,11.5,x,x,x,x,x,!0,x,x,x,x,x,x,x,x),x,x,x),A.aN,B.c(e,x,x,x,x,x,A.i4,x,x,x)],w),A.x,x,A.f,A.i,0,A.o),1,x))
return new B.R(A.Br,B.r(v,A.x,A.f,A.i,0,x,x),x)},
btH(d){var x,w
if(this.x==="all")return!0
if(d==null)return!1
x=new B.ac(Date.now(),0,!1)
w=this.x
if(w==="today")return d.gbo()===B.bb(x)&&d.gbj()===B.bz(x)&&d.gbz()===B.cl(x)
if(w==="7d")return d.fC(x.dS(-6048e8))
if(w==="month")return d.gbo()===B.bb(x)&&d.gbj()===B.bz(x)
return!0},
b9g(d){var x,w,v=d.h(0,"action"),u=J.B(v==null?"":v).toLowerCase()
v=d.h(0,"entityType")
x=J.B(v==null?"":v).toLowerCase()
switch(this.w){case"student":return x==="student"||A.d.l(u,"student")
case"receipt":return x==="receipt"||x==="payment"||x==="expense"||A.d.l(u,"receipt")
case"seat":v=!0
if(x!=="seat")if(x!=="section")if(!A.d.l(u,"seat")){w=d.h(0,"details")
if((w==null?null:J.k(w,"seatId"))==null){v=d.h(0,"details")
v=(v==null?null:J.k(v,"sectionId"))!=null}}return v
case"request":return x==="request"
case"staff":return x==="staff"||u==="login"||u==="logout"
case"system":return u==="exported"||u==="imported"||x==="settings"||x==="recyclebin"||x==="plan"||x==="announcement"
default:return!0}},
btI(d){var x,w,v,u,t,s,r,q,p,o,n=this
if(n.y.length===0)return!0
x=n.a_4(d)
w=n.aAD(d)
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
return A.d.l(x.toLowerCase(),o)||A.d.l(w.toLowerCase(),o)||A.d.l(v.toLowerCase(),o)||A.d.l(u.toLowerCase(),o)||A.d.l(t.toLowerCase(),o)||A.d.l(s.toLowerCase(),o)||A.d.l(r.toLowerCase(),o)||A.d.l(q.toLowerCase(),o)||A.d.l(p.toLowerCase(),o)},
S(d){var x,w,v=null,u=y.J,t=B.aD(d,A.ac,u),s=this.gO().a0($.aA(),y.T)
if(s==null)s=""
x=B.G(d)
if(s.length===0){t=B.aL(v,v,v,A.bQ,v,v,new C.c_q(d),v,v,v,"Back",v)
u=B.aD(d,A.ac,u)
u=u==null?v:u.gLo()
return B.cm(B.cH(v,v,v,!0,!0,v,v,1,v,v,v,!1,v,!1,v,v,t,v,!0,v,v,v,v,v,B.c(u==null?"Audit Trail & Activity Log":u,v,v,v,v,v,v,v,v,v),v,v,v,1,v,!0),v,E.UT,v,!1,v,v)}u=$.f
w=(u==null?$.f=$.K():u).D("[DEFAULT]")
B.C(w,$.a6(),!0)
return B.h8(new C.c_r(this,t,x.ax.a===A.aw),v,B.a1(new B.J(w)).m("libraries").v(s).m("audit_log").qd("timestamp",!0).cP(this.z).dR(),y.C)},
Ez(d,e){var x=null,w=this.w
return B.eX(x,x,x,B.c(d,x,x,x,x,x,x,x,x,x),x,x,new C.c_1(this,e),x,w===e,x,x,A.aj)},
YV(d,e){var x=null,w=this.x
return B.iV(x,x,x,B.c(d,x,x,x,x,x,A.cS,x,x,x),x,new C.c__(this,e),w===e,x,x,!1,x,A.aj)}}
var z=a.updateTypes([])
C.c_2.prototype={
$1(d){return'"'+B.az(d,'"','""')+'"'},
$S:14}
C.c_b.prototype={
$1(d){var x=this
return B.aG(new B.cF(A.qo,B.oy(new C.c_a(x.a,x.b,x.c,x.d,x.e,x.f,x.r,x.w,x.x,x.y,x.z,x.Q,x.as,x.at,x.ax,x.ay,d,x.ch),!1,0.65,0.92,0.4),null),null,null)},
$S:426}
C.c_a.prototype={
$2(d,e){var x,w,v,u,t,s,r=this,q=null,p=B.aG(B.t(q,q,A.m,q,q,new B.v(A.c6,q,q,B.i(2),q,q,A.q),q,4,q,A.ee,q,q,q,40),q,q),o=B.i(6),n=r.c,m=B.a2(n,1.2),l=r.a,k=y.p
o=B.a([B.t(q,B.c(l.adP(r.d),q,q,q,q,q,B.z(q,q,n,q,q,q,q,q,q,q,q,11,q,q,A.w,q,q,!0,q,0.8,q,q,q,q,q,q),q,q,q),A.m,q,q,new B.v(r.b,q,m,o,q,q,A.q),q,q,q,q,A.dg,q,q,q),A.ak,B.I(B.c(r.e,q,q,q,q,q,B.z(q,q,A.aD,q,q,q,q,q,q,q,q,12,q,q,q,q,q,!0,q,q,q,q,q,q,q,q),q,q,q),1,q)],k)
m=r.f
if(m.length!==0){x=r.r?A.hu:A.eO
w=B.i(6)
o.push(B.t(q,B.c(m,q,q,q,q,q,D.cSJ,q,q,q),A.m,q,q,new B.v(x,q,q,w,q,q,A.q),q,q,q,q,A.cy,q,q,q))}p=B.a([p,B.r(o,A.k,A.f,A.i,0,q,q),A.E,B.c(r.w,q,q,q,q,q,D.cRx,q,q,q)],k)
o=r.x
if(o.length!==0){m=n.k(0.08)
x=B.i(8)
w=B.a2(n.k(0.3),1)
n=B.X(A.uu,n,q,q,q,16)
v=r.y
v=v==null?q:v.gajv()
A.h.B(p,B.a([A.af,B.t(q,B.r(B.a([n,A.D,B.I(B.c((v==null?"Reason / Note":v)+": "+o,q,q,q,q,q,A.RC,q,q,q),1,q)],k),A.x,A.f,A.i,0,q,q),A.m,q,q,new B.v(m,q,w,x,q,q,A.q),q,q,q,q,A.cg,q,q,q)],k))}p.push(A.ab)
p.push(A.fJ)
p.push(A.aA)
o=r.y
n=o==null
m=n?q:o.gaju()
if(m==null)m="Performed By"
p.push(l.abs(m,r.z,A.LM))
m=r.Q
if(m.length!==0){x=n?q:o.gajc()
if(x==null)x="Entity Category"
p.push(l.abs(x,m.toUpperCase(),A.Zi))}m=r.as
if(m.length!==0){x=n?q:o.gajw()
p.push(l.abs(x==null?"Entity Record ID":x,m,A.rh))}m=r.at
if(m!=null&&m.a!==0){x=n?q:o.gajd()
x=B.c(x==null?"Changes (Before \u2192 After)":x,q,q,q,q,q,A.bB,q,q,q)
w=r.r
v=w?D.Wc:D.aG1
u=B.i(10)
t=B.a2(w?A.eQ:A.bJ,1)
s=B.D(m).i("db<1,2>")
s=B.fU(new B.db(m,s),new C.c_6(l,w),s.i("P.E"),y.D)
m=B.Y(s,B.D(s).i("P.E"))
A.h.B(p,B.a([A.E,x,A.M,B.t(q,B.y(m,A.x,q,A.f,A.i,0,A.o),A.m,q,q,new B.v(v,q,t,u,q,q,A.q),q,q,q,q,A.aL,q,q,1/0)],k))}p.push(new B.d_(new C.c_7(l,r.ax,o,r.r),q))
p.push(A.bs)
m=r.ay
if(m!=null){l=n?q:o.gajt()
A.h.B(p,B.a([B.bq(D.b4R,B.c(l==null?"Open Student Profile":l,q,q,q,q,q,q,q,q,q),new C.c_8(r.ch,r.CW,m),q),A.M],k))}o=n?q:o.gq1()
p.push(B.iU(D.b1I,B.c(o==null?"Close":o,q,q,q,q,q,q,q,q,q),new C.c_9(r.ch),q))
return B.fE(p,e,q,D.aMl,q,q,!1)},
$S:1931}
C.c_6.prototype={
$1(d){var x,w,v,u,t,s,r=null,q=d.b,p=y.f.b(q)?B.d1(q,y.N,y.z):A.hm
q=this.a
x=q.aAH(p.h(0,"from"))
w=q.aAH(p.h(0,"to"))
q=B.c(q.aAG(d.a),r,r,r,r,r,B.z(r,r,A.aD,r,r,r,r,r,r,r,r,11.5,r,r,A.w,r,r,!0,r,r,r,r,r,r,r,r),r,r,r)
v=A.a5.k(0.12)
u=B.i(6)
u=B.t(r,B.c(x,r,r,r,r,r,D.cTf,r,r,r),A.m,r,r,new B.v(v,r,r,u,r,r,A.q),r,r,r,r,A.cy,r,r,r)
v=A.W.k(0.14)
t=B.i(6)
s=y.p
return new B.R(A.hT,B.y(B.a([q,A.aF,B.r(B.a([new B.d7(1,A.bh,u,r),D.cyC,new B.d7(1,A.bh,B.t(r,B.c(w,r,r,r,r,r,B.z(r,r,this.b?A.va:A.cr,r,r,r,r,r,r,r,r,11.5,r,r,A.X,r,r,!0,r,r,r,r,r,r,r,r),r,r,r),A.m,r,r,new B.v(v,r,r,t,r,r,A.q),r,r,r,r,A.cy,r,r,r),r)],s),A.k,A.f,A.i,0,r,r)],s),A.x,r,A.f,A.i,0,A.o),r)},
$S:432}
C.c_7.prototype={
$1(d){var x,w,v,u,t,s,r=this,q=null,p=r.b
p=p==null?q:p.gf0()
if(p==null)p=D.aAa
x=p.eL(p,new C.c_4()).dF(0)
if(x.length===0)return A.aT
p=r.c
p=p==null?q:p.gaji()
p=B.c(p==null?"Operation Summary & Details":p,q,q,q,q,q,A.bB,q,q,q)
w=r.d
v=w?D.Wc:A.hc
u=B.i(10)
t=B.a2(w?A.eQ:A.bJ,1)
s=B.af(x).i("W<1,R>")
w=B.Y(new B.W(x,new C.c_5(r.a),s),s.i("aJ.E"))
return B.y(B.a([A.E,p,A.M,B.t(q,B.y(w,A.x,q,A.f,A.i,0,A.o),A.m,q,q,new B.v(v,q,t,u,q,q,A.q),q,q,q,q,A.aL,q,q,1/0)],y.p),A.x,q,A.f,A.i,0,A.o)},
$S:143}
C.c_4.prototype={
$1(d){var x
if(d.a!=="libraryId"){x=d.b
x=x!=null&&A.d.n(B.q(x)).length!==0}else x=!1
return x},
$S:352}
C.c_5.prototype={
$1(d){var x,w=null,v=this.a.aAG(d.a),u=d.b
if(B.le(u))x=u?"Yes":"No"
else x=B.q(u)
return new B.R(A.hT,B.r(B.a([B.bk(B.c(v,w,w,w,w,w,B.z(w,w,A.aD,w,w,w,w,w,w,w,w,12,w,w,A.X,w,w,!0,w,w,w,w,w,w,w,w),w,w,w),w,124),A.D,B.I(B.c(x,w,w,w,w,w,A.ass,w,w,w),1,w)],y.p),A.x,A.f,A.i,0,w,w),w)},
$S:432}
C.c_8.prototype={
$0(){B.a4(this.a,!1).P(null)
B.ag(this.b).b2("/admin/students/"+this.c,null,y.X)},
$S:0}
C.c_9.prototype={
$0(){B.a4(this.a,!1).P(null)
return null},
$S:0}
C.c_3.prototype={
$1(d){return" "+B.q(d.fD(1))},
$S:38}
C.c_q.prototype={
$0(){var x=this.a,w=B.ag(x).c
w===$&&B.b()
return w.du()?B.ag(x).P(null):B.ag(x).bb("/admin/home",null)},
$S:0}
C.c_r.prototype={
$2(d,e){var x,w,v,u,t,s,r,q,p,o,n,m,l,k=null,j=e.b,i=j==null?k:j.ga2()
if(i==null)i=B.a([],y.G)
j=B.af(i).i("W<1,ae<e,@>>")
x=B.Y(new B.W(i,new C.c_j(),j),j.i("aJ.E"))
j=this.a
w=B.af(x).i("ao<1>")
v=B.Y(new B.ao(x,new C.c_k(j),w),w.i("P.E"))
w=B.aL(k,k,k,A.bQ,k,k,new C.c_l(d),k,k,k,"Back",k)
u=B.aD(d,A.ac,y.J)
u=u==null?k:u.gLo()
u=B.c(u==null?"Audit Trail & Activity Log":u,k,k,k,k,k,k,k,k,k)
t=this.b
s=t==null
r=s?k:t.gajj()
if(r==null)r="Export CSV"
q=y.p
r=B.a([B.aL(k,k,k,A.uD,k,k,new C.c_m(j,v),k,k,k,r,k)],q)
p=s?k:t.gajx()
if(p==null)p="Search student, phone, receipt, desk, or staff..."
o=j.y.length!==0?B.aL(k,k,k,A.ya,k,k,new C.c_n(j),k,k,k,k,k):k
u=B.cH(r,k,k,!0,!0,k,new B.WI(new B.R(A.Xs,B.bF(k,A.ae,!1,k,!0,A.y,k,B.bH(),j.Q,k,k,k,k,k,2,B.c7(k,new B.eE(4,B.i(10),A.F),k,A.fL,k,k,k,k,!0,k,k,k,k,k,k,k,!0,k,k,k,k,k,k,k,k,k,k,k,k,k,k,p,k,k,k,k,k,!0,k,k,k,!0,!0,!1,k,A.Na,k,k,k,k,k,k,o,k,k,k,k,k),A.G,!0,k,!0,k,!1,k,A.as,k,k,k,k,k,k,k,k,1,k,k,!1,"\u2022",k,new C.c_o(j),k,k,k,!1,k,k,!1,k,!0,k,A.aa,k,k,k,k,k,k,k,k,k,k,k,k,!0,A.N,k,A.P,k,k,k,k),k),D.cMc,k),1,k,k,k,!1,k,!1,k,k,w,k,!0,k,k,k,k,k,u,k,k,k,1,k,!0)
w=s?k:t.gajk()
w=j.Ez(w==null?"All Events":w,"all")
r=s?k:t.gajp()
r=j.Ez(r==null?"Students":r,"student")
p=s?k:t.gajl()
p=j.Ez(p==null?"Receipts & Fees":p,"receipt")
o=s?k:t.gajn()
o=j.Ez(o==null?"Seats & Layout":o,"seat")
n=s?k:t.gajm()
n=j.Ez(n==null?"Requests":n,"request")
m=s?k:t.gajo()
m=j.Ez(m==null?"Staff & Security":m,"staff")
l=s?k:t.gajq()
w=B.bO(B.r(B.a([w,A.D,r,A.D,p,A.D,o,A.D,n,A.D,m,A.D,j.Ez(l==null?"System & Backup":l,"system")],q),A.k,A.f,A.i,0,k,k),k,A.G,k,A.KD,k,k,A.ah)
r=s?k:t.gajf()
r=j.YV(r==null?"All Dates":r,"all")
p=s?k:t.gajh()
p=j.YV(p==null?"Today":p,"today")
o=s?k:t.gaje()
o=j.YV(o==null?"Last 7 Days":o,"7d")
s=s?k:t.gajg()
return B.cm(u,k,B.y(B.a([w,B.bO(B.r(B.a([r,A.ao,p,A.ao,o,A.ao,j.YV(s==null?"This Month":s,"month")],q),A.k,A.f,A.i,0,k,k),k,A.G,k,A.Xy,k,k,A.ah),A.c3,B.I(new B.d_(new C.c_p(j,e,i,t,v,this.c),k),1,k)],q),A.k,k,A.f,A.i,0,A.o),k,!1,k,k)},
$S:1933}
C.c_j.prototype={
$1(d){return d.H()},
$S:121}
C.c_k.prototype={
$1(d){var x=this.a
return x.btH(x.a0W(d.h(0,"timestamp")))&&x.b9g(d)&&x.btI(d)},
$S:21}
C.c_l.prototype={
$0(){var x=this.a,w=B.ag(x).c
w===$&&B.b()
return w.du()?B.ag(x).P(null):B.ag(x).bb("/admin/home",null)},
$S:0}
C.c_m.prototype={
$0(){return this.a.ZT(this.b)},
$S:0}
C.c_n.prototype={
$0(){var x=this.a
x.t(new C.c_i(x))},
$S:0}
C.c_i.prototype={
$0(){var x=this.a
x.y=""
x.Q.hQ(A.f8)},
$S:0}
C.c_o.prototype={
$1(d){var x=this.a
return x.t(new C.c_h(x,d))},
$S:7}
C.c_h.prototype={
$0(){return this.a.y=A.d.n(this.b).toLowerCase()},
$S:0}
C.c_p.prototype={
$1(d){var x,w,v,u,t=this,s=null
if(t.b.a===A.fh&&t.c.length===0)return A.bk
x=t.c.length
if(x===0){x=t.d
w=x==null
v=w?s:x.gT5()
if(v==null)v="No audit records found"
x=w?s:x.gajs()
return new B.zj(D.aRn,v,x==null?"All administrative actions, fee receipts, expenses, and seat changes appear here in real-time.":x,s,s,s)}w=t.e
v=w.length
if(v===0){x=t.d
x=x==null?s:x.gT5()
return B.aG(new B.R(A.fj,B.c(x==null?"No matching audit records for this filter.":x,s,s,s,s,s,A.jq,s,s,s),s),s,s)}u=t.a
x=x>=u.z?1:0
return B.lM(s,new C.c_f(u,w,t.d,t.f),v+x,A.hU,s,new C.c_g(),!1)},
$S:23}
C.c_g.prototype={
$2(d,e){return A.c3},
$S:97}
C.c_f.prototype={
$2(d,e){var x,w,v,u,t,s,r,q,p,o,n,m,l=this,k=null,j=l.b
if(e===j.length){j=l.c
j=j==null?k:j.gajr()
return new B.R(A.aC,B.aG(B.bZ(D.b5q,B.c(j==null?"Load older logs":j,k,k,k,k,k,k,k,k,k),new C.c_d(l.a),k),k,k),k)}x=j[e]
j=x.h(0,"action")
w=J.B(j==null?"":j)
j=l.a
v=j.a_4(x)
u=j.aAD(x)
t=j.a0W(x.h(0,"timestamp"))
s=t!=null?B.aC("dd MMM yyyy, hh:mm a",k).a3(t):""
r=l.d
q=j.adQ(w,r)
p=j.aAT(w,r)
r=B.i(6)
o=B.a2(q,1.2)
r=B.t(k,B.c(j.adP(w),k,k,k,k,k,B.z(k,k,q,k,k,k,k,k,k,k,k,10,k,k,A.w,k,k,!0,k,0.6,k,k,k,k,k,k),k,k,k),A.m,k,k,new B.v(p,k,o,r,k,k,A.q),k,k,k,k,A.d2,k,k,k)
o=B.c(v,k,k,k,k,k,A.hI,k,k,k)
n=y.p
m=B.a([B.X(A.LM,A.aD,k,k,k,13),A.av,B.I(B.c(u,k,1,A.U,k,k,B.z(k,k,A.aD,k,k,k,k,k,k,k,k,11.5,k,k,k,k,k,!0,k,k,k,k,k,k,k,k),k,k,k),1,k)],n)
if(s.length!==0)A.h.B(m,B.a([A.D,B.c(s,k,k,k,k,k,B.z(k,k,A.dR,k,k,k,k,k,k,k,k,11,k,k,k,k,k,!0,k,k,k,k,k,k,k,k),k,k,k)],n))
return B.be(!1,k,!0,new B.R(A.ij,B.r(B.a([r,A.a4,B.I(B.y(B.a([o,A.aF,B.r(m,A.k,A.f,A.i,0,k,k)],n),A.x,k,A.f,A.i,0,A.o),1,k),A.ao,A.MX],n),A.x,A.f,A.i,0,k,k),k),k,!0,k,k,k,k,k,k,k,k,k,k,k,new C.c_e(j,d,x),k,k,k,k,k,k,k)},
$S:66}
C.c_d.prototype={
$0(){var x=this.a
return x.t(new C.c_c(x))},
$S:0}
C.c_c.prototype={
$0(){return this.a.z+=100},
$S:0}
C.c_e.prototype={
$0(){return this.a.bF0(this.b,this.c)},
$S:0}
C.c_1.prototype={
$1(d){var x=this.a
return x.t(new C.c_0(x,this.b))},
$S:2}
C.c_0.prototype={
$0(){return this.a.w=this.b},
$S:0}
C.c__.prototype={
$1(d){var x=this.a
return x.t(new C.bZZ(x,this.b))},
$S:2}
C.bZZ.prototype={
$0(){return this.a.x=this.b},
$S:0};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(C.F6,B.pe)
x(C.aKC,B.ot)
w(B.mC,[C.c_2,C.c_b,C.c_6,C.c_7,C.c_4,C.c_5,C.c_3,C.c_j,C.c_k,C.c_o,C.c_p,C.c_1,C.c__])
w(B.pd,[C.c_a,C.c_r,C.c_g,C.c_f])
w(B.pc,[C.c_8,C.c_9,C.c_q,C.c_l,C.c_m,C.c_n,C.c_i,C.c_h,C.c_d,C.c_c,C.c_e,C.c_0,C.bZZ])})()
B.wu(b.typeUniverse,JSON.parse('{"F6":{"ak":[],"w":[]},"aKC":{"ap":["F6"]}}'))
var y=(function rtii(){var x=B.aB
return{J:x("mB"),k:x("ac"),G:x("a7<f8<ae<e,@>>>"),s:x("a7<e>"),p:x("a7<w>"),P:x("ae<e,@>"),f:x("ae<@,@>"),D:x("R"),C:x("de<ae<e,@>>"),N:x("e"),q:x("pQ"),z:x("@"),X:x("a0?"),T:x("e?"),H:x("~")}})();(function constants(){D.aAa=new B.oz(B.aB("oz<bo<e,@>>"))
D.aFO=new B.U(1,0.11764705882352941,0.11764705882352941,0.11764705882352941,A.A)
D.aG1=new B.U(1,0.9686274509803922,0.9686274509803922,0.9686274509803922,A.A)
D.Wc=new B.U(1,0.1568627450980392,0.1568627450980392,0.1568627450980392,A.A)
D.aMl=new B.ai(20,16,20,32)
D.aRn=new B.a3(61509,"MaterialIcons",null,!1)
D.b1I=new B.A(A.nP,18,null,null,null,null)
D.b4R=new B.A(A.uv,18,null,null,null,null)
D.b5q=new B.A(A.fX,18,null,null,null,null)
D.cxl={studentName:0,studentId:1,createdStudentId:2,phone:3,email:4,membershipNumber:5,releasedSeat:6,seatId:7,movedToRecycleBin:8,permanentDelete:9,amount:10,voidedAmount:11,oldAmount:12,newAmount:13,receiptNumber:14,paymentMethod:15,method:16,requestType:17,rejectionReason:18,planName:19,planStartDate:20,planEndDate:21,membershipStatus:22,pendingDueBalance:23,walletBalance:24,title:25,category:26,itemType:27,displayName:28}
D.aju=new B.aP(D.cxl,["Student Name","Student ID","Student ID","Phone","Email","Membership #","Released Seat","Desk / Seat","Moved to Recycle Bin","Permanent Delete","Amount (\u20b9)","Voided Amount (\u20b9)","Previous Amount (\u20b9)","New Amount (\u20b9)","Receipt #","Payment Method","Payment Method","Request Type","Rejection Reason","Plan Name","Plan Start","Plan End","Status","Pending Dues (\u20b9)","Wallet Credit (\u20b9)","Title","Category","Item Type","Item Name"],B.aB("aP<e,e>"))
D.b4Y=new B.A(A.kl,14,A.aO,null,null,null)
D.cyC=new B.R(A.Bz,D.b4Y,null)
D.cMc=new B.am(1/0,60)
D.cRx=new B.S(!0,null,null,null,null,null,17.5,A.w,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.cSJ=new B.S(!0,null,null,null,null,null,10.5,A.X,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.cTf=new B.S(!0,A.hZ,null,null,null,null,11.5,null,null,null,null,null,null,null,null,null,null,A.hH,null,null,null,null,null,null,null,null)})()};
(a=>{a["5koLtEO84hwOj8fArVAdG8dyqKI="]=a.current})($__dart_deferred_initializers__);