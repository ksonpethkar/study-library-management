((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,B,A,C={
ebD(){return new C.FN(null)},
FN:function FN(d){this.a=d},
aMf:function aMf(d){var _=this
_.x=_.w="all"
_.y=""
_.z=100
_.Q=d
_.d=$
_.c=_.a=null},
c2U:function c2U(){},
c32:function c32(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t){var _=this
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
c31:function c31(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u){var _=this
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
c2Y:function c2Y(d,e){this.a=d
this.b=e},
c2Z:function c2Z(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
c2W:function c2W(){},
c2X:function c2X(d){this.a=d},
c3_:function c3_(d,e,f){this.a=d
this.b=e
this.c=f},
c30:function c30(d){this.a=d},
c2V:function c2V(){},
c3j:function c3j(d){this.a=d},
c3i:function c3i(d){this.a=d},
c3k:function c3k(d,e,f){this.a=d
this.b=e
this.c=f},
c3a:function c3a(){},
c3b:function c3b(d){this.a=d},
c3h:function c3h(d){this.a=d},
c3c:function c3c(d){this.a=d},
c3d:function c3d(d,e){this.a=d
this.b=e},
c3e:function c3e(d){this.a=d},
c39:function c39(d){this.a=d},
c3f:function c3f(d){this.a=d},
c38:function c38(d,e){this.a=d
this.b=e},
c3g:function c3g(d,e,f,g,h,i){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i},
c37:function c37(){},
c36:function c36(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
c34:function c34(d){this.a=d},
c33:function c33(d){this.a=d},
c35:function c35(d,e,f){this.a=d
this.b=e
this.c=f},
c2T:function c2T(d,e){this.a=d
this.b=e},
c2S:function c2S(d,e){this.a=d
this.b=e},
c2R:function c2R(d,e){this.a=d
this.b=e},
c2Q:function c2Q(d,e){this.a=d
this.b=e}},D,E,F
J=c[1]
B=c[0]
A=c[2]
C=a.updateHolder(c[24],C)
D=c[38]
E=c[40]
F=c[39]
C.FN.prototype={
a9(){return new C.aMf(new B.az(A.au,$.aA()))}}
C.aMf.prototype={
u(){var x=this.Q
x.U$=$.aA()
x.a_$=0
this.aA()},
af3(d){d=d.toLowerCase()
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
af4(d,e){d=d.toLowerCase()
if(d==="created"||d==="add"||d==="approved")return e?A.hQ:A.cu
if(d==="deleted"||d==="remove"||d==="rejected"||d==="voided")return e?A.jm:A.hh
if(d==="updated"||d==="edit")return e?A.nP:A.fn
if(d==="restored")return e?A.VC:A.VK
if(d==="login"||d==="logout")return e?A.tV:A.kq
if(d==="exported"||d==="imported")return e?A.Br:A.WJ
return e?A.c7:A.lq},
aDc(d,e){var x=this.af4(d,e)
return x.k(e?0.2:0.12)},
a23(d){if(d instanceof B.dN)return B.f0(d.gbn())
if(typeof d=="string")return B.dK(d)
if(y.k.b(d))return d
return null},
aCX(d){var x,w,v,u,t,s=d.h(0,"actorName")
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
a07(a4){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d=null,a0="amount",a1="studentName",a2=a4.h(0,"summary"),a3=a2==null?d:A.c.l(J.B(a2))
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
k=A.c.l(A.c.hP(A.c.l(J.B(a2==null?"":a2)),B.ah("^(Seat\\s*#*|#)+",!1,!1,!1),""))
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
bEn(d){var x,w,v,u,t,s=null,r="entityId",q=d.h(0,"action")
q=J.B(q==null?"":q)
x=d.h(0,"entityType")
w=J.B(x==null?"":x).toLowerCase()
if(q.toLowerCase()==="deleted")q=w==="student"||w==="recyclebin"
else q=!1
if(q)return s
q=y.P
v=q.b(d.h(0,"details"))?q.a(d.h(0,"details")):A.fz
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
a_V(d){return this.blX(d)},
blX(a2){var x=0,w=B.n(y.H),v,u=this,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1
var $async$a_V=B.j(function(a3,a4){if(a3===1)return B.k(a4,w)
for(;;)switch(x){case 0:a1=u.c
a1.toString
a1=B.au(a1,A.U,y.J)
t=a2.length
if(t===0){t=u.c.J(y.q).f
a1=a1==null?null:a1.gTR()
t.a0(B.aO(null,null,null,null,null,A.y,null,B.c(a1==null?"No audit records found":a1,null,null,null,null,null,null,null,null,null),null,A.H,null,null,null,null,null,null,null,null,null,null))
x=1
break}s=new C.c2U()
for(a1=y.s,r=0,q="Timestamp,Action,Category,Summary,Actor,Role,Email,Platform,RecordId,Reason\n";r<a2.length;a2.length===t||(0,B.Z)(a2),++r){p=a2[r]
o=u.a23(p.h(0,"timestamp"))
n=o!=null?B.aD("yyyy-MM-dd HH:mm:ss",null).a2(o):""
m=p.h(0,"action")
l=u.af3(J.B(m==null?"":m))
m=p.h(0,"entityType")
m=J.B(m==null?"":m)
k=u.a07(p)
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
q+=A.h.aY(B.a([s.$1(n),s.$1(l),s.$1(m.toUpperCase()),s.$1(k),s.$1(i),s.$1(h),s.$1(g),s.$1(f),s.$1(e),s.$1(d)],a1),",")+"\n"}a0="audit_log_"+B.aD("yyyyMMdd_HHmm",null).a2(new B.ag(Date.now(),0,!1))+".csv"
x=3
return B.d(B.mb(A.cv.by(q.charCodeAt(0)==0?q:q),a0,"text/csv",!1),$async$a_V)
case 3:a1=u.c
if(a1!=null)a1.J(y.q).f.a0(B.aO(null,null,null,null,null,A.y,null,B.c("Exported "+a2.length+" audit records ("+a0+")",null,null,null,null,null,null,null,null,null),null,A.H,null,null,null,null,null,null,null,null,null,null))
case 1:return B.l(v,w)}})
return B.m($async$a_V,w)},
bIa(a3,a4){var x,w,v,u,t,s,r,q,p,o,n,m,l=this,k=null,j="details",i=B.au(a3,A.U,y.J),h=B.D(a3).ax.a===A.ar,g=a4.h(0,"action"),f=J.B(g==null?"":g),e=l.af4(f,h),d=l.aDc(f,h),a0=l.a07(a4),a1=l.a23(a4.h(0,"timestamp")),a2=a1!=null?B.aD("dd MMMM yyyy, hh:mm:ss a",k).a2(a1):"Unknown date"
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
o=g.b(a4.h(0,"changes"))?B.cW(g.a(a4.h(0,"changes")),y.N,y.z):k
g=y.P
n=g.b(a4.h(0,j))?g.a(a4.h(0,j)):k
m=l.bEn(a4)
g=h?D.aHg:A.B
B.dJ(g,new C.c32(l,d,e,f,a2,s,h,a0,p,i,t,r,q,o,n,m,a3),a3,!0,A.ej,!0,!1,y.z)},
aD0(d){var x,w
if(d==null)return"\u2014"
x=A.c.l(J.B(d))
if(x.length===0)return"\u2014"
w=B.dK(x)
if(w!=null&&A.c.m(x,"T"))return B.aD("dd MMM yyyy",null).a2(w)
return x},
aD_(d){var x,w
if(D.akp.aq(d)){x=D.akp.h(0,d)
x.toString
return x}x=B.nq(d,B.ah("([A-Z])",!0,!1,!1),new C.c2V(),null)
w=A.c.l(B.aB(x,"_"," "))
if(w.length===0)return d
return w[0].toUpperCase()+A.c.bs(w,1)},
acG(d,e,f){var x=null,w=y.p,v=B.a([],w)
A.h.B(v,B.a([new B.P(A.xA,B.V(f,A.aD,x,x,x,16),x),A.D],w))
v.push(B.E(B.y(B.a([B.c(d,x,x,x,x,x,B.z(x,x,A.aD,x,x,x,x,x,x,x,x,11.5,x,x,x,x,x,!0,x,x,x,x,x,x,x,x),x,x,x),A.aH,B.c(e,x,x,x,x,x,A.i3,x,x,x)],w),A.x,x,A.f,A.i,0,A.n),1,x))
return new B.P(A.BU,B.q(v,A.x,A.f,A.i,0,x,x),x)},
bwH(d){var x,w
if(this.x==="all")return!0
if(d==null)return!1
x=new B.ag(Date.now(),0,!1)
w=this.x
if(w==="today")return d.gbf()===B.ba(x)&&d.gb7()===B.bt(x)&&d.gbr()===B.ce(x)
if(w==="7d")return d.f6(x.dg(-6048e8))
if(w==="month")return d.gbf()===B.ba(x)&&d.gb7()===B.bt(x)
return!0},
bbN(d){var x,w,v=d.h(0,"action"),u=J.B(v==null?"":v).toLowerCase()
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
bwI(d){var x,w,v,u,t,s,r,q,p,o,n=this
if(n.y.length===0)return!0
x=n.a07(d)
w=n.aCX(d)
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
R(d){var x,w,v=null,u=y.J,t=B.au(d,A.U,u),s=this.gL().Y($.aC(),y.T)
if(s==null)s=""
x=B.D(d)
if(s.length===0){t=B.aL(v,v,v,A.c0,v,v,new C.c3i(d),v,v,v,"Back",v)
u=B.au(d,A.U,u)
u=u==null?v:u.gLM()
return B.e_(!1,B.cr(B.dc(v,v,v,!0,!0,v,v,1,v,v,v,!1,v,!1,v,v,t,v,!0,v,v,v,v,v,B.c(u==null?"Audit Trail & Activity Log":u,v,v,v,v,v,v,v,v,v),v,v,v,1,v,!0),v,F.Vs,v,!1,v,v),new C.c3j(d),y.K)}u=$.f
w=(u==null?$.f=$.H():u).C("[DEFAULT]")
B.C(w,$.a5(),!0)
return B.h0(new C.c3k(this,t,x.ax.a===A.ar),v,B.a0(new B.G(w)).n("libraries").v(s).n("audit_log").pA("timestamp",!0).cI(this.z).df(),y.C)},
EI(d,e){var x=null,w=this.w
return B.em(x,x,x,B.c(d,x,x,x,x,x,x,x,x,x),x,x,new C.c2T(this,e),x,w===e,x,x,A.ac)},
ZU(d,e){var x=null,w=this.x
return B.j0(x,x,x,B.c(d,x,x,x,x,x,A.cI,x,x,x),x,new C.c2R(this,e),w===e,x,x,!1,x,A.ac)}}
var z=a.updateTypes([])
C.c2U.prototype={
$1(d){return'"'+B.aB(d,'"','""')+'"'},
$S:16}
C.c32.prototype={
$1(d){var x=this
return B.aF(new B.cl(A.p3,B.oT(new C.c31(x.a,x.b,x.c,x.d,x.e,x.f,x.r,x.w,x.x,x.y,x.z,x.Q,x.as,x.at,x.ax,x.ay,d,x.ch),!1,0.65,0.92,0.4),null),null,null)},
$S:586}
C.c31.prototype={
$2(d,e){var x,w,v,u,t,s,r=this,q=null,p=B.aF(B.r(q,q,A.m,q,q,new B.u(A.c7,q,q,B.i(2),q,q,A.p),q,4,q,A.ec,q,q,q,40),q,q),o=B.i(6),n=r.c,m=B.a1(n,1.2),l=r.a,k=y.p
o=B.a([B.r(q,B.c(l.af3(r.d),q,q,q,q,q,B.z(q,q,n,q,q,q,q,q,q,q,q,11,q,q,A.w,q,q,!0,q,0.8,q,q,q,q,q,q),q,q,q),A.m,q,q,new B.u(r.b,q,m,o,q,q,A.p),q,q,q,q,A.dg,q,q,q),A.aj,B.E(B.c(r.e,q,q,q,q,q,B.z(q,q,A.aD,q,q,q,q,q,q,q,q,12,q,q,q,q,q,!0,q,q,q,q,q,q,q,q),q,q,q),1,q)],k)
m=r.f
if(m.length!==0){x=r.r?A.hN:A.eK
w=B.i(6)
o.push(B.r(q,B.c(m,q,q,q,q,q,D.cXx,q,q,q),A.m,q,q,new B.u(x,q,q,w,q,q,A.p),q,q,q,q,A.cs,q,q,q))}p=B.a([p,B.q(o,A.k,A.f,A.i,0,q,q),A.E,B.c(r.w,q,q,q,q,q,D.cWj,q,q,q)],k)
o=r.x
if(o.length!==0){m=n.k(0.08)
x=B.i(8)
w=B.a1(n.k(0.3),1)
n=B.V(A.uP,n,q,q,q,16)
v=r.y
v=v==null?q:v.gakZ()
A.h.B(p,B.a([A.aa,B.r(q,B.q(B.a([n,A.D,B.E(B.c((v==null?"Reason / Note":v)+": "+o,q,q,q,q,q,A.S9,q,q,q),1,q)],k),A.x,A.f,A.i,0,q,q),A.m,q,q,new B.u(m,q,w,x,q,q,A.p),q,q,q,q,A.c4,q,q,q)],k))}p.push(A.ae)
p.push(A.fZ)
p.push(A.aw)
o=r.y
n=o==null
m=n?q:o.gakY()
if(m==null)m="Performed By"
p.push(l.acG(m,r.z,E.Ml))
m=r.Q
if(m.length!==0){x=n?q:o.gakG()
if(x==null)x="Entity Category"
p.push(l.acG(x,m.toUpperCase(),A.ZR))}m=r.as
if(m.length!==0){x=n?q:o.gal_()
p.push(l.acG(x==null?"Entity Record ID":x,m,A.rF))}m=r.at
if(m!=null&&m.a!==0){x=n?q:o.gakH()
x=B.c(x==null?"Changes (Before \u2192 After)":x,q,q,q,q,q,A.bG,q,q,q)
w=r.r
v=w?D.WK:D.aHv
u=B.i(10)
t=B.a1(w?A.fc:A.bP,1)
s=B.I(m).i("dl<1,2>")
s=B.h_(new B.dl(m,s),new C.c2Y(l,w),s.i("O.E"),y.D)
m=B.X(s,B.I(s).i("O.E"))
A.h.B(p,B.a([A.E,x,A.N,B.r(q,B.y(m,A.x,q,A.f,A.i,0,A.n),A.m,q,q,new B.u(v,q,t,u,q,q,A.p),q,q,q,q,A.aK,q,q,1/0)],k))}p.push(new B.cH(new C.c2Z(l,r.ax,o,r.r),q))
p.push(A.bo)
m=r.ay
if(m!=null){l=n?q:o.gakX()
A.h.B(p,B.a([B.bi(D.b7x,B.c(l==null?"Open Student Profile":l,q,q,q,q,q,q,q,q,q),new C.c3_(r.ch,r.CW,m),q),A.N],k))}o=n?q:o.gn1()
p.push(B.iM(D.b4e,B.c(o==null?"Close":o,q,q,q,q,q,q,q,q,q),new C.c30(r.ch),q))
return B.fi(p,e,q,D.aO0,q,q,!1)},
$S:1984}
C.c2Y.prototype={
$1(d){var x,w,v,u,t,s,r=null,q=d.b,p=y.f.b(q)?B.cW(q,y.N,y.z):A.fz
q=this.a
x=q.aD0(p.h(0,"from"))
w=q.aD0(p.h(0,"to"))
q=B.c(q.aD_(d.a),r,r,r,r,r,B.z(r,r,A.aD,r,r,r,r,r,r,r,r,11.5,r,r,A.w,r,r,!0,r,r,r,r,r,r,r,r),r,r,r)
v=A.a5.k(0.12)
u=B.i(6)
u=B.r(r,B.c(x,r,r,r,r,r,D.cY5,r,r,r),A.m,r,r,new B.u(v,r,r,u,r,r,A.p),r,r,r,r,A.cs,r,r,r)
v=A.Y.k(0.14)
t=B.i(6)
s=y.p
return new B.P(A.ie,B.y(B.a([q,A.aF,B.q(B.a([new B.da(1,A.bh,u,r),D.cCx,new B.da(1,A.bh,B.r(r,B.c(w,r,r,r,r,r,B.z(r,r,this.b?A.vx:A.cu,r,r,r,r,r,r,r,r,11.5,r,r,A.X,r,r,!0,r,r,r,r,r,r,r,r),r,r,r),A.m,r,r,new B.u(v,r,r,t,r,r,A.p),r,r,r,r,A.cs,r,r,r),r)],s),A.k,A.f,A.i,0,r,r)],s),A.x,r,A.f,A.i,0,A.n),r)},
$S:635}
C.c2Z.prototype={
$1(d){var x,w,v,u,t,s,r=this,q=null,p=r.b
p=p==null?q:p.geQ()
if(p==null)p=D.aBv
x=p.ex(p,new C.c2W()).dY(0)
if(x.length===0)return A.aG
p=r.c
p=p==null?q:p.gakM()
p=B.c(p==null?"Operation Summary & Details":p,q,q,q,q,q,A.bG,q,q,q)
w=r.d
v=w?D.WK:A.hw
u=B.i(10)
t=B.a1(w?A.fc:A.bP,1)
s=B.ad(x).i("U<1,P>")
w=B.X(new B.U(x,new C.c2X(r.a),s),s.i("aG.E"))
return B.y(B.a([A.E,p,A.N,B.r(q,B.y(w,A.x,q,A.f,A.i,0,A.n),A.m,q,q,new B.u(v,q,t,u,q,q,A.p),q,q,q,q,A.aK,q,q,1/0)],y.p),A.x,q,A.f,A.i,0,A.n)},
$S:149}
C.c2W.prototype={
$1(d){var x
if(d.a!=="libraryId"){x=d.b
x=x!=null&&A.c.l(B.t(x)).length!==0}else x=!1
return x},
$S:367}
C.c2X.prototype={
$1(d){var x,w=null,v=this.a.aD_(d.a),u=d.b
if(B.lg(u))x=u?"Yes":"No"
else x=B.t(u)
return new B.P(A.ie,B.q(B.a([B.bh(B.c(v,w,w,w,w,w,B.z(w,w,A.aD,w,w,w,w,w,w,w,w,12,w,w,A.X,w,w,!0,w,w,w,w,w,w,w,w),w,w,w),w,124),A.D,B.E(B.c(x,w,w,w,w,w,A.atD,w,w,w),1,w)],y.p),A.x,A.f,A.i,0,w,w),w)},
$S:635}
C.c3_.prototype={
$0(){B.a4(this.a,!1).N(null)
B.a9(this.b).b1("/admin/students/"+this.c,null,y.X)},
$S:0}
C.c30.prototype={
$0(){B.a4(this.a,!1).N(null)
return null},
$S:0}
C.c2V.prototype={
$1(d){return" "+B.t(d.fC(1))},
$S:37}
C.c3j.prototype={
$2(d,e){var x,w
if(d)return
x=this.a
w=B.a9(x).c
w===$&&B.b()
if(w.bV())B.a9(x).N(null)
else B.a9(x).aK("/admin/home",null)},
$S:12}
C.c3i.prototype={
$0(){var x=this.a,w=B.a9(x).c
w===$&&B.b()
return w.bV()?B.a9(x).N(null):B.a9(x).aK("/admin/home",null)},
$S:0}
C.c3k.prototype={
$2(d,e){var x,w,v,u,t,s,r,q,p,o,n,m,l,k=null,j=e.b,i=j==null?k:j.ga3()
if(i==null)i=B.a([],y.G)
j=B.ad(i).i("U<1,a6<e,@>>")
x=B.X(new B.U(i,new C.c3a(),j),j.i("aG.E"))
j=this.a
w=B.ad(x).i("al<1>")
v=B.X(new B.al(x,new C.c3b(j),w),w.i("O.E"))
w=B.aL(k,k,k,A.c0,k,k,new C.c3c(d),k,k,k,"Back",k)
u=B.au(d,A.U,y.J)
u=u==null?k:u.gLM()
u=B.c(u==null?"Audit Trail & Activity Log":u,k,k,k,k,k,k,k,k,k)
t=this.b
s=t==null
r=s?k:t.gakN()
if(r==null)r="Export CSV"
q=y.p
r=B.a([B.aL(k,k,k,A.ym,k,k,new C.c3d(j,v),k,k,k,r,k)],q)
p=s?k:t.gal0()
if(p==null)p="Search student, phone, receipt, desk, or staff..."
o=j.y.length!==0?B.aL(k,k,k,A.yv,k,k,new C.c3e(j),k,k,k,k,k):k
u=B.dc(r,k,k,!0,!0,k,new B.XZ(new B.P(A.Y1,B.bl(k,A.a8,!1,k,!0,A.y,k,B.bn(),j.Q,k,k,k,k,k,2,B.c0(k,new B.eS(4,B.i(10),A.G),k,A.fK,k,k,k,k,!0,k,k,k,k,k,k,k,!0,k,k,k,k,k,k,k,k,k,k,k,k,k,k,p,k,k,k,k,k,!0,k,k,k,!0,!0,!1,k,A.NF,k,k,k,k,k,k,o,k,k,k,k,k),A.F,!0,k,!0,k,!1,k,A.am,k,k,k,k,k,k,k,k,1,k,k,!1,"\u2022",k,new C.c3f(j),k,k,k,!1,k,k,!1,k,!0,k,A.a4,k,k,k,k,k,k,k,k,k,k,k,k,!0,A.M,k,A.P,k,k,k,k),k),D.cQp,k),1,k,k,k,!1,k,!1,k,k,w,k,!0,k,k,k,k,k,u,k,k,k,1,k,!0)
w=s?k:t.gakO()
w=j.EI(w==null?"All Events":w,"all")
r=s?k:t.gakT()
r=j.EI(r==null?"Students":r,"student")
p=s?k:t.gakP()
p=j.EI(p==null?"Receipts & Fees":p,"receipt")
o=s?k:t.gakR()
o=j.EI(o==null?"Seats & Layout":o,"seat")
n=s?k:t.gakQ()
n=j.EI(n==null?"Requests":n,"request")
m=s?k:t.gakS()
m=j.EI(m==null?"Staff & Security":m,"staff")
l=s?k:t.gakU()
w=B.bP(B.q(B.a([w,A.D,r,A.D,p,A.D,o,A.D,n,A.D,m,A.D,j.EI(l==null?"System & Backup":l,"system")],q),A.k,A.f,A.i,0,k,k),k,A.F,k,A.xH,k,k,A.ak)
r=s?k:t.gakJ()
r=j.ZU(r==null?"All Dates":r,"all")
p=s?k:t.gakL()
p=j.ZU(p==null?"Today":p,"today")
o=s?k:t.gakI()
o=j.ZU(o==null?"Last 7 Days":o,"7d")
s=s?k:t.gakK()
return B.e_(!1,B.cr(u,k,B.y(B.a([w,B.bP(B.q(B.a([r,A.ao,p,A.ao,o,A.ao,j.ZU(s==null?"This Month":s,"month")],q),A.k,A.f,A.i,0,k,k),k,A.F,k,A.Y7,k,k,A.ak),A.ca,B.E(new B.cH(new C.c3g(j,e,i,t,v,this.c),k),1,k)],q),A.k,k,A.f,A.i,0,A.n),k,!1,k,k),new C.c3h(d),y.K)},
$S:1986}
C.c3a.prototype={
$1(d){return d.F()},
$S:109}
C.c3b.prototype={
$1(d){var x=this.a
return x.bwH(x.a23(d.h(0,"timestamp")))&&x.bbN(d)&&x.bwI(d)},
$S:21}
C.c3h.prototype={
$2(d,e){var x,w
if(d)return
x=this.a
w=B.a9(x).c
w===$&&B.b()
if(w.bV())B.a9(x).N(null)
else B.a9(x).aK("/admin/home",null)},
$S:12}
C.c3c.prototype={
$0(){var x=this.a,w=B.a9(x).c
w===$&&B.b()
return w.bV()?B.a9(x).N(null):B.a9(x).aK("/admin/home",null)},
$S:0}
C.c3d.prototype={
$0(){return this.a.a_V(this.b)},
$S:0}
C.c3e.prototype={
$0(){var x=this.a
x.q(new C.c39(x))},
$S:0}
C.c39.prototype={
$0(){var x=this.a
x.y=""
x.Q.hQ(A.f7)},
$S:0}
C.c3f.prototype={
$1(d){var x=this.a
return x.q(new C.c38(x,d))},
$S:8}
C.c38.prototype={
$0(){return this.a.y=A.c.l(this.b).toLowerCase()},
$S:0}
C.c3g.prototype={
$1(d){var x,w,v,u,t=this,s=null
if(t.b.a===A.f0&&t.c.length===0)return A.bm
x=t.c.length
if(x===0){x=t.d
w=x==null
v=w?s:x.gTR()
if(v==null)v="No audit records found"
x=w?s:x.gakW()
return new B.zK(D.aTl,v,x==null?"All administrative actions, fee receipts, expenses, and seat changes appear here in real-time.":x,s,s,s)}w=t.e
v=w.length
if(v===0){x=t.d
x=x==null?s:x.gTR()
return B.aF(new B.P(A.fs,B.c(x==null?"No matching audit records for this filter.":x,s,s,s,s,s,A.jF,s,s,s),s),s,s)}u=t.a
x=x>=u.z?1:0
return B.lP(s,new C.c36(u,w,t.d,t.f),v+x,A.ig,s,new C.c37(),!1)},
$S:25}
C.c37.prototype={
$2(d,e){return A.ca},
$S:100}
C.c36.prototype={
$2(d,e){var x,w,v,u,t,s,r,q,p,o,n,m,l=this,k=null,j=l.b
if(e===j.length){j=l.c
j=j==null?k:j.gakV()
return new B.P(A.ay,B.aF(B.bR(D.b8b,B.c(j==null?"Load older logs":j,k,k,k,k,k,k,k,k,k),new C.c34(l.a),k),k,k),k)}x=j[e]
j=x.h(0,"action")
w=J.B(j==null?"":j)
j=l.a
v=j.a07(x)
u=j.aCX(x)
t=j.a23(x.h(0,"timestamp"))
s=t!=null?B.aD("dd MMM yyyy, hh:mm a",k).a2(t):""
r=l.d
q=j.af4(w,r)
p=j.aDc(w,r)
r=B.i(6)
o=B.a1(q,1.2)
r=B.r(k,B.c(j.af3(w),k,k,k,k,k,B.z(k,k,q,k,k,k,k,k,k,k,k,10,k,k,A.w,k,k,!0,k,0.6,k,k,k,k,k,k),k,k,k),A.m,k,k,new B.u(p,k,o,r,k,k,A.p),k,k,k,k,A.d6,k,k,k)
o=B.c(v,k,k,k,k,k,A.hG,k,k,k)
n=y.p
m=B.a([B.V(E.Ml,A.aD,k,k,k,13),A.az,B.E(B.c(u,k,1,A.R,k,k,B.z(k,k,A.aD,k,k,k,k,k,k,k,k,11.5,k,k,k,k,k,!0,k,k,k,k,k,k,k,k),k,k,k),1,k)],n)
if(s.length!==0)A.h.B(m,B.a([A.D,B.c(s,k,k,k,k,k,B.z(k,k,A.eb,k,k,k,k,k,k,k,k,11,k,k,k,k,k,!0,k,k,k,k,k,k,k,k),k,k,k)],n))
return B.bd(!1,k,!0,new B.P(A.iV,B.q(B.a([r,A.a7,B.E(B.y(B.a([o,A.aF,B.q(m,A.k,A.f,A.i,0,k,k)],n),A.x,k,A.f,A.i,0,A.n),1,k),A.ao,A.Nq],n),A.x,A.f,A.i,0,k,k),k),k,!0,k,k,k,k,k,k,k,k,k,k,k,new C.c35(j,d,x),k,k,k,k,k,k,k)},
$S:70}
C.c34.prototype={
$0(){var x=this.a
return x.q(new C.c33(x))},
$S:0}
C.c33.prototype={
$0(){return this.a.z+=100},
$S:0}
C.c35.prototype={
$0(){return this.a.bIa(this.b,this.c)},
$S:0}
C.c2T.prototype={
$1(d){var x=this.a
return x.q(new C.c2S(x,this.b))},
$S:2}
C.c2S.prototype={
$0(){return this.a.w=this.b},
$S:0}
C.c2R.prototype={
$1(d){var x=this.a
return x.q(new C.c2Q(x,this.b))},
$S:2}
C.c2Q.prototype={
$0(){return this.a.x=this.b},
$S:0};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(C.FN,B.jT)
x(C.aMf,B.jJ)
w(B.ix,[C.c2U,C.c32,C.c2Y,C.c2Z,C.c2W,C.c2X,C.c2V,C.c3a,C.c3b,C.c3f,C.c3g,C.c2T,C.c2R])
w(B.jr,[C.c31,C.c3j,C.c3k,C.c3h,C.c37,C.c36])
w(B.jq,[C.c3_,C.c30,C.c3i,C.c3c,C.c3d,C.c3e,C.c39,C.c38,C.c34,C.c33,C.c35,C.c2S,C.c2Q])})()
B.k5(b.typeUniverse,JSON.parse('{"FN":{"aj":[],"v":[]},"aMf":{"am":["FN"]}}'))
var y=(function rtii(){var x=B.aw
return{J:x("i4"),k:x("ag"),G:x("a3<eH<a6<e,@>>>"),s:x("a3<e>"),p:x("a3<v>"),P:x("a6<e,@>"),f:x("a6<@,@>"),K:x("a_"),D:x("P"),C:x("cK<a6<e,@>>"),N:x("e"),q:x("kB"),z:x("@"),X:x("a_?"),T:x("e?"),H:x("~")}})();(function constants(){D.aBv=new B.oU(B.aw("oU<bp<e,@>>"))
D.aHg=new B.W(1,0.11764705882352941,0.11764705882352941,0.11764705882352941,A.A)
D.aHv=new B.W(1,0.9686274509803922,0.9686274509803922,0.9686274509803922,A.A)
D.WK=new B.W(1,0.1568627450980392,0.1568627450980392,0.1568627450980392,A.A)
D.aO0=new B.ai(20,16,20,32)
D.aTl=new B.a7(61509,"MaterialIcons",null,!1)
D.b4e=new B.A(A.of,18,null,null,null,null)
D.b7x=new B.A(A.uR,18,null,null,null,null)
D.b8b=new B.A(A.hm,18,null,null,null,null)
D.cBd={studentName:0,studentId:1,createdStudentId:2,phone:3,email:4,membershipNumber:5,releasedSeat:6,seatId:7,movedToRecycleBin:8,permanentDelete:9,amount:10,voidedAmount:11,oldAmount:12,newAmount:13,receiptNumber:14,paymentMethod:15,method:16,requestType:17,rejectionReason:18,planName:19,planStartDate:20,planEndDate:21,membershipStatus:22,pendingDueBalance:23,walletBalance:24,title:25,category:26,itemType:27,displayName:28}
D.akp=new B.aM(D.cBd,["Student Name","Student ID","Student ID","Phone","Email","Membership #","Released Seat","Desk / Seat","Moved to Recycle Bin","Permanent Delete","Amount (\u20b9)","Voided Amount (\u20b9)","Previous Amount (\u20b9)","New Amount (\u20b9)","Receipt #","Payment Method","Payment Method","Request Type","Rejection Reason","Plan Name","Plan Start","Plan End","Status","Pending Dues (\u20b9)","Wallet Credit (\u20b9)","Title","Category","Item Type","Item Name"],B.aw("aM<e,e>"))
D.b7E=new B.A(A.kC,14,A.aR,null,null,null)
D.cCx=new B.P(A.C1,D.b7E,null)
D.cQp=new B.ap(1/0,60)
D.cWj=new B.T(!0,null,null,null,null,null,17.5,A.w,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.cXx=new B.T(!0,null,null,null,null,null,10.5,A.X,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.cY5=new B.T(!0,A.hX,null,null,null,null,11.5,null,null,null,null,null,null,null,null,null,null,A.hd,null,null,null,null,null,null,null,null)})()};
(a=>{a["5Oga6r7XcmwbpcP0ZIanfy5iMlM="]=a.current})($__dart_deferred_initializers__);