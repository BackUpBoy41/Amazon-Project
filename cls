00000000 (Not Committed Yet 2026-11-12 01:36:43 +0100  1) export let cart;
00000000 (Not Committed Yet 2026-11-12 01:36:43 +0100  2) 
00000000 (Not Committed Yet 2026-11-12 01:36:43 +0100  3) loadFromStorage();
00000000 (Not Committed Yet 2026-11-12 01:36:43 +0100  4) 
00000000 (Not Committed Yet 2026-11-12 01:36:43 +0100  5) export function loadFromStorage(){
00000000 (Not Committed Yet 2026-11-12 01:36:43 +0100  6)   cart = JSON.parse(localStorage.getItem('cart'));
00000000 (Not Committed Yet 2026-11-12 01:36:43 +0100  7) 
00000000 (Not Committed Yet 2026-11-12 01:36:43 +0100  8)   if(!cart){
00000000 (Not Committed Yet 2026-11-12 01:36:43 +0100  9)     cart = [{
00000000 (Not Committed Yet 2026-11-12 01:36:43 +0100 10)     productId: "e43638ce-6aa0-4b85-b27f-e1d07eb678c6",
00000000 (Not Committed Yet 2026-11-12 01:36:43 +0100 11)     quantity: 1,
00000000 (Not Committed Yet 2026-11-12 01:36:43 +0100 12)     deliveryOptionId: '1'
00000000 (Not Committed Yet 2026-11-12 01:36:43 +0100 13)     },{
00000000 (Not Committed Yet 2026-11-12 01:36:43 +0100 14)     productId: "15b6fc6f-327a-4ec4-896f-486349e85a3d",
00000000 (Not Committed Yet 2026-11-12 01:36:43 +0100 15)     quantity: 1,
00000000 (Not Committed Yet 2026-11-12 01:36:43 +0100 16)     deliveryOptionId: '2'
00000000 (Not Committed Yet 2026-11-12 01:36:43 +0100 17)     }];
00000000 (Not Committed Yet 2026-11-12 01:36:43 +0100 18)   }
00000000 (Not Committed Yet 2026-11-12 01:36:43 +0100 19) };
fe8e2346 (feunart           2026-11-11 15:58:19 +0100 20) 
fe8e2346 (feunart           2026-11-11 15:58:19 +0100 21) export function calculateCartQuantity() {
fe8e2346 (feunart           2026-11-11 15:58:19 +0100 22)   let cartQuantity = 0;
fe8e2346 (feunart           2026-11-11 15:58:19 +0100 23) 
fe8e2346 (feunart           2026-11-11 15:58:19 +0100 24)   cart.forEach((cartItem) => {
fe8e2346 (feunart           2026-11-11 15:58:19 +0100 25)     cartQuantity += cartItem.quantity;
fe8e2346 (feunart           2026-11-11 15:58:19 +0100 26)   });
fe8e2346 (feunart           2026-11-11 15:58:19 +0100 27) 
fe8e2346 (feunart           2026-11-11 15:58:19 +0100 28)   return cartQuantity;
fe8e2346 (feunart           2026-11-11 15:58:19 +0100 29) }
fe8e2346 (feunart           2026-11-11 15:58:19 +0100 30) 
fe8e2346 (feunart           2026-11-11 15:58:19 +0100 31) export function saveToStorage(){
fe8e2346 (feunart           2026-11-11 15:58:19 +0100 32)   localStorage.setItem('cart', JSON.stringify(cart));
fe8e2346 (feunart           2026-11-11 15:58:19 +0100 33) }
fe8e2346 (feunart           2026-11-11 15:58:19 +0100 34) 
fe8e2346 (feunart           2026-11-11 15:58:19 +0100 35) export function updateQuantity(productId, newQuantity) {
fe8e2346 (feunart           2026-11-11 15:58:19 +0100 36)   cart.forEach((cartItem) => {
fe8e2346 (feunart           2026-11-11 15:58:19 +0100 37)     if (cartItem.productId === productId) {
fe8e2346 (feunart           2026-11-11 15:58:19 +0100 38)       cartItem.quantity = newQuantity;
fe8e2346 (feunart           2026-11-11 15:58:19 +0100 39)     }
fe8e2346 (feunart           2026-11-11 15:58:19 +0100 40)   });
fe8e2346 (feunart           2026-11-11 15:58:19 +0100 41) 
fe8e2346 (feunart           2026-11-11 15:58:19 +0100 42)   saveToStorage();
fe8e2346 (feunart           2026-11-11 15:58:19 +0100 43) }
25b80c6c (feunart           2026-11-07 15:50:15 +0100 44) 
25b80c6c (feunart           2026-11-07 15:50:15 +0100 45) export function addToCart(productId, quantity){
25b80c6c (feunart           2026-11-07 15:50:15 +0100 46)  let matchingItem;
25b80c6c (feunart           2026-11-07 15:50:15 +0100 47)  
25b80c6c (feunart           2026-11-07 15:50:15 +0100 48)       cart.forEach((item)=>{
fe8e2346 (feunart           2026-11-11 15:58:19 +0100 49)         if(productId === item.productId){
25b80c6c (feunart           2026-11-07 15:50:15 +0100 50)           matchingItem = item;
25b80c6c (feunart           2026-11-07 15:50:15 +0100 51)         }
25b80c6c (feunart           2026-11-07 15:50:15 +0100 52)       });
25b80c6c (feunart           2026-11-07 15:50:15 +0100 53)       if(matchingItem) {
25b80c6c (feunart           2026-11-07 15:50:15 +0100 54)         matchingItem.quantity += quantity;
25b80c6c (feunart           2026-11-07 15:50:15 +0100 55)       } else {
fe8e2346 (feunart           2026-11-11 15:58:19 +0100 56)         cart.push({productId: productId, quantity: quantity, deliveryOptionId: '1'});
25b80c6c (feunart           2026-11-07 15:50:15 +0100 57)       }
fe8e2346 (feunart           2026-11-11 15:58:19 +0100 58) 
fe8e2346 (feunart           2026-11-11 15:58:19 +0100 59)       saveToStorage();
fe8e2346 (feunart           2026-11-11 15:58:19 +0100 60) }
fe8e2346 (feunart           2026-11-11 15:58:19 +0100 61) 
fe8e2346 (feunart           2026-11-11 15:58:19 +0100 62) export function removeFromCart(productId){
fe8e2346 (feunart           2026-11-11 15:58:19 +0100 63)   const newCart = [];
fe8e2346 (feunart           2026-11-11 15:58:19 +0100 64) 
fe8e2346 (feunart           2026-11-11 15:58:19 +0100 65)   cart.forEach((cartItem) =>{
fe8e2346 (feunart           2026-11-11 15:58:19 +0100 66)     if(cartItem.productId !== productId){
fe8e2346 (feunart           2026-11-11 15:58:19 +0100 67)       newCart.push(cartItem); 
fe8e2346 (feunart           2026-11-11 15:58:19 +0100 68)     }
fe8e2346 (feunart           2026-11-11 15:58:19 +0100 69)   });
fe8e2346 (feunart           2026-11-11 15:58:19 +0100 70) 
fe8e2346 (feunart           2026-11-11 15:58:19 +0100 71)   cart = newCart; 
fe8e2346 (feunart           2026-11-11 15:58:19 +0100 72)   
fe8e2346 (feunart           2026-11-11 15:58:19 +0100 73)   saveToStorage();
ac95497c (feunart           2026-11-11 17:11:27 +0100 74) }
ac95497c (feunart           2026-11-11 17:11:27 +0100 75) 
ac95497c (feunart           2026-11-11 17:11:27 +0100 76) export function updateDeliveryOption(productId, deliveryOptionId){
ac95497c (feunart           2026-11-11 17:11:27 +0100 77)    let matchingItem;
ac95497c (feunart           2026-11-11 17:11:27 +0100 78)  
ac95497c (feunart           2026-11-11 17:11:27 +0100 79)       cart.forEach((item)=>{
ac95497c (feunart           2026-11-11 17:11:27 +0100 80)         if(productId === item.productId){
ac95497c (feunart           2026-11-11 17:11:27 +0100 81)           matchingItem = item;
ac95497c (feunart           2026-11-11 17:11:27 +0100 82)         }
ac95497c (feunart           2026-11-11 17:11:27 +0100 83)       });
ac95497c (feunart           2026-11-11 17:11:27 +0100 84) 
ac95497c (feunart           2026-11-11 17:11:27 +0100 85)       matchingItem.deliveryOptionId = deliveryOptionId;
ac95497c (feunart           2026-11-11 17:11:27 +0100 86)       saveToStorage();
25b80c6c (feunart           2026-11-07 15:50:15 +0100 87) }
