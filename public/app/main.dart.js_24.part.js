((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,B,A,C={
e26(){return new C.Fl(null)},
Fl:function Fl(d){this.a=d},
aL6:function aL6(d){var _=this
_.x=_.w="all"
_.y=""
_.z=100
_.Q=d
_.d=$
_.c=_.a=null},
c0c:function c0c(){},
c0l:function c0l(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t){var _=this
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
c0k:function c0k(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u){var _=this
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
c0g:function c0g(d,e){this.a=d
this.b=e},
c0h:function c0h(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
c0e:function c0e(){},
c0f:function c0f(d){this.a=d},
c0i:function c0i(d,e,f){this.a=d
this.b=e
this.c=f},
c0j:function c0j(d){this.a=d},
c0d:function c0d(){},
c0A:function c0A(d){this.a=d},
c0B:function c0B(d,e,f){this.a=d
this.b=e
this.c=f},
c0t:function c0t(){},
c0u:function c0u(d){this.a=d},
c0v:function c0v(d){this.a=d},
c0w:function c0w(d,e){this.a=d
this.b=e},
c0x:function c0x(d){this.a=d},
c0s:function c0s(d){this.a=d},
c0y:function c0y(d){this.a=d},
c0r:function c0r(d,e){this.a=d
this.b=e},
c0z:function c0z(d,e,f,g,h,i){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i},
c0q:function c0q(){},
c0p:function c0p(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
c0n:function c0n(d){this.a=d},
c0m:function c0m(d){this.a=d},
c0o:function c0o(d,e,f){this.a=d
this.b=e
this.c=f},
c0b:function c0b(d,e){this.a=d
this.b=e},
c0a:function c0a(d,e){this.a=d
this.b=e},
c09:function c09(d,e){this.a=d
this.b=e},
c08:function c08(d,e){this.a=d
this.b=e}},D,E
J=c[1]
B=c[0]
A=c[2]
C=a.updateHolder(c[11],C)
D=c[16]
E=c[17]
C.Fl.prototype={
ac(){return new C.aL6(new B.ay(A.au,$.ax()))}}
C.aL6.prototype={
u(){var x=this.Q
x.X$=$.ax()
x.a0$=0
this.aA()},
ae2(d){d=d.toLowerCase()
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
ae3(d,e){d=d.toLowerCase()
if(d==="created"||d==="add"||d==="approved")return e?A.hY:A.cq
if(d==="deleted"||d==="remove"||d==="rejected"||d==="voided")return e?A.j8:A.h3
if(d==="updated"||d==="edit")return e?A.oP:A.h4
if(d==="restored")return e?A.Vm:A.Vq
if(d==="login"||d==="logout")return e?A.tF:A.kh
if(d==="exported"||d==="imported")return e?A.B1:A.Wt
return e?A.ca:A.le},
aAQ(d,e){var x=this.ae3(d,e)
return x.k(e?0.2:0.12)},
a1c(d){if(d instanceof B.dZ)return B.fe(d.gbo())
if(typeof d=="string")return B.dP(d)
if(y.k.b(d))return d
return null},
aAA(d){var x,w,v,u,t,s=d.h(0,"actorName")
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
a_k(a4){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d=null,a0="amount",a1="studentName",a2=a4.h(0,"summary"),a3=a2==null?d:A.c.n(J.B(a2))
if(a3!=null&&a3.length!==0)return a3
a2=a4.h(0,"action")
x=J.B(a2==null?"":a2).toLowerCase()
a2=a4.h(0,"entityType")
w=J.B(a2==null?"":a2).toLowerCase()
a2=a4.h(0,"entityName")
v=a2==null?d:A.c.n(J.B(a2))
a2=y.P
u=a2.b(a4.h(0,"details"))?a2.a(a4.h(0,"details")):B.H(y.N,y.z)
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
k=A.c.n(A.c.ij(A.c.n(J.B(a2==null?"":a2)),B.ag("^(Seat\\s*#*|#)+",!1,!1,!1),""))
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
bBn(d){var x,w,v,u,t,s=null,r="entityId",q=d.h(0,"action")
q=J.B(q==null?"":q)
x=d.h(0,"entityType")
w=J.B(x==null?"":x).toLowerCase()
if(q.toLowerCase()==="deleted")q=w==="student"||w==="recyclebin"
else q=!1
if(q)return s
q=y.P
v=q.b(d.h(0,"details"))?q.a(d.h(0,"details")):A.fC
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
a_7(d){return this.bj8(d)},
bj8(a2){var x=0,w=B.n(y.H),v,u=this,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1
var $async$a_7=B.j(function(a3,a4){if(a3===1)return B.k(a4,w)
for(;;)switch(x){case 0:a1=u.c
a1.toString
a1=B.aG(a1,A.ag,y.J)
t=a2.length
if(t===0){t=u.c.K(y.q).f
a1=a1==null?null:a1.gTi()
t.a1(B.aQ(null,null,null,null,null,A.y,null,B.c(a1==null?"No audit records found":a1,null,null,null,null,null,null,null,null,null),null,A.I,null,null,null,null,null,null,null,null,null,null))
x=1
break}s=new C.c0c()
for(a1=y.s,r=0,q="Timestamp,Action,Category,Summary,Actor,Role,Email,Platform,RecordId,Reason\n";r<a2.length;a2.length===t||(0,B.Z)(a2),++r){p=a2[r]
o=u.a1c(p.h(0,"timestamp"))
n=o!=null?B.aB("yyyy-MM-dd HH:mm:ss",null).a3(o):""
m=p.h(0,"action")
l=u.ae2(J.B(m==null?"":m))
m=p.h(0,"entityType")
m=J.B(m==null?"":m)
k=u.a_k(p)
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
q+=A.h.aW(B.a([s.$1(n),s.$1(l),s.$1(m.toUpperCase()),s.$1(k),s.$1(i),s.$1(h),s.$1(g),s.$1(f),s.$1(e),s.$1(d)],a1),",")+"\n"}a0="audit_log_"+B.aB("yyyyMMdd_HHmm",null).a3(new B.ae(Date.now(),0,!1))+".csv"
x=3
return B.d(B.lP(A.cu.bv(q.charCodeAt(0)==0?q:q),a0,"text/csv"),$async$a_7)
case 3:a1=u.c
if(a1!=null)a1.K(y.q).f.a1(B.aQ(null,null,null,null,null,A.y,null,B.c("Exported "+a2.length+" audit records ("+a0+")",null,null,null,null,null,null,null,null,null),null,A.I,null,null,null,null,null,null,null,null,null,null))
case 1:return B.l(v,w)}})
return B.m($async$a_7,w)},
bF4(a3,a4){var x,w,v,u,t,s,r,q,p,o,n,m,l=this,k=null,j="details",i=B.aG(a3,A.ag,y.J),h=B.J(a3).ax.a===A.av,g=a4.h(0,"action"),f=J.B(g==null?"":g),e=l.ae3(f,h),d=l.aAQ(f,h),a0=l.a_k(a4),a1=l.a1c(a4.h(0,"timestamp")),a2=a1!=null?B.aB("dd MMMM yyyy, hh:mm:ss a",k).a3(a1):"Unknown date"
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
o=g.b(a4.h(0,"changes"))?B.d4(g.a(a4.h(0,"changes")),y.N,y.z):k
g=y.P
n=g.b(a4.h(0,j))?g.a(a4.h(0,j)):k
m=l.bBn(a4)
g=h?D.aGA:A.B
B.dN(g,new C.c0l(l,d,e,f,a2,s,h,a0,p,i,t,r,q,o,n,m,a3),a3,!0,A.eo,!1,!1,y.z)},
aAE(d){var x,w
if(d==null)return"\u2014"
x=A.c.n(J.B(d))
if(x.length===0)return"\u2014"
w=B.dP(x)
if(w!=null&&A.c.l(x,"T"))return B.aB("dd MMM yyyy",null).a3(w)
return x},
aAD(d){var x,w
if(D.ak_.ap(d)){x=D.ak_.h(0,d)
x.toString
return x}x=B.n4(d,B.ag("([A-Z])",!0,!1,!1),new C.c0d(),null)
w=A.c.n(B.az(x,"_"," "))
if(w.length===0)return d
return w[0].toUpperCase()+A.c.bp(w,1)},
abG(d,e,f){var x=null,w=y.p,v=B.a([],w)
A.h.B(v,B.a([new B.Q(A.xl,B.X(f,A.aD,x,x,x,16),x),A.D],w))
v.push(B.G(B.y(B.a([B.c(d,x,x,x,x,x,B.A(x,x,A.aD,x,x,x,x,x,x,x,x,11.5,x,x,x,x,x,!0,x,x,x,x,x,x,x,x),x,x,x),A.aN,B.c(e,x,x,x,x,x,A.i9,x,x,x)],w),A.x,x,A.f,A.i,0,A.o),1,x))
return new B.Q(A.Bw,B.r(v,A.x,A.f,A.i,0,x,x),x)},
btJ(d){var x,w
if(this.x==="all")return!0
if(d==null)return!1
x=new B.ae(Date.now(),0,!1)
w=this.x
if(w==="today")return d.gbm()===B.ba(x)&&d.gbk()===B.bt(x)&&d.gbB()===B.cf(x)
if(w==="7d")return d.fb(x.dd(-6048e8))
if(w==="month")return d.gbm()===B.ba(x)&&d.gbk()===B.bt(x)
return!0},
b9g(d){var x,w,v=d.h(0,"action"),u=J.B(v==null?"":v).toLowerCase()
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
btK(d){var x,w,v,u,t,s,r,q,p,o,n=this
if(n.y.length===0)return!0
x=n.a_k(d)
w=n.aAA(d)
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
R(d){var x,w,v=null,u=y.J,t=B.aG(d,A.ag,u),s=this.gN().Z($.aA(),y.T)
if(s==null)s=""
x=B.J(d)
if(s.length===0){t=B.aO(v,v,v,A.bZ,v,v,new C.c0A(d),v,v,v,"Back",v)
u=B.aG(d,A.ag,u)
u=u==null?v:u.gLt()
return B.cn(B.cR(v,v,v,!0,!0,v,v,1,v,v,v,!1,v,!1,v,v,t,v,!0,v,v,v,v,v,B.c(u==null?"Audit Trail & Activity Log":u,v,v,v,v,v,v,v,v,v),v,v,v,1,v,!0),v,E.Vc,v,!1,v,v)}u=$.f
w=(u==null?$.f=$.I():u).D("[DEFAULT]")
B.C(w,$.a5(),!0)
return B.hd(new C.c0B(this,t,x.ax.a===A.av),v,B.a0(new B.F(w)).m("libraries").v(s).m("audit_log").pz("timestamp",!0).cM(this.z).dv(),y.C)},
EG(d,e){var x=null,w=this.w
return B.eN(x,x,x,B.c(d,x,x,x,x,x,x,x,x,x),x,x,new C.c0b(this,e),x,w===e,x,x,A.ad)},
Z9(d,e){var x=null,w=this.x
return B.j2(x,x,x,B.c(d,x,x,x,x,x,A.cN,x,x,x),x,new C.c09(this,e),w===e,x,x,!1,x,A.ad)}}
var z=a.updateTypes([])
C.c0c.prototype={
$1(d){return'"'+B.az(d,'"','""')+'"'},
$S:14}
C.c0l.prototype={
$1(d){var x=this
return B.aE(new B.cE(A.qw,B.oG(new C.c0k(x.a,x.b,x.c,x.d,x.e,x.f,x.r,x.w,x.x,x.y,x.z,x.Q,x.as,x.at,x.ax,x.ay,d,x.ch),!1,0.65,0.92,0.4),null),null,null)},
$S:574}
C.c0k.prototype={
$2(d,e){var x,w,v,u,t,s,r=this,q=null,p=B.aE(B.t(q,q,A.m,q,q,new B.u(A.ca,q,q,B.i(2),q,q,A.p),q,4,q,A.eg,q,q,q,40),q,q),o=B.i(6),n=r.c,m=B.a_(n,1.2),l=r.a,k=y.p
o=B.a([B.t(q,B.c(l.ae2(r.d),q,q,q,q,q,B.A(q,q,n,q,q,q,q,q,q,q,q,11,q,q,A.w,q,q,!0,q,0.8,q,q,q,q,q,q),q,q,q),A.m,q,q,new B.u(r.b,q,m,o,q,q,A.p),q,q,q,q,A.d4,q,q,q),A.ak,B.G(B.c(r.e,q,q,q,q,q,B.A(q,q,A.aD,q,q,q,q,q,q,q,q,12,q,q,q,q,q,!0,q,q,q,q,q,q,q,q),q,q,q),1,q)],k)
m=r.f
if(m.length!==0){x=r.r?A.hA:A.eR
w=B.i(6)
o.push(B.t(q,B.c(m,q,q,q,q,q,D.cUA,q,q,q),A.m,q,q,new B.u(x,q,q,w,q,q,A.p),q,q,q,q,A.cw,q,q,q))}p=B.a([p,B.r(o,A.k,A.f,A.i,0,q,q),A.E,B.c(r.w,q,q,q,q,q,D.cTk,q,q,q)],k)
o=r.x
if(o.length!==0){m=n.k(0.08)
x=B.i(8)
w=B.a_(n.k(0.3),1)
n=B.X(A.uy,n,q,q,q,16)
v=r.y
v=v==null?q:v.gajJ()
A.h.B(p,B.a([A.af,B.t(q,B.r(B.a([n,A.D,B.G(B.c((v==null?"Reason / Note":v)+": "+o,q,q,q,q,q,A.RV,q,q,q),1,q)],k),A.x,A.f,A.i,0,q,q),A.m,q,q,new B.u(m,q,w,x,q,q,A.p),q,q,q,q,A.cg,q,q,q)],k))}p.push(A.ab)
p.push(A.fO)
p.push(A.ax)
o=r.y
n=o==null
m=n?q:o.gajI()
if(m==null)m="Performed By"
p.push(l.abG(m,r.z,A.M1))
m=r.Q
if(m.length!==0){x=n?q:o.gajq()
if(x==null)x="Entity Category"
p.push(l.abG(x,m.toUpperCase(),A.ZB))}m=r.as
if(m.length!==0){x=n?q:o.gajK()
p.push(l.abG(x==null?"Entity Record ID":x,m,A.rp))}m=r.at
if(m!=null&&m.a!==0){x=n?q:o.gajr()
x=B.c(x==null?"Changes (Before \u2192 After)":x,q,q,q,q,q,A.bE,q,q,q)
w=r.r
v=w?D.Wu:D.aGO
u=B.i(10)
t=B.a_(w?A.eT:A.bM,1)
s=B.D(m).i("df<1,2>")
s=B.fX(new B.df(m,s),new C.c0g(l,w),s.i("O.E"),y.D)
m=B.Y(s,B.D(s).i("O.E"))
A.h.B(p,B.a([A.E,x,A.M,B.t(q,B.y(m,A.x,q,A.f,A.i,0,A.o),A.m,q,q,new B.u(v,q,t,u,q,q,A.p),q,q,q,q,A.aK,q,q,1/0)],k))}p.push(new B.d2(new C.c0h(l,r.ax,o,r.r),q))
p.push(A.bs)
m=r.ay
if(m!=null){l=n?q:o.gajH()
A.h.B(p,B.a([B.bn(D.b5W,B.c(l==null?"Open Student Profile":l,q,q,q,q,q,q,q,q,q),new C.c0i(r.ch,r.CW,m),q),A.M],k))}o=n?q:o.gq2()
p.push(B.iB(D.b2N,B.c(o==null?"Close":o,q,q,q,q,q,q,q,q,q),new C.c0j(r.ch),q))
return B.fv(p,e,q,D.aN8,q,q,!1)},
$S:1947}
C.c0g.prototype={
$1(d){var x,w,v,u,t,s,r=null,q=d.b,p=y.f.b(q)?B.d4(q,y.N,y.z):A.fC
q=this.a
x=q.aAE(p.h(0,"from"))
w=q.aAE(p.h(0,"to"))
q=B.c(q.aAD(d.a),r,r,r,r,r,B.A(r,r,A.aD,r,r,r,r,r,r,r,r,11.5,r,r,A.w,r,r,!0,r,r,r,r,r,r,r,r),r,r,r)
v=A.a5.k(0.12)
u=B.i(6)
u=B.t(r,B.c(x,r,r,r,r,r,D.cV7,r,r,r),A.m,r,r,new B.u(v,r,r,u,r,r,A.p),r,r,r,r,A.cw,r,r,r)
v=A.W.k(0.14)
t=B.i(6)
s=y.p
return new B.Q(A.i_,B.y(B.a([q,A.aE,B.r(B.a([new B.da(1,A.bf,u,r),D.cA2,new B.da(1,A.bf,B.t(r,B.c(w,r,r,r,r,r,B.A(r,r,this.b?A.ve:A.cq,r,r,r,r,r,r,r,r,11.5,r,r,A.X,r,r,!0,r,r,r,r,r,r,r,r),r,r,r),A.m,r,r,new B.u(v,r,r,t,r,r,A.p),r,r,r,r,A.cw,r,r,r),r)],s),A.k,A.f,A.i,0,r,r)],s),A.x,r,A.f,A.i,0,A.o),r)},
$S:620}
C.c0h.prototype={
$1(d){var x,w,v,u,t,s,r=this,q=null,p=r.b
p=p==null?q:p.geY()
if(p==null)p=D.aAP
x=p.eH(p,new C.c0e()).dZ(0)
if(x.length===0)return A.aP
p=r.c
p=p==null?q:p.gajw()
p=B.c(p==null?"Operation Summary & Details":p,q,q,q,q,q,A.bE,q,q,q)
w=r.d
v=w?D.Wu:A.hl
u=B.i(10)
t=B.a_(w?A.eT:A.bM,1)
s=B.ad(x).i("U<1,Q>")
w=B.Y(new B.U(x,new C.c0f(r.a),s),s.i("aI.E"))
return B.y(B.a([A.E,p,A.M,B.t(q,B.y(w,A.x,q,A.f,A.i,0,A.o),A.m,q,q,new B.u(v,q,t,u,q,q,A.p),q,q,q,q,A.aK,q,q,1/0)],y.p),A.x,q,A.f,A.i,0,A.o)},
$S:135}
C.c0e.prototype={
$1(d){var x
if(d.a!=="libraryId"){x=d.b
x=x!=null&&A.c.n(B.q(x)).length!==0}else x=!1
return x},
$S:272}
C.c0f.prototype={
$1(d){var x,w=null,v=this.a.aAD(d.a),u=d.b
if(B.kX(u))x=u?"Yes":"No"
else x=B.q(u)
return new B.Q(A.i_,B.r(B.a([B.bj(B.c(v,w,w,w,w,w,B.A(w,w,A.aD,w,w,w,w,w,w,w,w,12,w,w,A.X,w,w,!0,w,w,w,w,w,w,w,w),w,w,w),w,124),A.D,B.G(B.c(x,w,w,w,w,w,A.at3,w,w,w),1,w)],y.p),A.x,A.f,A.i,0,w,w),w)},
$S:620}
C.c0i.prototype={
$0(){B.a4(this.a,!1).P(null)
B.ah(this.b).b1("/admin/students/"+this.c,null,y.X)},
$S:0}
C.c0j.prototype={
$0(){B.a4(this.a,!1).P(null)
return null},
$S:0}
C.c0d.prototype={
$1(d){return" "+B.q(d.fD(1))},
$S:37}
C.c0A.prototype={
$0(){var x=this.a,w=B.ah(x).c
w===$&&B.b()
return w.e0()?B.ah(x).P(null):B.ah(x).ba("/admin/home",null)},
$S:0}
C.c0B.prototype={
$2(d,e){var x,w,v,u,t,s,r,q,p,o,n,m,l,k=null,j=e.b,i=j==null?k:j.ga2()
if(i==null)i=B.a([],y.G)
j=B.ad(i).i("U<1,ab<e,@>>")
x=B.Y(new B.U(i,new C.c0t(),j),j.i("aI.E"))
j=this.a
w=B.ad(x).i("al<1>")
v=B.Y(new B.al(x,new C.c0u(j),w),w.i("O.E"))
w=B.aO(k,k,k,A.bZ,k,k,new C.c0v(d),k,k,k,"Back",k)
u=B.aG(d,A.ag,y.J)
u=u==null?k:u.gLt()
u=B.c(u==null?"Audit Trail & Activity Log":u,k,k,k,k,k,k,k,k,k)
t=this.b
s=t==null
r=s?k:t.gajx()
if(r==null)r="Export CSV"
q=y.p
r=B.a([B.aO(k,k,k,A.y5,k,k,new C.c0w(j,v),k,k,k,r,k)],q)
p=s?k:t.gajL()
if(p==null)p="Search student, phone, receipt, desk, or staff..."
o=j.y.length!==0?B.aO(k,k,k,A.yc,k,k,new C.c0x(j),k,k,k,k,k):k
u=B.cR(r,k,k,!0,!0,k,new B.WY(new B.Q(A.XK,B.bx(k,A.ac,!1,k,!0,A.y,k,B.bB(),j.Q,k,k,k,k,k,2,B.c7(k,new B.eH(4,B.i(10),A.G),k,A.fx,k,k,k,k,!0,k,k,k,k,k,k,k,!0,k,k,k,k,k,k,k,k,k,k,k,k,k,k,p,k,k,k,k,k,!0,k,k,k,!0,!0,!1,k,A.Nq,k,k,k,k,k,k,o,k,k,k,k,k),A.F,!0,k,!0,k,!1,k,A.as,k,k,k,k,k,k,k,k,1,k,k,!1,"\u2022",k,new C.c0y(j),k,k,k,!1,k,k,!1,k,!0,k,A.a6,k,k,k,k,k,k,k,k,k,k,k,k,!0,A.N,k,A.P,k,k,k,k),k),D.cNL,k),1,k,k,k,!1,k,!1,k,k,w,k,!0,k,k,k,k,k,u,k,k,k,1,k,!0)
w=s?k:t.gajy()
w=j.EG(w==null?"All Events":w,"all")
r=s?k:t.gajD()
r=j.EG(r==null?"Students":r,"student")
p=s?k:t.gajz()
p=j.EG(p==null?"Receipts & Fees":p,"receipt")
o=s?k:t.gajB()
o=j.EG(o==null?"Seats & Layout":o,"seat")
n=s?k:t.gajA()
n=j.EG(n==null?"Requests":n,"request")
m=s?k:t.gajC()
m=j.EG(m==null?"Staff & Security":m,"staff")
l=s?k:t.gajE()
w=B.bO(B.r(B.a([w,A.D,r,A.D,p,A.D,o,A.D,n,A.D,m,A.D,j.EG(l==null?"System & Backup":l,"system")],q),A.k,A.f,A.i,0,k,k),k,A.F,k,A.BD,k,k,A.aj)
r=s?k:t.gajt()
r=j.Z9(r==null?"All Dates":r,"all")
p=s?k:t.gajv()
p=j.Z9(p==null?"Today":p,"today")
o=s?k:t.gajs()
o=j.Z9(o==null?"Last 7 Days":o,"7d")
s=s?k:t.gaju()
return B.cn(u,k,B.y(B.a([w,B.bO(B.r(B.a([r,A.ao,p,A.ao,o,A.ao,j.Z9(s==null?"This Month":s,"month")],q),A.k,A.f,A.i,0,k,k),k,A.F,k,A.XQ,k,k,A.aj),A.c3,B.G(new B.d2(new C.c0z(j,e,i,t,v,this.c),k),1,k)],q),A.k,k,A.f,A.i,0,A.o),k,!1,k,k)},
$S:1949}
C.c0t.prototype={
$1(d){return d.G()},
$S:111}
C.c0u.prototype={
$1(d){var x=this.a
return x.btJ(x.a1c(d.h(0,"timestamp")))&&x.b9g(d)&&x.btK(d)},
$S:21}
C.c0v.prototype={
$0(){var x=this.a,w=B.ah(x).c
w===$&&B.b()
return w.e0()?B.ah(x).P(null):B.ah(x).ba("/admin/home",null)},
$S:0}
C.c0w.prototype={
$0(){return this.a.a_7(this.b)},
$S:0}
C.c0x.prototype={
$0(){var x=this.a
x.t(new C.c0s(x))},
$S:0}
C.c0s.prototype={
$0(){var x=this.a
x.y=""
x.Q.hS(A.fb)},
$S:0}
C.c0y.prototype={
$1(d){var x=this.a
return x.t(new C.c0r(x,d))},
$S:8}
C.c0r.prototype={
$0(){return this.a.y=A.c.n(this.b).toLowerCase()},
$S:0}
C.c0z.prototype={
$1(d){var x,w,v,u,t=this,s=null
if(t.b.a===A.f4&&t.c.length===0)return A.bk
x=t.c.length
if(x===0){x=t.d
w=x==null
v=w?s:x.gTi()
if(v==null)v="No audit records found"
x=w?s:x.gajG()
return new B.zr(D.aSe,v,x==null?"All administrative actions, fee receipts, expenses, and seat changes appear here in real-time.":x,s,s,s)}w=t.e
v=w.length
if(v===0){x=t.d
x=x==null?s:x.gTi()
return B.aE(new B.Q(A.fm,B.c(x==null?"No matching audit records for this filter.":x,s,s,s,s,s,A.jv,s,s,s),s),s,s)}u=t.a
x=x>=u.z?1:0
return B.lS(s,new C.c0p(u,w,t.d,t.f),v+x,A.i0,s,new C.c0q(),!1)},
$S:23}
C.c0q.prototype={
$2(d,e){return A.c3},
$S:99}
C.c0p.prototype={
$2(d,e){var x,w,v,u,t,s,r,q,p,o,n,m,l=this,k=null,j=l.b
if(e===j.length){j=l.c
j=j==null?k:j.gajF()
return new B.Q(A.ay,B.aE(B.bV(D.b6w,B.c(j==null?"Load older logs":j,k,k,k,k,k,k,k,k,k),new C.c0n(l.a),k),k,k),k)}x=j[e]
j=x.h(0,"action")
w=J.B(j==null?"":j)
j=l.a
v=j.a_k(x)
u=j.aAA(x)
t=j.a1c(x.h(0,"timestamp"))
s=t!=null?B.aB("dd MMM yyyy, hh:mm a",k).a3(t):""
r=l.d
q=j.ae3(w,r)
p=j.aAQ(w,r)
r=B.i(6)
o=B.a_(q,1.2)
r=B.t(k,B.c(j.ae2(w),k,k,k,k,k,B.A(k,k,q,k,k,k,k,k,k,k,k,10,k,k,A.w,k,k,!0,k,0.6,k,k,k,k,k,k),k,k,k),A.m,k,k,new B.u(p,k,o,r,k,k,A.p),k,k,k,k,A.cY,k,k,k)
o=B.c(v,k,k,k,k,k,A.hO,k,k,k)
n=y.p
m=B.a([B.X(A.M1,A.aD,k,k,k,13),A.aw,B.G(B.c(u,k,1,A.U,k,k,B.A(k,k,A.aD,k,k,k,k,k,k,k,k,11.5,k,k,k,k,k,!0,k,k,k,k,k,k,k,k),k,k,k),1,k)],n)
if(s.length!==0)A.h.B(m,B.a([A.D,B.c(s,k,k,k,k,k,B.A(k,k,A.e6,k,k,k,k,k,k,k,k,11,k,k,k,k,k,!0,k,k,k,k,k,k,k,k),k,k,k)],n))
return B.be(!1,k,!0,new B.Q(A.iL,B.r(B.a([r,A.a4,B.G(B.y(B.a([o,A.aE,B.r(m,A.k,A.f,A.i,0,k,k)],n),A.x,k,A.f,A.i,0,A.o),1,k),A.ao,A.Nc],n),A.x,A.f,A.i,0,k,k),k),k,!0,k,k,k,k,k,k,k,k,k,k,k,new C.c0o(j,d,x),k,k,k,k,k,k,k)},
$S:67}
C.c0n.prototype={
$0(){var x=this.a
return x.t(new C.c0m(x))},
$S:0}
C.c0m.prototype={
$0(){return this.a.z+=100},
$S:0}
C.c0o.prototype={
$0(){return this.a.bF4(this.b,this.c)},
$S:0}
C.c0b.prototype={
$1(d){var x=this.a
return x.t(new C.c0a(x,this.b))},
$S:2}
C.c0a.prototype={
$0(){return this.a.w=this.b},
$S:0}
C.c09.prototype={
$1(d){var x=this.a
return x.t(new C.c08(x,this.b))},
$S:2}
C.c08.prototype={
$0(){return this.a.x=this.b},
$S:0};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(C.Fl,B.rs)
x(C.aL6,B.qi)
w(B.nU,[C.c0c,C.c0l,C.c0g,C.c0h,C.c0e,C.c0f,C.c0d,C.c0t,C.c0u,C.c0y,C.c0z,C.c0b,C.c09])
w(B.rr,[C.c0k,C.c0B,C.c0q,C.c0p])
w(B.rq,[C.c0i,C.c0j,C.c0A,C.c0v,C.c0w,C.c0x,C.c0s,C.c0r,C.c0n,C.c0m,C.c0o,C.c0a,C.c08])})()
B.Bc(b.typeUniverse,JSON.parse('{"Fl":{"ak":[],"w":[]},"aL6":{"ap":["Fl"]}}'))
var y=(function rtii(){var x=B.aC
return{J:x("ot"),k:x("ae"),G:x("a6<eP<ab<e,@>>>"),s:x("a6<e>"),p:x("a6<w>"),P:x("ab<e,@>"),f:x("ab<@,@>"),D:x("Q"),C:x("cX<ab<e,@>>"),N:x("e"),q:x("r9"),z:x("@"),X:x("a2?"),T:x("e?"),H:x("~")}})();(function constants(){D.aAP=new B.oH(B.aC("oH<bm<e,@>>"))
D.aGA=new B.V(1,0.11764705882352941,0.11764705882352941,0.11764705882352941,A.A)
D.aGO=new B.V(1,0.9686274509803922,0.9686274509803922,0.9686274509803922,A.A)
D.Wu=new B.V(1,0.1568627450980392,0.1568627450980392,0.1568627450980392,A.A)
D.aN8=new B.ai(20,16,20,32)
D.aSe=new B.a3(61509,"MaterialIcons",null,!1)
D.b2N=new B.z(A.nX,18,null,null,null,null)
D.b5W=new B.z(A.uz,18,null,null,null,null)
D.b6w=new B.z(A.ha,18,null,null,null,null)
D.cyK={studentName:0,studentId:1,createdStudentId:2,phone:3,email:4,membershipNumber:5,releasedSeat:6,seatId:7,movedToRecycleBin:8,permanentDelete:9,amount:10,voidedAmount:11,oldAmount:12,newAmount:13,receiptNumber:14,paymentMethod:15,method:16,requestType:17,rejectionReason:18,planName:19,planStartDate:20,planEndDate:21,membershipStatus:22,pendingDueBalance:23,walletBalance:24,title:25,category:26,itemType:27,displayName:28}
D.ak_=new B.aP(D.cyK,["Student Name","Student ID","Student ID","Phone","Email","Membership #","Released Seat","Desk / Seat","Moved to Recycle Bin","Permanent Delete","Amount (\u20b9)","Voided Amount (\u20b9)","Previous Amount (\u20b9)","New Amount (\u20b9)","Receipt #","Payment Method","Payment Method","Request Type","Rejection Reason","Plan Name","Plan Start","Plan End","Status","Pending Dues (\u20b9)","Wallet Credit (\u20b9)","Title","Category","Item Type","Item Name"],B.aC("aP<e,e>"))
D.b62=new B.z(A.kp,14,A.aO,null,null,null)
D.cA2=new B.Q(A.BF,D.b62,null)
D.cNL=new B.an(1/0,60)
D.cTk=new B.S(!0,null,null,null,null,null,17.5,A.w,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.cUA=new B.S(!0,null,null,null,null,null,10.5,A.X,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.cV7=new B.S(!0,A.hI,null,null,null,null,11.5,null,null,null,null,null,null,null,null,null,null,A.hN,null,null,null,null,null,null,null,null)})()};
(a=>{a["wgakDYUNIz2rFAy5WIfUdmdfNss="]=a.current})($__dart_deferred_initializers__);