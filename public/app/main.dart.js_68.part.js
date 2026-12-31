((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,B,A,C={
eeA(){return new C.FZ(null)},
FZ:function FZ(d){this.a=d},
aMM:function aMM(d){var _=this
_.x=_.w="all"
_.y=""
_.z=100
_.Q=d
_.ax=_.at=_.as=null
_.d=$
_.c=_.a=null},
c3U:function c3U(){},
c42:function c42(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t){var _=this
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
c41:function c41(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u){var _=this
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
c3Y:function c3Y(d,e){this.a=d
this.b=e},
c3Z:function c3Z(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
c3W:function c3W(){},
c3X:function c3X(d){this.a=d},
c4_:function c4_(d,e,f){this.a=d
this.b=e
this.c=f},
c40:function c40(d){this.a=d},
c3V:function c3V(){},
c4j:function c4j(d){this.a=d},
c4i:function c4i(d){this.a=d},
c4k:function c4k(d,e,f){this.a=d
this.b=e
this.c=f},
c4a:function c4a(){},
c4b:function c4b(d){this.a=d},
c4h:function c4h(d){this.a=d},
c4c:function c4c(d){this.a=d},
c4d:function c4d(d,e){this.a=d
this.b=e},
c4e:function c4e(d){this.a=d},
c49:function c49(d){this.a=d},
c4f:function c4f(d){this.a=d},
c48:function c48(d,e){this.a=d
this.b=e},
c4g:function c4g(d,e,f,g,h,i){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i},
c47:function c47(){},
c46:function c46(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
c44:function c44(d){this.a=d},
c43:function c43(d){this.a=d},
c45:function c45(d,e,f){this.a=d
this.b=e
this.c=f},
c3T:function c3T(d,e){this.a=d
this.b=e},
c3S:function c3S(d,e){this.a=d
this.b=e},
c3R:function c3R(d,e){this.a=d
this.b=e},
c3Q:function c3Q(d,e){this.a=d
this.b=e}},D,E,F
J=c[1]
B=c[0]
A=c[2]
C=a.updateHolder(c[24],C)
D=c[38]
E=c[40]
F=c[39]
C.FZ.prototype={
aa(){return new C.aMM(new B.az(A.aw,$.aA()))}}
C.aMM.prototype={
boc(d,e){var x,w,v=this
if(v.as===d&&v.at===e&&v.ax!=null){x=v.ax
x.toString
return x}v.as=d
v.at=e
x=$.f
w=(x==null?$.f=$.H():x).C("[DEFAULT]")
B.C(w,$.a3(),!0)
return v.ax=B.a1(new B.G(w)).n("libraries").u(d).n("audit_log").mL("timestamp",!0).c0(e).dT()},
v(){var x=this.Q
x.V$=$.aA()
x.a_$=0
this.aA()},
afB(d){d=d.toLowerCase()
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
afC(d,e){d=d.toLowerCase()
if(d==="created"||d==="add"||d==="approved")return e?A.hV:A.cu
if(d==="deleted"||d==="remove"||d==="rejected"||d==="voided")return e?A.jx:A.hm
if(d==="updated"||d==="edit")return e?A.nX:A.fi
if(d==="restored")return e?A.VR:A.VZ
if(d==="login"||d==="logout")return e?A.u2:A.kx
if(d==="exported"||d==="imported")return e?A.BC:A.WZ
return e?A.ca:A.lv},
aDT(d,e){var x=this.afC(d,e)
return x.k(e?0.2:0.12)},
a2q(d){if(d instanceof B.dz)return B.eQ(d.gbh())
if(typeof d=="string")return B.dA(d)
if(y.k.b(d))return d
return null},
aDD(d){var x,w,v,u,t,s=d.h(0,"actorName")
if(s==null)s=d.h(0,"userName")
x=A.c.l(J.B(s==null?"":s))
s=d.h(0,"actorRole")
w=A.c.l(J.B(s==null?"":s))
s=d.h(0,"userEmail")
v=A.c.l(J.B(s==null?"":s))
s=d.h(0,"platform")
u=A.c.l(J.B(s==null?"":s))
if(x.length!==0)t=w.length!==0?x+" ("+w+")":x
else t=v.length!==0?v:"Admin"
return u.length!==0?t+" \u2022 "+u:t},
a0p(a4){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d=null,a0="amount",a1="studentName",a2=a4.h(0,"summary"),a3=a2==null?d:A.c.l(J.B(a2))
if(a3!=null&&a3.length!==0)return a3
a2=a4.h(0,"action")
x=J.B(a2==null?"":a2).toLowerCase()
a2=a4.h(0,"entityType")
w=J.B(a2==null?"":a2).toLowerCase()
a2=a4.h(0,"entityName")
v=a2==null?d:A.c.l(J.B(a2))
a2=y.P
u=a2.b(a4.h(0,"details"))?a2.a(a4.h(0,"details")):B.J(y.N,y.z)
if(w==="receipt"){a2=u.h(0,"receiptNumber")
if(a2==null)a2=v
t=J.B(a2==null?"":a2)
s=u.h(0,a0)!=null?"\u20b9"+B.t(u.h(0,a0)):""
if(x==="voided"){a2=t.length!==0?t:""
r=s.length!==0?"("+s+")":""
return A.c.l("Voided Receipt #"+a2+" "+r)}if(x==="deleted"){a2=t.length!==0?t:""
r=s.length!==0?"("+s+")":""
return A.c.l("Deleted Fee Receipt #"+a2+" "+r)}if(x==="created"){a2=t.length!==0?t:""
r=s.length!==0?"("+s+")":""
return A.c.l("Generated Fee Receipt #"+a2+" "+r)}return A.c.l("Receipt #"+(t.length!==0?t:"")+" ("+x+")")}if(w==="payment"){a2=v==null?u.h(0,a1):v
q=J.B(a2==null?"":a2)
a2=u.h(0,a0)
if(a2==null)a2=u.h(0,"voidedAmount")
s=a2==null?u.h(0,"deletedAmount"):a2
if(s==null)s=""
p=J.B(s).length!==0?"\u20b9"+B.t(s):""
a2=u.h(0,"event")
o=a2==null?d:J.B(a2)
if(o==null)o=x
n=q.length!==0?" for "+q:""
if(x==="voided"||o==="payment_voided")return A.c.l("Voided Payment "+p+n)
if(x==="deleted")return A.c.l("Deleted Payment Record "+p+n)
if(x==="created")return A.c.l("Recorded Payment "+p+n)
return A.c.l("Payment Updated "+p+n)}if(w==="expense"){a2=v==null?u.h(0,"title"):v
m=J.B(a2==null?"Expense":a2)
s=u.h(0,a0)!=null?" (\u20b9"+B.t(u.h(0,a0))+")":""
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
k=A.c.l(A.c.hT(A.c.l(J.B(a2==null?"":a2)),B.ah("^(Seat\\s*#*|#)+",!1,!1,!1),""))
if(x==="updated")return"Updated Seat / Layout "+(k.length!==0?"#"+k:"")
if(x==="created")return"Created Seat / Section "+(k.length!==0?k:"")
return A.c.l(x+" Seat "+k)}if(x==="login"){a2=u.h(0,"email")
j=a2==null?a4.h(0,"userEmail"):a2
return"Admin Login: "+B.t(j==null?"Admin":j)}if(w==="request"){a2=v==null?u.h(0,a1):v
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
f=x.length!==0?x[0].toUpperCase()+A.c.bs(x,1):"Action"
e=w.length!==0?w[0].toUpperCase()+A.c.bs(w,1):""
a2=v==null?"":v
return A.c.l(f+" "+e+" "+a2)},
bFr(d){var x,w,v,u,t,s=null,r="entityId",q=d.h(0,"action")
q=J.B(q==null?"":q)
x=d.h(0,"entityType")
w=J.B(x==null?"":x).toLowerCase()
if(q.toLowerCase()==="deleted")q=w==="student"||w==="recyclebin"
else q=!1
if(q)return s
q=y.P
v=q.b(d.h(0,"details"))?q.a(d.h(0,"details")):A.eS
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
a0c(d){return this.bmP(d)},
bmP(a2){var x=0,w=B.n(y.H),v,u=this,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1
var $async$a0c=B.j(function(a3,a4){if(a3===1)return B.k(a4,w)
for(;;)switch(x){case 0:a1=u.c
a1.toString
a1=B.ar(a1,A.Q,y.J)
t=a2.length
if(t===0){t=u.c.J(y.q).f
a1=a1==null?null:a1.gUd()
t.a0(B.aM(null,null,null,null,null,A.y,null,B.c(a1==null?"No audit records found":a1,null,null,null,null,null,null,null,null,null),null,A.H,null,null,null,null,null,null,null,null,null,null))
x=1
break}s=new C.c3U()
for(a1=y.s,r=0,q="Timestamp,Action,Category,Summary,Actor,Role,Email,Platform,RecordId,Reason\n";r<a2.length;a2.length===t||(0,B.a_)(a2),++r){p=a2[r]
o=u.a2q(p.h(0,"timestamp"))
n=o!=null?B.aC("yyyy-MM-dd HH:mm:ss",null).a2(o):""
m=p.h(0,"action")
l=u.afB(J.B(m==null?"":m))
m=p.h(0,"entityType")
m=J.B(m==null?"":m)
k=u.a0p(p)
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
q+=A.h.b1(B.a([s.$1(n),s.$1(l),s.$1(m.toUpperCase()),s.$1(k),s.$1(i),s.$1(h),s.$1(g),s.$1(f),s.$1(e),s.$1(d)],a1),",")+"\n"}a0="audit_log_"+B.aC("yyyyMMdd_HHmm",null).a2(new B.af(Date.now(),0,!1))+".csv"
x=3
return B.d(B.mg(A.cx.bx(q.charCodeAt(0)==0?q:q),a0,"text/csv",!1),$async$a0c)
case 3:a1=u.c
if(a1!=null)a1.J(y.q).f.a0(B.aM(null,null,null,null,null,A.y,null,B.c("Exported "+a2.length+" audit records ("+a0+")",null,null,null,null,null,null,null,null,null),null,A.H,null,null,null,null,null,null,null,null,null,null))
case 1:return B.l(v,w)}})
return B.m($async$a0c,w)},
bJe(a3,a4){var x,w,v,u,t,s,r,q,p,o,n,m,l=this,k=null,j="details",i=B.ar(a3,A.Q,y.J),h=B.D(a3).ax.a===A.ar,g=a4.h(0,"action"),f=J.B(g==null?"":g),e=l.afC(f,h),d=l.aDT(f,h),a0=l.a0p(a4),a1=l.a2q(a4.h(0,"timestamp")),a2=a1!=null?B.aC("dd MMMM yyyy, hh:mm:ss a",k).a2(a1):"Unknown date"
g=a4.h(0,"actorName")
x=A.c.l(J.B(g==null?"":g))
g=a4.h(0,"actorRole")
w=A.c.l(J.B(g==null?"":g))
g=a4.h(0,"userEmail")
if(g==null)g=a4.h(0,"userName")
v=A.c.l(J.B(g==null?"Admin":g))
if(x.length!==0){g=w.length!==0?" ("+w+")":""
u=v.length!==0?"\n"+v:""
t=x+g+u}else t=v
g=a4.h(0,"platform")
s=A.c.l(J.B(g==null?"":g))
g=a4.h(0,"entityType")
r=J.B(g==null?"":g)
g=a4.h(0,"entityId")
q=J.B(g==null?"":g)
g=a4.h(0,"reason")
if(g==null){g=a4.h(0,j)
g=g==null?k:J.o(g,"reason")}p=A.c.l(J.B(g==null?"":g))
g=y.f
o=g.b(a4.h(0,"changes"))?B.cN(g.a(a4.h(0,"changes")),y.N,y.z):k
g=y.P
n=g.b(a4.h(0,j))?g.a(a4.h(0,j)):k
m=l.bFr(a4)
g=h?D.aHs:A.B
B.dJ(g,new C.c42(l,d,e,f,a2,s,h,a0,p,i,t,r,q,o,n,m,a3),a3,!0,A.ea,k,!0,!1,y.z)},
aDH(d){var x,w
if(d==null)return"\u2014"
x=A.c.l(J.B(d))
if(x.length===0)return"\u2014"
w=B.dA(x)
if(w!=null&&A.c.m(x,"T"))return B.aC("dd MMM yyyy",null).a2(w)
return x},
aDG(d){var x,w
if(D.akH.aq(d)){x=D.akH.h(0,d)
x.toString
return x}x=B.ns(d,B.ah("([A-Z])",!0,!1,!1),new C.c3V(),null)
w=A.c.l(B.aB(x,"_"," "))
if(w.length===0)return d
return w[0].toUpperCase()+A.c.bs(w,1)},
ade(d,e,f){var x=null,w=y.p,v=B.a([],w)
A.h.B(v,B.a([new B.P(A.xK,B.V(f,A.aE,x,x,x,16),x),A.D],w))
v.push(B.F(B.y(B.a([B.c(d,x,x,x,x,x,B.z(x,x,A.aE,x,x,x,x,x,x,x,x,11.5,x,x,x,x,x,!0,x,x,x,x,x,x,x,x),x,x,x),A.aH,B.c(e,x,x,x,x,x,A.fZ,x,x,x)],w),A.x,x,A.f,A.i,0,A.n),1,x))
return new B.P(A.C3,B.q(v,A.x,A.f,A.i,0,x,x),x)},
bxE(d){var x,w
if(this.x==="all")return!0
if(d==null)return!1
x=new B.af(Date.now(),0,!1)
w=this.x
if(w==="today")return d.gaY()===B.b1(x)&&d.gaQ()===B.bm(x)&&d.gb9()===B.c6(x)
if(w==="7d")return d.f0(x.cW(-6048e8))
if(w==="month")return d.gaY()===B.b1(x)&&d.gaQ()===B.bm(x)
return!0},
bcB(d){var x,w,v=d.h(0,"action"),u=J.B(v==null?"":v).toLowerCase()
v=d.h(0,"entityType")
x=J.B(v==null?"":v).toLowerCase()
switch(this.w){case"student":return x==="student"||A.c.m(u,"student")
case"receipt":return x==="receipt"||x==="payment"||x==="expense"||A.c.m(u,"receipt")
case"seat":v=!0
if(x!=="seat")if(x!=="section")if(!A.c.m(u,"seat")){w=d.h(0,"details")
if((w==null?null:J.o(w,"seatId"))==null){v=d.h(0,"details")
v=(v==null?null:J.o(v,"sectionId"))!=null}}return v
case"request":return x==="request"
case"staff":return x==="staff"||u==="login"||u==="logout"
case"system":return u==="exported"||u==="imported"||x==="settings"||x==="recyclebin"||x==="plan"||x==="announcement"
default:return!0}},
bxF(d){var x,w,v,u,t,s,r,q,p,o,n=this
if(n.y.length===0)return!0
x=n.a0p(d)
w=n.aDD(d)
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
return A.c.m(x.toLowerCase(),o)||A.c.m(w.toLowerCase(),o)||A.c.m(v.toLowerCase(),o)||A.c.m(u.toLowerCase(),o)||A.c.m(t.toLowerCase(),o)||A.c.m(s.toLowerCase(),o)||A.c.m(r.toLowerCase(),o)||A.c.m(q.toLowerCase(),o)||A.c.m(p.toLowerCase(),o)},
R(d){var x,w=this,v=null,u=y.J,t=B.ar(d,A.Q,u),s=w.gL().W($.aD(),y.T)
if(s==null)s=""
x=B.D(d)
if(s.length===0){t=B.aJ(v,v,v,A.c0,v,v,new C.c4i(d),v,v,v,"Back",v)
u=B.ar(d,A.Q,u)
u=u==null?v:u.gM0()
return B.e3(!1,B.ct(B.de(v,v,v,!0,!0,v,v,1,v,v,v,!1,v,!1,v,v,t,v,!0,v,v,v,v,v,B.c(u==null?"Audit Trail & Activity Log":u,v,v,v,v,v,v,v,v,v),v,v,v,1,v,!0),v,F.VH,v,!1,v,v),new C.c4j(d),y.K)}return B.h6(new C.c4k(w,t,x.ax.a===A.ar),v,w.boc(s,w.z),y.C)},
EK(d,e){var x=null,w=this.w
return B.ee(x,x,x,B.c(d,x,x,x,x,x,x,x,x,x),x,x,new C.c3T(this,e),x,w===e,x,x,A.ab)},
a_a(d,e){var x=null,w=this.x
return B.j5(x,x,x,B.c(d,x,x,x,x,x,A.cB,x,x,x),x,new C.c3R(this,e),w===e,x,x,!1,x,A.ab)}}
var z=a.updateTypes([])
C.c3U.prototype={
$1(d){return'"'+B.aB(d,'"','""')+'"'},
$S:16}
C.c42.prototype={
$1(d){var x=this
return B.aF(new B.ch(A.mL,B.oX(new C.c41(x.a,x.b,x.c,x.d,x.e,x.f,x.r,x.w,x.x,x.y,x.z,x.Q,x.as,x.at,x.ax,x.ay,d,x.ch),!1,0.65,0.92,0.4),null),null,null)},
$S:606}
C.c41.prototype={
$2(d,e){var x,w,v,u,t,s,r=this,q=null,p=B.aF(B.r(q,q,A.m,q,q,new B.u(A.ca,q,q,B.i(2),q,q,A.p),q,4,q,A.eh,q,q,q,40),q,q),o=B.i(6),n=r.c,m=B.Z(n,1.2),l=r.a,k=y.p
o=B.a([B.r(q,B.c(l.afB(r.d),q,q,q,q,q,B.z(q,q,n,q,q,q,q,q,q,q,q,11,q,q,A.w,q,q,!0,q,0.8,q,q,q,q,q,q),q,q,q),A.m,q,q,new B.u(r.b,q,m,o,q,q,A.p),q,q,q,q,A.dk,q,q,q),A.aj,B.F(B.c(r.e,q,q,q,q,q,B.z(q,q,A.aE,q,q,q,q,q,q,q,q,12,q,q,q,q,q,!0,q,q,q,q,q,q,q,q),q,q,q),1,q)],k)
m=r.f
if(m.length!==0){x=r.r?A.hT:A.eO
w=B.i(6)
o.push(B.r(q,B.c(m,q,q,q,q,q,D.cYt,q,q,q),A.m,q,q,new B.u(x,q,q,w,q,q,A.p),q,q,q,q,A.cv,q,q,q))}p=B.a([p,B.q(o,A.k,A.f,A.i,0,q,q),A.E,B.c(r.w,q,q,q,q,q,D.cXf,q,q,q)],k)
o=r.x
if(o.length!==0){m=n.k(0.08)
x=B.i(8)
w=B.Z(n.k(0.3),1)
n=B.V(A.uV,n,q,q,q,16)
v=r.y
v=v==null?q:v.galx()
A.h.B(p,B.a([A.aa,B.r(q,B.q(B.a([n,A.D,B.F(B.c((v==null?"Reason / Note":v)+": "+o,q,q,q,q,q,A.Sp,q,q,q),1,q)],k),A.x,A.f,A.i,0,q,q),A.m,q,q,new B.u(m,q,w,x,q,q,A.p),q,q,q,q,A.c5,q,q,q)],k))}p.push(A.ae)
p.push(A.h6)
p.push(A.au)
o=r.y
n=o==null
m=n?q:o.galw()
if(m==null)m="Performed By"
p.push(l.ade(m,r.z,E.Mt))
m=r.Q
if(m.length!==0){x=n?q:o.galc()
if(x==null)x="Entity Category"
p.push(l.ade(x,m.toUpperCase(),A.a_4))}m=r.as
if(m.length!==0){x=n?q:o.galy()
p.push(l.ade(x==null?"Entity Record ID":x,m,A.rP))}m=r.at
if(m!=null&&m.a!==0){x=n?q:o.gald()
x=B.c(x==null?"Changes (Before \u2192 After)":x,q,q,q,q,q,A.bE,q,q,q)
w=r.r
v=w?D.X_:D.aHH
u=B.i(10)
t=B.Z(w?A.fh:A.bQ,1)
s=B.K(m).i("df<1,2>")
s=B.h1(new B.df(m,s),new C.c3Y(l,w),s.i("O.E"),y.D)
m=B.W(s,B.K(s).i("O.E"))
A.h.B(p,B.a([A.E,x,A.M,B.r(q,B.y(m,A.x,q,A.f,A.i,0,A.n),A.m,q,q,new B.u(v,q,t,u,q,q,A.p),q,q,q,q,A.aL,q,q,1/0)],k))}p.push(new B.cv(new C.c3Z(l,r.ax,o,r.r),q))
p.push(A.bq)
m=r.ay
if(m!=null){l=n?q:o.galv()
A.h.B(p,B.a([B.bi(D.b8_,B.c(l==null?"Open Student Profile":l,q,q,q,q,q,q,q,q,q),new C.c4_(r.ch,r.CW,m),q),A.M],k))}o=n?q:o.gmj()
p.push(B.iy(D.b4G,B.c(o==null?"Close":o,q,q,q,q,q,q,q,q,q),new C.c40(r.ch),q))
return B.fj(p,e,q,D.aOh,q,q,!1)},
$S:1999}
C.c3Y.prototype={
$1(d){var x,w,v,u,t,s,r=null,q=d.b,p=y.f.b(q)?B.cN(q,y.N,y.z):A.eS
q=this.a
x=q.aDH(p.h(0,"from"))
w=q.aDH(p.h(0,"to"))
q=B.c(q.aDG(d.a),r,r,r,r,r,B.z(r,r,A.aE,r,r,r,r,r,r,r,r,11.5,r,r,A.w,r,r,!0,r,r,r,r,r,r,r,r),r,r,r)
v=A.a0.k(0.12)
u=B.i(6)
u=B.r(r,B.c(x,r,r,r,r,r,D.cZ0,r,r,r),A.m,r,r,new B.u(v,r,r,u,r,r,A.p),r,r,r,r,A.cv,r,r,r)
v=A.Y.k(0.14)
t=B.i(6)
s=y.p
return new B.P(A.ih,B.y(B.a([q,A.aG,B.q(B.a([new B.d3(1,A.bf,u,r),D.cDe,new B.d3(1,A.bf,B.r(r,B.c(w,r,r,r,r,r,B.z(r,r,this.b?A.vD:A.cu,r,r,r,r,r,r,r,r,11.5,r,r,A.V,r,r,!0,r,r,r,r,r,r,r,r),r,r,r),A.m,r,r,new B.u(v,r,r,t,r,r,A.p),r,r,r,r,A.cv,r,r,r),r)],s),A.k,A.f,A.i,0,r,r)],s),A.x,r,A.f,A.i,0,A.n),r)},
$S:638}
C.c3Z.prototype={
$1(d){var x,w,v,u,t,s,r=this,q=null,p=r.b
p=p==null?q:p.geQ()
if(p==null)p=D.aBH
x=p.ev(p,new C.c3W()).dZ(0)
if(x.length===0)return A.aA
p=r.c
p=p==null?q:p.gali()
p=B.c(p==null?"Operation Summary & Details":p,q,q,q,q,q,A.bE,q,q,q)
w=r.d
v=w?D.X_:A.hz
u=B.i(10)
t=B.Z(w?A.fh:A.bQ,1)
s=B.ad(x).i("T<1,P>")
w=B.W(new B.T(x,new C.c3X(r.a),s),s.i("aG.E"))
return B.y(B.a([A.E,p,A.M,B.r(q,B.y(w,A.x,q,A.f,A.i,0,A.n),A.m,q,q,new B.u(v,q,t,u,q,q,A.p),q,q,q,q,A.aL,q,q,1/0)],y.p),A.x,q,A.f,A.i,0,A.n)},
$S:144}
C.c3W.prototype={
$1(d){var x
if(d.a!=="libraryId"){x=d.b
x=x!=null&&A.c.l(B.t(x)).length!==0}else x=!1
return x},
$S:364}
C.c3X.prototype={
$1(d){var x,w=null,v=this.a.aDG(d.a),u=d.b
if(B.lo(u))x=u?"Yes":"No"
else x=B.t(u)
return new B.P(A.ih,B.q(B.a([B.bh(B.c(v,w,w,w,w,w,B.z(w,w,A.aE,w,w,w,w,w,w,w,w,12,w,w,A.V,w,w,!0,w,w,w,w,w,w,w,w),w,w,w),w,124),A.D,B.F(B.c(x,w,w,w,w,w,A.atU,w,w,w),1,w)],y.p),A.x,A.f,A.i,0,w,w),w)},
$S:638}
C.c4_.prototype={
$0(){B.a5(this.a,!1).M(null)
B.a9(this.b).b3("/admin/students/"+this.c,null,y.X)},
$S:0}
C.c40.prototype={
$0(){B.a5(this.a,!1).M(null)
return null},
$S:0}
C.c3V.prototype={
$1(d){return" "+B.t(d.fC(1))},
$S:38}
C.c4j.prototype={
$2(d,e){var x,w
if(d)return
x=this.a
w=B.a9(x).c
w===$&&B.b()
if(w.bX())B.a9(x).M(null)
else B.a9(x).aI("/admin/home",null)},
$S:12}
C.c4i.prototype={
$0(){var x=this.a,w=B.a9(x).c
w===$&&B.b()
return w.bX()?B.a9(x).M(null):B.a9(x).aI("/admin/home",null)},
$S:0}
C.c4k.prototype={
$2(d,e){var x,w,v,u,t,s,r,q,p,o,n,m,l,k=null,j=e.b,i=j==null?k:j.ga3()
if(i==null)i=B.a([],y.G)
j=B.ad(i).i("T<1,a8<e,@>>")
x=B.W(new B.T(i,new C.c4a(),j),j.i("aG.E"))
j=this.a
w=B.ad(x).i("al<1>")
v=B.W(new B.al(x,new C.c4b(j),w),w.i("O.E"))
w=B.aJ(k,k,k,A.c0,k,k,new C.c4c(d),k,k,k,"Back",k)
u=B.ar(d,A.Q,y.J)
u=u==null?k:u.gM0()
u=B.c(u==null?"Audit Trail & Activity Log":u,k,k,k,k,k,k,k,k,k)
t=this.b
s=t==null
r=s?k:t.galj()
if(r==null)r="Export CSV"
q=y.p
r=B.a([B.aJ(k,k,k,A.yB,k,k,new C.c4d(j,v),k,k,k,r,k)],q)
p=s?k:t.galz()
if(p==null)p="Search student, phone, receipt, desk, or staff..."
o=j.y.length!==0?B.aJ(k,k,k,A.yK,k,k,new C.c4e(j),k,k,k,k,k):k
u=B.de(r,k,k,!0,!0,k,new B.Yc(new B.P(A.Yh,B.bn(k,A.ad,!1,k,!0,A.y,k,B.bq(),j.Q,k,k,k,k,k,2,B.c4(k,new B.eT(4,B.i(10),A.G),k,A.fz,k,k,k,k,!0,k,k,k,k,k,k,k,!0,k,k,k,k,k,k,k,k,k,k,k,k,k,k,p,k,k,k,k,k,!0,k,k,k,!0,!0,!1,k,A.NS,k,k,k,k,k,k,o,k,k,k,k,k),A.F,!0,k,!0,k,!1,k,A.al,k,k,k,k,k,k,k,k,1,k,k,!1,"\u2022",k,new C.c4f(j),k,k,k,!1,k,k,!1,k,!0,k,A.a5,k,k,k,k,k,k,k,k,k,k,k,k,!0,A.O,k,A.P,k,k,k,k),k),D.cRe,k),1,k,k,k,!1,k,!1,k,k,w,k,!0,k,k,k,k,k,u,k,k,k,1,k,!0)
w=s?k:t.galk()
w=j.EK(w==null?"All Events":w,"all")
r=s?k:t.galq()
r=j.EK(r==null?"Students":r,"student")
p=s?k:t.galm()
p=j.EK(p==null?"Receipts & Fees":p,"receipt")
o=s?k:t.galo()
o=j.EK(o==null?"Seats & Layout":o,"seat")
n=s?k:t.galn()
n=j.EK(n==null?"Requests":n,"request")
m=s?k:t.galp()
m=j.EK(m==null?"Staff & Security":m,"staff")
l=s?k:t.galr()
w=B.bP(B.q(B.a([w,A.D,r,A.D,p,A.D,o,A.D,n,A.D,m,A.D,j.EK(l==null?"System & Backup":l,"system")],q),A.k,A.f,A.i,0,k,k),k,A.F,k,A.xR,k,k,A.am)
r=s?k:t.galf()
r=j.a_a(r==null?"All Dates":r,"all")
p=s?k:t.galh()
p=j.a_a(p==null?"Today":p,"today")
o=s?k:t.gale()
o=j.a_a(o==null?"Last 7 Days":o,"7d")
s=s?k:t.galg()
return B.e3(!1,B.ct(u,k,B.y(B.a([w,B.bP(B.q(B.a([r,A.ao,p,A.ao,o,A.ao,j.a_a(s==null?"This Month":s,"month")],q),A.k,A.f,A.i,0,k,k),k,A.F,k,A.Yn,k,k,A.am),A.cb,B.F(new B.cv(new C.c4g(j,e,i,t,v,this.c),k),1,k)],q),A.k,k,A.f,A.i,0,A.n),k,!1,k,k),new C.c4h(d),y.K)},
$S:2001}
C.c4a.prototype={
$1(d){return d.F()},
$S:113}
C.c4b.prototype={
$1(d){var x=this.a
return x.bxE(x.a2q(d.h(0,"timestamp")))&&x.bcB(d)&&x.bxF(d)},
$S:19}
C.c4h.prototype={
$2(d,e){var x,w
if(d)return
x=this.a
w=B.a9(x).c
w===$&&B.b()
if(w.bX())B.a9(x).M(null)
else B.a9(x).aI("/admin/home",null)},
$S:12}
C.c4c.prototype={
$0(){var x=this.a,w=B.a9(x).c
w===$&&B.b()
return w.bX()?B.a9(x).M(null):B.a9(x).aI("/admin/home",null)},
$S:0}
C.c4d.prototype={
$0(){return this.a.a0c(this.b)},
$S:0}
C.c4e.prototype={
$0(){var x=this.a
x.q(new C.c49(x))},
$S:0}
C.c49.prototype={
$0(){var x=this.a
x.y=""
x.Q.hU(A.fc)},
$S:0}
C.c4f.prototype={
$1(d){var x=this.a
return x.q(new C.c48(x,d))},
$S:8}
C.c48.prototype={
$0(){return this.a.y=A.c.l(this.b).toLowerCase()},
$S:0}
C.c4g.prototype={
$1(d){var x,w,v,u,t=this,s=null
if(t.b.a===A.fj&&t.c.length===0)return A.bm
x=t.c.length
if(x===0){x=t.d
w=x==null
v=w?s:x.gUd()
if(v==null)v="No audit records found"
x=w?s:x.galu()
return new B.zS(D.aTI,v,x==null?"All administrative actions, fee receipts, expenses, and seat changes appear here in real-time.":x,s,s,s)}w=t.e
v=w.length
if(v===0){x=t.d
x=x==null?s:x.gUd()
return B.aF(new B.P(A.fl,B.c(x==null?"No matching audit records for this filter.":x,s,s,s,s,s,A.jN,s,s,s),s),s,s)}u=t.a
x=x>=u.z?1:0
return B.lG(s,new C.c46(u,w,t.d,t.f),v+x,A.ii,s,new C.c47(),!1)},
$S:24}
C.c47.prototype={
$2(d,e){return A.cb},
$S:95}
C.c46.prototype={
$2(d,e){var x,w,v,u,t,s,r,q,p,o,n,m,l=this,k=null,j=l.b
if(e===j.length){j=l.c
j=j==null?k:j.gals()
return new B.P(A.az,B.aF(B.bV(D.b8H,B.c(j==null?"Load older logs":j,k,k,k,k,k,k,k,k,k),new C.c44(l.a),k),k,k),k)}x=j[e]
j=x.h(0,"action")
w=J.B(j==null?"":j)
j=l.a
v=j.a0p(x)
u=j.aDD(x)
t=j.a2q(x.h(0,"timestamp"))
s=t!=null?B.aC("dd MMM yyyy, hh:mm a",k).a2(t):""
r=l.d
q=j.afC(w,r)
p=j.aDT(w,r)
r=B.i(6)
o=B.Z(q,1.2)
r=B.r(k,B.c(j.afB(w),k,k,k,k,k,B.z(k,k,q,k,k,k,k,k,k,k,k,10,k,k,A.w,k,k,!0,k,0.6,k,k,k,k,k,k),k,k,k),A.m,k,k,new B.u(p,k,o,r,k,k,A.p),k,k,k,k,A.da,k,k,k)
o=B.c(v,k,k,k,k,k,A.hM,k,k,k)
n=y.p
m=B.a([B.V(E.Mt,A.aE,k,k,k,13),A.ay,B.F(B.c(u,k,1,A.R,k,k,B.z(k,k,A.aE,k,k,k,k,k,k,k,k,11.5,k,k,k,k,k,!0,k,k,k,k,k,k,k,k),k,k,k),1,k)],n)
if(s.length!==0)A.h.B(m,B.a([A.D,B.c(s,k,k,k,k,k,B.z(k,k,A.eg,k,k,k,k,k,k,k,k,11,k,k,k,k,k,!0,k,k,k,k,k,k,k,k),k,k,k)],n))
return B.bc(!1,k,!0,new B.P(A.iZ,B.q(B.a([r,A.a7,B.F(B.y(B.a([o,A.aG,B.q(m,A.k,A.f,A.i,0,k,k)],n),A.x,k,A.f,A.i,0,A.n),1,k),A.ao,A.NC],n),A.x,A.f,A.i,0,k,k),k),k,!0,k,k,k,k,k,k,k,k,k,k,k,new C.c45(j,d,x),k,k,k,k,k,k,k)},
$S:70}
C.c44.prototype={
$0(){var x=this.a
return x.q(new C.c43(x))},
$S:0}
C.c43.prototype={
$0(){return this.a.z+=100},
$S:0}
C.c45.prototype={
$0(){return this.a.bJe(this.b,this.c)},
$S:0}
C.c3T.prototype={
$1(d){var x=this.a
return x.q(new C.c3S(x,this.b))},
$S:2}
C.c3S.prototype={
$0(){return this.a.w=this.b},
$S:0}
C.c3R.prototype={
$1(d){var x=this.a
return x.q(new C.c3Q(x,this.b))},
$S:2}
C.c3Q.prototype={
$0(){return this.a.x=this.b},
$S:0};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(C.FZ,B.jW)
x(C.aMM,B.jL)
w(B.iu,[C.c3U,C.c42,C.c3Y,C.c3Z,C.c3W,C.c3X,C.c3V,C.c4a,C.c4b,C.c4f,C.c4g,C.c3T,C.c3R])
w(B.ju,[C.c41,C.c4j,C.c4k,C.c4h,C.c47,C.c46])
w(B.jt,[C.c4_,C.c40,C.c4i,C.c4c,C.c4d,C.c4e,C.c49,C.c48,C.c44,C.c43,C.c45,C.c3S,C.c3Q])})()
B.k9(b.typeUniverse,JSON.parse('{"FZ":{"aj":[],"v":[]},"aMM":{"an":["FZ"]}}'))
var y=(function rtii(){var x=B.av
return{J:x("i7"),k:x("af"),G:x("a4<eM<a8<e,@>>>"),s:x("a4<e>"),p:x("a4<v>"),P:x("a8<e,@>"),f:x("a8<@,@>"),K:x("a0"),D:x("P"),C:x("cR<a8<e,@>>"),N:x("e"),q:x("kG"),z:x("@"),X:x("a0?"),T:x("e?"),H:x("~")}})();(function constants(){D.aBH=new B.oY(B.av("oY<bs<e,@>>"))
D.aHs=new B.X(1,0.11764705882352941,0.11764705882352941,0.11764705882352941,A.A)
D.aHH=new B.X(1,0.9686274509803922,0.9686274509803922,0.9686274509803922,A.A)
D.X_=new B.X(1,0.1568627450980392,0.1568627450980392,0.1568627450980392,A.A)
D.aOh=new B.ai(20,16,20,32)
D.aTI=new B.a7(61509,"MaterialIcons",null,!1)
D.b4G=new B.A(A.om,18,null,null,null,null)
D.b8_=new B.A(A.uW,18,null,null,null,null)
D.b8H=new B.A(A.hp,18,null,null,null,null)
D.cBU={studentName:0,studentId:1,createdStudentId:2,phone:3,email:4,membershipNumber:5,releasedSeat:6,seatId:7,movedToRecycleBin:8,permanentDelete:9,amount:10,voidedAmount:11,oldAmount:12,newAmount:13,receiptNumber:14,paymentMethod:15,method:16,requestType:17,rejectionReason:18,planName:19,planStartDate:20,planEndDate:21,membershipStatus:22,pendingDueBalance:23,walletBalance:24,title:25,category:26,itemType:27,displayName:28}
D.akH=new B.aN(D.cBU,["Student Name","Student ID","Student ID","Phone","Email","Membership #","Released Seat","Desk / Seat","Moved to Recycle Bin","Permanent Delete","Amount (\u20b9)","Voided Amount (\u20b9)","Previous Amount (\u20b9)","New Amount (\u20b9)","Receipt #","Payment Method","Payment Method","Request Type","Rejection Reason","Plan Name","Plan Start","Plan End","Status","Pending Dues (\u20b9)","Wallet Credit (\u20b9)","Title","Category","Item Type","Item Name"],B.av("aN<e,e>"))
D.b88=new B.A(A.kJ,14,A.aQ,null,null,null)
D.cDe=new B.P(A.Cb,D.b88,null)
D.cRe=new B.as(1/0,60)
D.cXf=new B.S(!0,null,null,null,null,null,17.5,A.w,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.cYt=new B.S(!0,null,null,null,null,null,10.5,A.V,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.cZ0=new B.S(!0,A.hJ,null,null,null,null,11.5,null,null,null,null,null,null,null,null,null,null,A.hh,null,null,null,null,null,null,null,null)})()};
(a=>{a["bHBXdfp85pBs28ozIR2TQS1DVpw="]=a.current})($__dart_deferred_initializers__);