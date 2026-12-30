<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>Track your order | NexusShop</title>
<style>
:root{font-family:Arial,sans-serif;color:#20252b;background:#f5f6f2}
*{box-sizing:border-box}body{margin:0;padding:32px 16px}.wrap{max-width:760px;margin:auto}
header{display:flex;justify-content:space-between;align-items:center;margin-bottom:28px}
a{color:#bd503b;text-decoration:none;font-weight:700}.brand{font-size:23px;font-weight:800;color:#20252b}
.card{background:white;border:1px solid #e5e7e2;border-radius:18px;padding:28px;box-shadow:0 12px 35px #1d28200d}
h1{margin:0 0 8px;font-size:32px}p{color:#68717a;line-height:1.6}
form{display:flex;gap:10px;margin-top:22px}input{flex:1;min-width:0;padding:13px 15px;border:1px solid #d9ddd7;border-radius:9px;font-size:15px}
button{border:0;border-radius:9px;background:#d65b43;color:white;padding:0 20px;font-weight:700;cursor:pointer}
#result{margin-top:25px}.hidden{display:none}.status{padding:14px;background:#f1f5ef;border-radius:10px;color:#28583b;font-weight:700}
ul{list-style:none;padding:0;margin:18px 0 0}li{border-left:3px solid #d65b43;padding:2px 0 17px 15px;margin-left:7px}
li:last-child{padding-bottom:0}li strong{display:block;margin-bottom:4px}small{color:#68717a}
.note{font-size:12px;margin-top:20px}
@media(max-width:520px){form{flex-direction:column}button{padding:13px}}
</style>
</head>
<body><main class="wrap">
<header><a class="brand" href="index.jsp">NexusShop.</a><a href="index.jsp">← Back to shop</a></header>
<section class="card">
<span style="color:#bd503b;font-size:12px;font-weight:800;letter-spacing:2px">ORDER SUPPORT</span>
<h1>Track your order</h1>
<p>Enter your order number to see the latest delivery update.</p>
<form id="trackingForm">
<input id="orderId" aria-label="Order number" placeholder="Try NX-2026-1001" required>
<button type="submit">Track order</button>
</form>
<div id="result" class="hidden" aria-live="polite"></div>
<p class="note">Demo feature: use sample order number <strong>NX-2026-1001</strong>. Live carrier integration is not configured.</p>
</section></main>
<script>
const sample={id:"NX-2026-1001",status:"Shipped",eta:"31 December 2026",updates:[
{status:"Order placed",detail:"Your order has been confirmed.",place:"Online"},
{status:"Packed",detail:"Your items have been packed.",place:"NexusShop warehouse"},
{status:"Shipped",detail:"Your parcel is on its way.",place:"Hyderabad distribution centre"}
]};
document.getElementById("trackingForm").addEventListener("submit",function(event){
 event.preventDefault();
 const id=document.getElementById("orderId").value.trim().toUpperCase();
 const result=document.getElementById("result");
 result.classList.remove("hidden");
 if(id!==sample.id){result.innerHTML="<p role='alert'>We couldn't find that order number. Check it and try again.</p>";return;}
 result.innerHTML="<div class='status'>Current status: "+sample.status+"</div><p><strong>Order:</strong> "+sample.id+"<br><strong>Estimated delivery:</strong> "+sample.eta+"</p><ul>"+sample.updates.map(function(u){return "<li><strong>"+u.status+"</strong><small>"+u.detail+" · "+u.place+"</small></li>";}).join("")+"</ul>";
});
</script>
</body></html>
